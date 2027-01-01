// 로컬 측정용 테스트 계정을 MySQL 컨테이너에 직접 만든다. 이메일 인증(Brevo)을 거치지 않는다.
// 사용: MYSQL_ROOT_PASSWORD=<.env 값> node scripts/seed-test-accounts.mjs [개수]
import { argon2Sync, randomBytes, randomUUID } from 'node:crypto';
import { execFileSync } from 'node:child_process';

export const TEST_PASSWORD = 'test1234';
const count = Number(process.argv[2] ?? 3);
const rootPassword = process.env.MYSQL_ROOT_PASSWORD;
if (!rootPassword) throw new Error('MYSQL_ROOT_PASSWORD 환경변수가 필요하다');

// Auth의 Argon2PasswordHashAdapter와 같은 PHC 형식 (m=19456,t=2,p=1, salt 16B, hash 32B)
function hash(password) {
  const nonce = randomBytes(16);
  const out = argon2Sync('argon2id', {
    message: Buffer.from(password.normalize('NFKC')),
    nonce,
    parallelism: 1,
    tagLength: 32,
    memory: 19456,
    passes: 2,
  });
  const b64 = (b) => b.toString('base64').replace(/=+$/, '');
  return `$argon2id$v=19$m=19456,t=2,p=1$${b64(nonce)}$${b64(out)}`;
}

const sql = [];
for (let i = 1; i <= count; i++) {
  const id = i === 1 ? 'test' : `test${i}`;
  sql.push(`
INSERT INTO account (uuid,status,name,phone_number,gender,birth_date,address,email,terms_agreed,created_at,updated_at,profile_setup_status,withdrawal_cleanup_pending)
 VALUES ('${randomUUID()}','ACTIVE','${id}','01000000000','MALE','1990-01-01','local','${id}@example.test',1,NOW(),NOW(),'COMPLETED',0);
SET @a = LAST_INSERT_ID();
INSERT INTO login_credential (account_id,login_id,password_hash,created_at,updated_at) VALUES (@a,'${id}','${hash(TEST_PASSWORD)}',NOW(),NOW());
INSERT INTO user_profile (account_id,nickname,user_type,created_at,updated_at) VALUES (@a,'${id}','CAREGIVER',NOW(),NOW());`);
}
execFileSync(
  'docker',
  ['exec', '-i', '-e', `MYSQL_PWD=${rootPassword}`, 'pawintalk-mysql-1', 'mysql', '-uroot', 'svc_auth'],
  { input: sql.join('\n') },
);
console.log(`seeded test, test2..test${count}`);
