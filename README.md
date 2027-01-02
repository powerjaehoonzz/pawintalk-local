# PawInTalk

반려동물의 상태 기록을 바탕으로 수의사에게 전화 상담을 요청하는 서비스입니다. 부트캠프 팀 프로젝트이며 배포본은 https://www.pawintalk.com/ 입니다.

이 저장소는 원본 조직 [louie-kury](https://github.com/louie-kury)의 서비스들을 `docker compose` 한 번으로 로컬에서 실행하도록 모은 스냅샷입니다. 서비스별 설명과 커밋 기록은 [원본 저장소](#원본-저장소)에서 볼 수 있습니다. 프로젝트 전체 문서는 [louie-kury-document](https://github.com/louie-kury/louie-kury-document)에 있습니다.

## 실행

필요한 것: Git, Docker Desktop, Node.js

| 실행 범위 | Docker 메모리 | 디스크 여유 공간 |
|---|---|---|
| 전체 서비스 | 12GB 이상 권장 | 20GB 이상 |
| 담당 서비스만 | 약 3GB | 10GB 이상 |

디스크는 이미지와 빌드 캐시를 포함한 추정치입니다.

```bash
git clone https://github.com/powerjaehoonzz/pawintalk-local.git
cd pawintalk-local
node scripts/gen-env.mjs        # .env 생성 (랜덤 시크릿 + RSA 키)
```

**전체 실행** (첫 빌드 30분 안팎)

`up --build`는 Java 서비스를 병렬로 빌드하다 Gradle 캐시 잠금 시간 초과로 실패할 수 있습니다. 서비스를 하나씩 빌드한 뒤 실행합니다.

```bash
for svc in eureka gateway auth-service member-service board-service comment-service pet-migrate pet-service media-service notification-service moderation-service clinic-service matching-service frontend vet-frontend; do
  docker compose -f docker-compose.local.yml build $svc || break
done
docker compose -f docker-compose.local.yml up -d
```

| 대상 | 주소 |
|---|---|
| 사용자 웹 | http://localhost:3000 |
| 수의사 웹 | http://localhost:13001 |
| API 게이트웨이 | http://localhost:18080 (예: `/board-service/api/docs`) |
| Eureka | http://localhost:18761 |

**담당 서비스만 실행** (인증·회원·게이트웨이, 이미지가 있으면 약 1분, 메모리 약 3GB)

```bash
docker compose -f docker-compose.local.yml up -d auth-service member-service gateway
```

서비스 이름을 지정하면 그 서비스가 의존하는 컨테이너(MySQL, Eureka 등)만 함께 올라옵니다. 다른 서비스를 호출하는 기능은 상대 서비스가 없으면 실패합니다.

> 이메일 인증(회원가입·계정 찾기)은 Brevo 키가 필요합니다. `.env` 의 `BREVO_API_KEY` 를 채우지 않으면 메일이 발송되지 않습니다. 소셜 로그인도 `.env` 의 `KAKAO_*`, `GOOGLE_*` 값을 채워야 동작합니다.

종료: `docker compose -f docker-compose.local.yml down` (데이터까지 지우려면 `-v`)

호스트 포트는 다른 로컬 컨테이너와 겹치지 않도록 컨테이너 포트에 +10000 을 붙였습니다. (MySQL 13306, Redis 16379, Mongo 37017, Kafka 19092)

## 담당 서비스

| 서비스 | 요약 |
|---|---|
| auth-service | 1. 보호자 회원가입(이메일 인증, 아이디·닉네임 중복 확인)과 카카오·구글 소셜 로그인을 제공합니다.<br>2. 로그인 시 RS256 JWT를 발급하고, BFF 세션과 Refresh Token을 Redis로 관리합니다.<br>3. 가입·탈퇴 때 Member와 연동하며, 실패하면 자동으로 재시도합니다. |
| member-service | 1. 회원 프로필 조회·수정과 프로필 사진 교체·제거 API를 제공합니다.<br>2. 프로필 사진 변경과 탈퇴 이력을 Kafka 이벤트(`member.profile.v1`)로 다른 서비스에 전달합니다.<br>3. 탈퇴 회원의 프로필·관계를 정리하고, 회원 팔로우 API를 제공합니다. |
| gateway | 1. 모든 서비스 요청의 단일 진입점으로, Eureka로 서비스를 찾아 라우팅합니다.<br>2. Auth가 발급한 JWT를 검증해 사용자 ID를 각 서비스에 전달하고, 외부 공개 JWKS 조회 경로를 제공합니다.<br>3. BFF 인증 기반의 Refresh Token 갱신·로그아웃을 전달하고, Swagger를 한곳에 모아 보여 줍니다. |

## 아키텍처

### 전체 구조

```mermaid
flowchart LR
    B[브라우저] -->|세션 쿠키| FE["BFF<br/>frontend / vet-frontend (Next.js)"]
    FE --> GW["gateway ★"]
    GW --> AUTH["auth-service ★"]
    GW --> MEM["member-service ★"]
    GW --> OTH["pet · board · comment · media<br/>notification · moderation<br/>matching · clinic"]
    AUTH -->|서비스 토큰| GW
    GW -.-> EU[(Eureka)]
    AUTH --> MY[(MySQL)]
    AUTH --> RD[(Redis)]
    MEM --> MG[(MongoDB)]
    MEM -->|member.profile.v1| KF[[Kafka]]
    OTH --> KF
```

★ 표시가 담당 서비스입니다.

- 브라우저는 BFF(Next.js 서버)와만 통신합니다. 토큰은 BFF가 서버 세션에 보관하고, 브라우저에는 난수 세션 ID 쿠키만 전달합니다.
- BFF의 모든 백엔드 요청은 gateway를 거칩니다. 서비스는 Eureka에 등록됩니다.
- Auth가 Member를 호출할 때도 gateway를 거치며, 이때는 gateway가 발급한 서비스 토큰을 씁니다.

| 서비스 | 책임 |
|---|---|
| auth-service | 로그인 정보와 계정 UUID 관리, Access JWT 발급, BFF 세션 저장 API (MySQL, Redis) |
| gateway | Access JWT 검증, 내부 JWT 발급, Auth 서비스 자격 검증, BFF 인증, 라우팅 |
| member-service | 내부 JWT 검증, 인증된 계정의 프로필 조회·수정, 프로필 저장 (MongoDB) |

### 핵심 흐름

**1. 회원가입**

```mermaid
sequenceDiagram
    participant C as 브라우저
    participant B as BFF
    participant G as gateway
    participant A as auth-service
    participant M as member-service
    C->>B: 이메일 인증, 가입 요청
    B->>G: 요청 전달
    G->>A: 이메일 인증 확인 (가입 증명 발급), 가입 요청 (증명 제출)
    A->>A: 계정·자격 증명·프로필을 한 트랜잭션으로 저장 (PENDING)
    A->>G: 커밋 후 Member 프로필 생성 요청 (서비스 토큰)
    G->>M: 프로필 생성
    M-->>A: 완료 (COMPLETED)
    Note over A,M: 일시 장애·응답 유실 시 같은 UUID·닉네임으로 자동 재시도
```

- 가입 증명은 인증한 이메일과 가입 목적에 묶이고, 같은 증명으로는 한 건만 처리합니다.
- 프로필 준비 상태는 `PENDING`, `NICKNAME_CONFLICT`, `COMPLETED`로 저장하고, `COMPLETED`인 계정만 로그인할 수 있습니다.
- 닉네임이 충돌하면 같은 UUID에서 닉네임만 바꿔 다시 시도합니다. 닉네임의 최종 유일성은 Member가 책임집니다.

**2. 로그인과 프로필 조회**

```mermaid
sequenceDiagram
    participant C as 브라우저
    participant B as BFF
    participant G as gateway
    participant A as auth-service
    participant M as member-service
    C->>B: 로그인
    B->>G: 로그인 요청 (BFF 인증)
    G->>A: 로그인
    A-->>B: Access JWT (RS256) + Refresh Token
    Note over A: Refresh Token은 해시로 Redis에 저장 (유효기간 7일)
    B-->>C: 세션 쿠키 (토큰은 서버 세션에 보관)
    C->>B: 내 프로필 조회
    B->>G: GET /member-service/api/members/me (Access JWT)
    G->>G: Access JWT 검증 (Auth JWKS)
    G->>M: X-Internal-Token (내부 JWT)
    M->>M: 내부 JWT 검증, sub 의 계정 UUID로 본인 프로필 조회
    M-->>C: 프로필 (BFF 경유)
```

- Access JWT의 `sub`는 계정 UUID, `sid`는 로그인 세션 UUID입니다.
- 프로필 조회는 auth-service를 거치지 않고 gateway에서 member-service로 바로 전달됩니다. 업무 서비스는 외부 JWT가 아닌 gateway가 발급한 내부 JWT만 신뢰합니다.

**3. 회원 탈퇴**

```mermaid
sequenceDiagram
    participant C as 브라우저
    participant B as BFF
    participant G as gateway
    participant A as auth-service
    participant M as member-service
    participant K as Kafka
    C->>B: 비밀번호 재확인 후 탈퇴
    B->>G: 탈퇴 요청
    G->>A: 탈퇴
    A->>A: Redis 세션 전체 종료, MySQL 계정 익명화
    A->>G: 프로필·관계 정리 요청 (멱등 DELETE)
    G->>M: 정리
    M-->>A: 204
    M->>K: 탈퇴 이력 발행 (member.profile.v1)
```

- Auth의 탈퇴 성공이 곧 Member 정리 완료를 뜻하지 않습니다. Member가 204로 응답할 때까지 대기 상태를 유지하고 재시도합니다.
- 탈퇴 이력은 늦게 구독한 소비자도 받을 수 있도록 `member.profile.v1` 토픽으로 전달합니다.

### 설계 결정

- **Auth와 Member 분리**: 로그인 정보(계정)와 회원 프로필의 저장소와 책임을 나눕니다. 닉네임 조회와 최종 유일성은 Member가 담당합니다.
- **BFF와 서버 세션**: 토큰을 브라우저에 두지 않고 BFF 서버 세션에 보관합니다. Next.js(Vercel)는 사설 Redis에 직접 접근할 수 없어서, Auth가 제공하는 세션 저장 API(HTTPS)를 통해 Redis에 저장합니다.
- **내부 JWT**: 외부 Access JWT는 gateway에서만 검증하고, 업무 서비스에는 내부 JWT(`X-Internal-Token`)로 전달합니다.
- **재시도와 멱등성**: 서비스 간 호출이 일시적으로 실패해도 같은 요청을 다시 보낼 수 있도록, 프로필 생성과 탈퇴 정리를 UUID 기준의 멱등 API로 만들었습니다.
- **헥사고날 구조**: auth, member, gateway는 입력 포트·출력 포트로 도메인과 어댑터를 나눕니다.

## 원본 저장소

| 서비스 | 폴더 | 원본 (커밋 기록) | 담당 |
|---|---|---|---|
| gateway | `services/gateway` | [gateway](https://github.com/louie-kury/gateway) | ✅ |
| eureka | `services/eureka` | [eureka](https://github.com/louie-kury/eureka) | |
| auth-service | `services/auth-service` | [KJH-auth-service](https://github.com/louie-kury/KJH-auth-service) | ✅ |
| member-service | `services/member-service` | [KJH-member-service](https://github.com/louie-kury/KJH-member-service) | ✅ |
| board-service | `services/board-service` | [KGB-board-service](https://github.com/louie-kury/KGB-board-service) | |
| comment-service | `services/comment-service` | [KGB-comment-service](https://github.com/louie-kury/KGB-comment-service) | |
| pet-service | `services/pet-service` | [JYJ-pet-service](https://github.com/louie-kury/JYJ-pet-service) | |
| matching-service | `services/matching-service` | [JYJ-matching-service](https://github.com/louie-kury/JYJ-matching-service) | |
| media-service | `services/media-service` | [KJM-media-service](https://github.com/louie-kury/KJM-media-service) | |
| notification-service | `services/notification-service` | [KJM-notification-service](https://github.com/louie-kury/KJM-notification-service) | |
| moderation-service | `services/moderation-service` | [KJM-moderation-service](https://github.com/louie-kury/KJM-moderation-service) | |
| clinic-service | `services/clinic-service` | [clinic-service](https://github.com/louie-kury/clinic-service) | |
| frontend | `frontend` | [frontend](https://github.com/louie-kury/frontend) | |
| vet-frontend | `vet-frontend` | [vet-frontend](https://github.com/louie-kury/vet-frontend) | |

`infra/`는 비공개 저장소(docker-compose)의 DB 설정을 로컬용으로 정리한 것입니다.

---

## 부록

### 원본 대비 변경점

- 팀원 Docker Hub 이미지(`benefried/*`) 대신 소스에서 직접 빌드합니다. (`docker/java.Dockerfile`, `docker/next.Dockerfile`)
- 외부 의존성을 로컬 컨테이너로 대체했습니다: MongoDB Atlas → `mongo`, AWS S3 → `adobe/s3mock`(media-service 에 `AWS_S3_ENDPOINT` 지원 추가).
- 하드코딩된 사설 IP(`192.168.10.137`)를 `localhost`/컨테이너 이름으로 바꿨습니다.
- 모든 비밀값은 `.env`(커밋 제외)로 분리했고, 원본 저장소의 비밀값은 포함하지 않았습니다.
- `infra/mysql/init`의 moderation 스키마는 서비스가 요구하는 최신 스키마로 교체했습니다. auth-service 는 Flyway 로 `svc_auth` 를 관리하고, pet-service 는 기동 전 `pet-migrate` 가 Mongo 마이그레이션을 실행합니다.

### 알려진 제한

- 이메일 인증(회원가입·계정 찾기)은 Brevo 키가 필요합니다. `.env` 의 `BREVO_API_KEY` 를 채우지 않으면 메일은 발송되지 않습니다.
- 카카오/구글 소셜 로그인은 각 `*_CLIENT_*` 값을 채워야 동작합니다.
- S3 는 목(mock) 구현이라 실제 AWS 와 동작이 다를 수 있습니다.
- 전체 서비스를 올리면 메모리를 많이 씁니다(약 8GB 이상).
