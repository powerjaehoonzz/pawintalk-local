# 수정 전 로컬 실행 기록 (2026-12-31)

원본 저장소(커밋 ca72673)를 그대로 실행했을 때 실패한 지점과 고친 것.

| # | 증상 | 원인 (확인함) | 조치 |
|---|---|---|---|
| 1 | `docker compose up --build` 가 Gradle 캐시 잠금 시간 초과 | Java 서비스를 병렬 빌드 | 서비스를 하나씩 `docker compose build <svc>` |
| 2 | 웹 로그인 401 | frontend 이미지에 `NEXT_PUBLIC_API_URL=http://localhost:18080` 이 빌드 때 박힘. 컨테이너 안에서 `ECONNREFUSED` (컨테이너 안에서 직접 호출해 확인) | compose 빌드 인자를 `http://gateway:8080` 으로 |
| 3 | (고치지 않았다면) `bff-sessions` 503 | `GATEWAY_BFF_ALLOWED_PEERS` 없음. 코드 상 허용 피어가 없으면 503 (`BffLoginGatewayFilter` 99행) | frontend 컨테이너 IP 고정(172.30.0.10) 후 허용 피어로 지정 |
| 4 | 허용 피어만 넣으면 bff 모드로 바뀌어 `x-real-ip` 가 없어 로그인 거절 | 로컬 웹에 `x-real-ip` 를 넣는 프록시가 없음 (코드 상 거절 경로. 실제로 거절되는지는 실행해 보지 않음) | 로컬 compose 는 `GATEWAY_BFF_LOGIN_MODE=direct` (peer IP 를 클라이언트 IP 로 사용). 세션 API 는 direct 모드에서도 BFF 키+허용 피어를 요구함 |

3, 4번은 코드를 읽고 설정을 넣은 것이며, 3번의 503은 수정 전 상태로 따로 재현하지 않았다.

## 측정 조건 (기준선)

- 웹 주소 `http://localhost:3000` (원본은 `13000:3000`. 이 저장소에서 `3000:3000`으로 변경)
- 테스트 계정: 로그인 아이디 `test`, `test2`, `test3`, 비밀번호 `test1234` (로컬 전용, `scripts/seed-test-accounts.mjs`)
- 지연은 같은 조건에서 3회 반복(`before.json`, `before-2.json`, `before-3.json`)해 중앙값과 범위로 본다. 로컬 환경 측정이며 실행마다 값이 흔들린다.
- 처음 옛 계정(`perf01`~, 포트 `13000`)으로 잰 값(p50 152.5ms, p95 261ms)은 조건이 달라 기준에서 뺀다.
