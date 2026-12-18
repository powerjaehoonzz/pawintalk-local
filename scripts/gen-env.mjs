// Creates .env from .env.example: random values for CHANGE_ME, plus an RSA key pair for auth-service.
import { readFileSync, writeFileSync, existsSync } from 'node:fs';
import { randomBytes, generateKeyPairSync } from 'node:crypto';

if (existsSync('.env')) { console.error('.env already exists; not overwriting'); process.exit(1); }

const kid = 'auth-local-01';
const { privateKey, publicKey } = generateKeyPairSync('rsa', { modulusLength: 2048 });
const pem = privateKey.export({ type: 'pkcs8', format: 'pem' }).trim().replace(/\n/g, '\\n');
const jwks = JSON.stringify({ keys: [{ ...publicKey.export({ format: 'jwk' }), kid, use: 'sig', alg: 'RS256' }] });

const out = readFileSync('.env.example', 'utf8')
  .replace(/=CHANGE_ME/g, () => '=' + randomBytes(24).toString('hex'))
  .replace(/^AUTH_LOGIN_JWT_PRIVATE_KEY_PEM=.*$/m, `AUTH_LOGIN_JWT_PRIVATE_KEY_PEM="${pem}"`)
  .replace(/^AUTH_LOGIN_JWT_PUBLIC_JWKS=.*$/m, `AUTH_LOGIN_JWT_PUBLIC_JWKS='${jwks}'`);
writeFileSync('.env', out);
console.log('.env created');
