// 로그인 측정 스크립트. 코드 변경 전후에 같은 명령으로 실행한다.
//
//   MYSQL_ROOT_PASSWORD 불필요. REDIS_PASSWORD 는 실패 주입(ACL)에만 필요하다.
//   node perf/measure-login.mjs <label> [--n 100] [--warmup 10] [--fail 20]
//
// 전제: 스택이 떠 있고(perf/compose.perf.yml 로 Gateway 접근 로그 ON),
//       scripts/seed-test-accounts.mjs 로 test, test2, test3 계정을 만들었다.
// 결과: perf/results/<label>.json
import { execFileSync } from 'node:child_process';
import { mkdirSync, writeFileSync } from 'node:fs';

const WEB = 'http://localhost:3000';
const PASSWORD = 'test1234';
const args = process.argv.slice(2);
const label = args[0] ?? 'run';
const opt = (name, fallback) => {
  const i = args.indexOf(`--${name}`);
  return i >= 0 ? Number(args[i + 1]) : fallback;
};
const N = opt('n', 100);
const WARMUP = opt('warmup', 10);
const FAILS = opt('fail', 20);
const FRONTEND_PEER = '172.30.0.10';

// 쿠키를 직접 관리해 로그인 한 번을 수행한다. 소요 시간(ms)과 응답 쿠키를 돌려준다.
async function login(loginId) {
  const jar = new Map();
  const send = async (path, init = {}) => {
    const cookie = [...jar].map(([k, v]) => `${k}=${v}`).join('; ');
    const res = await fetch(WEB + path, { ...init, redirect: 'manual', headers: { ...init.headers, cookie } });
    for (const c of res.headers.getSetCookie()) {
      const [pair] = c.split(';');
      const eq = pair.indexOf('=');
      jar.set(pair.slice(0, eq), pair.slice(eq + 1));
    }
    return res;
  };
  const { csrfToken } = await (await send('/api/auth/csrf')).json();
  const t0 = performance.now();
  const res = await send('/api/auth/callback/credentials', {
    method: 'POST',
    headers: { 'content-type': 'application/x-www-form-urlencoded' },
    body: new URLSearchParams({ csrfToken, email: loginId, password: PASSWORD, json: 'true' }),
  });
  const ms = performance.now() - t0;
  const session = await (await send('/api/auth/session')).json();
  return { ms, status: res.status, authenticated: session.authenticated === true, jar, send };
}

const percentile = (sorted, p) => sorted[Math.min(sorted.length - 1, Math.ceil((p / 100) * sorted.length) - 1)];
const round = (n) => Math.round(n * 10) / 10;


function gatewayAccessLines(sinceIso) {
  const r = execFileSync('docker', ['logs', '--since', sinceIso, 'pawintalk-gateway-1'], { encoding: 'utf8', maxBuffer: 1 << 28, stdio: ['ignore', 'pipe', 'pipe'] });
  return r.split('\n').filter((l) => l.includes('reactor.netty.http.server.AccessLog') && l.includes(` ${FRONTEND_PEER} - `));
}

const redis = (...cmd) =>
  execFileSync('docker', ['exec', '-e', `REDISCLI_AUTH=${process.env.REDIS_PASSWORD ?? ''}`, 'pawintalk-redis-1', 'redis-cli', ...cmd], { encoding: 'utf8' }).trim();

async function main() {
  const result = { label, measuredAt: new Date().toISOString(), node: process.version, n: N, warmup: WARMUP };

  // 1) 요청 수: 로그인 1회당 BFF → Gateway 요청을 접근 로그로 센다.
  const probeStart = new Date().toISOString();
  const probe = await login('test');
  await new Promise((r) => setTimeout(r, 1500));
  const probeLines = gatewayAccessLines(probeStart);
  const loginPaths = probeLines.map((l) => l.match(/"(\w+) (\S+) HTTP/)).filter(Boolean).map((m) => `${m[1]} ${m[2]}`);
  // 로그인 직후 /api/auth/session 이 부르는 bff-sessions/read 는 로그인 요청이 아니므로 뺀다.
  const loginOnly = loginPaths.filter((p) => !p.includes('/bff-sessions/read'));
  result.requestsPerLogin = { count: loginOnly.length, paths: loginOnly, probeAuthenticated: probe.authenticated };

  // 2) 지연: 워밍업 후 N회. 한 계정에 순차 로그인한다(재로그인은 이전 세션을 교체한다).
  for (let i = 0; i < WARMUP; i++) await login('test2');
  const times = [];
  let failed = 0;
  for (let i = 0; i < N; i++) {
    const r = await login('test2');
    if (r.status >= 400 || !r.authenticated) failed++;
    times.push(r.ms);
  }
  const sorted = [...times].sort((a, b) => a - b);
  result.latencyMs = {
    p50: round(percentile(sorted, 50)),
    p95: round(percentile(sorted, 95)),
    mean: round(times.reduce((a, b) => a + b, 0) / times.length),
    min: round(sorted[0]),
    max: round(sorted.at(-1)),
    failed,
  };

  // 3) 실패 주입: BFF 세션 키(louie:bff:session:*) 쓰기만 Redis ACL 로 막고, 기존 세션이 남는지 본다.
  if (FAILS > 0) {
    if (!process.env.REDIS_PASSWORD) throw new Error('실패 주입에는 REDIS_PASSWORD 환경변수가 필요하다');
    let lost = 0;
    let loginFailedAsExpected = 0;
    for (let i = 0; i < FAILS; i++) {
      const before = await login('test3');
      if (!before.authenticated) throw new Error('주입 전 로그인 실패');
      redis('ACL', 'SETUSER', 'default', 'resetkeys', '~auth:*');
      let second;
      try {
        second = await login('test3');
      } finally {
        redis('ACL', 'SETUSER', 'default', 'resetkeys', '~*');
      }
      if (second.status < 400 && second.authenticated) throw new Error('실패 주입이 먹지 않았다');
      loginFailedAsExpected++;
      const still = await (await before.send('/api/auth/session')).json();
      if (still.authenticated !== true) lost++;
    }
    result.failureInjection = { trials: FAILS, newLoginFailed: loginFailedAsExpected, previousSessionLost: lost };
  }

  mkdirSync(new URL('./results/', import.meta.url), { recursive: true });
  writeFileSync(new URL(`./results/${label}.json`, import.meta.url), JSON.stringify(result, null, 2));
  console.log(JSON.stringify(result, null, 2));
}

main().catch((e) => {
  console.error(e);
  process.exit(1);
});
