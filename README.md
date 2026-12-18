# PawInTalk (로컬 실행용 모노 저장소)

반려동물 커뮤니티·동물병원 상담 서비스 **PawInTalk**을 한 번의 `docker compose`로 로컬에서 실행할 수 있도록 정리한 포트폴리오용 저장소입니다.

> 부트캠프 팀 프로젝트입니다. 원본은 GitHub 조직 **[louie-kury](https://github.com/louie-kury)** 에 있으며 서비스별로 저장소가 나뉘어 있습니다. 이 저장소는 각 저장소의 최신 소스를 폴더로 모은 스냅샷이고, 원본 커밋 기록은 포함하지 않습니다. 서비스별 커밋 기록은 아래 표의 원본 저장소에서 볼 수 있습니다. 배포본: https://www.pawintalk.com/

## 아키텍처

```
브라우저 ─▶ frontend (Next.js, :13000) ─┐
          vet-frontend (Next.js, :13001) ┤
                                         ▼
                                  gateway (Spring Cloud Gateway, :18080)
                                         │  Eureka 로 서비스 탐색 (lb://)
   ┌──────────┬──────────┬───────────┬───┴─────┬───────────┬────────────┐
 auth       member      pet        board    comment     media      moderation
 notification   matching   clinic        (Spring Boot 17, 서비스별 DB)
   │            │          │             │
 MySQL(서비스별 스키마) · Redis · Kafka · MongoDB · S3 호환 스토리지
```

| 서비스 | 폴더 | 원본 저장소 (커밋 기록) | 담당 |
|---|---|---|---|
| gateway | `services/gateway` | [gateway](https://github.com/louie-kury/gateway) | ✅ |
| eureka | `services/eureka` | [eureka](https://github.com/louie-kury/eureka) |  |
| auth-service | `services/auth-service` | [KJH-auth-service](https://github.com/louie-kury/KJH-auth-service) | ✅ |
| member-service | `services/member-service` | [KJH-member-service](https://github.com/louie-kury/KJH-member-service) | ✅ |
| board-service | `services/board-service` | [KGB-board-service](https://github.com/louie-kury/KGB-board-service) |  |
| comment-service | `services/comment-service` | [KGB-comment-service](https://github.com/louie-kury/KGB-comment-service) |  |
| pet-service | `services/pet-service` | [JYJ-pet-service](https://github.com/louie-kury/JYJ-pet-service) |  |
| matching-service | `services/matching-service` | [JYJ-matching-service](https://github.com/louie-kury/JYJ-matching-service) |  |
| media-service | `services/media-service` | [KJM-media-service](https://github.com/louie-kury/KJM-media-service) |  |
| notification-service | `services/notification-service` | [KJM-notification-service](https://github.com/louie-kury/KJM-notification-service) |  |
| moderation-service | `services/moderation-service` | [KJM-moderation-service](https://github.com/louie-kury/KJM-moderation-service) |  |
| clinic-service | `services/clinic-service` | [clinic-service](https://github.com/louie-kury/clinic-service) |  |
| frontend | `frontend` | [frontend](https://github.com/louie-kury/frontend) |  |
| vet-frontend | `vet-frontend` | [vet-frontend](https://github.com/louie-kury/vet-frontend) |  |
| DB 초기화 | `infra/` | 비공개 저장소(docker-compose)의 DB 설정을 로컬용으로 정리 | |

## 실행

필요: Docker Desktop (**메모리 12GB 이상 권장**), Node.js(시크릿 생성용).

```bash
node scripts/gen-env.mjs                          # .env 생성 (랜덤 시크릿 + RSA 키)
docker compose -f docker-compose.local.yml up --build -d
```

첫 빌드는 Gradle 12개와 Next.js 2개를 빌드하므로 30분 안팎 걸립니다(Maven Central 접속이 불안정하면 Gradle 이 자동 재시도합니다). 기동에는 몇 분이 더 필요합니다.

| 대상 | 주소 |
|---|---|
| 사용자 웹 | http://localhost:13000 |
| 수의사 웹 | http://localhost:13001 |
| API 게이트웨이 | http://localhost:18080 (예: `/board-service/api/docs`) |
| Eureka | http://localhost:18761 |
| MySQL / Redis / Mongo / Kafka | 13306 / 16379 / 37017 / 19092 |

호스트 포트는 다른 로컬 컨테이너와 겹치지 않도록 컨테이너 포트에 +10000 을 붙였습니다.

### 일부 서비스만 실행 (개발·디버깅용)

서비스 이름을 지정하면 그 서비스가 의존하는 컨테이너(MySQL, Eureka 등)만 함께 올라옵니다. 이미지가 있으면 약 1분, 메모리는 약 3GB 입니다.

```bash
# 인증·회원·게이트웨이만
docker compose -f docker-compose.local.yml up -d auth-service member-service gateway
```

다른 서비스를 호출하는 기능은 상대 서비스가 없으면 실패합니다. 전체 화면을 보려면 위의 전체 실행을 사용하세요.

종료: `docker compose -f docker-compose.local.yml down` (데이터까지 지우려면 `-v`).

## 원본 대비 변경점

- 팀원 Docker Hub 이미지(`benefried/*`) 대신 소스에서 직접 빌드 (`docker/java.Dockerfile`, `docker/next.Dockerfile`).
- 외부 의존성을 로컬 컨테이너로 대체: MongoDB Atlas → `mongo`, AWS S3 → `adobe/s3mock`(media-service 에 `AWS_S3_ENDPOINT` 지원 추가).
- 하드코딩된 사설 IP(`192.168.10.137`)를 `localhost`/컨테이너 이름으로 변경.
- 모든 비밀값은 `.env`(커밋 제외)로 분리. 원본 저장소의 비밀값은 포함하지 않았습니다.
- `infra/mysql/init` 의 moderation 스키마는 서비스가 요구하는 최신 스키마로 교체, auth-service 는 Flyway 로 `svc_auth` 를 직접 관리, pet-service 는 기동 전 `pet-migrate` 가 Mongo 마이그레이션을 실행.

## 알려진 제한

- 이메일 인증(회원가입·계정 찾기)은 Brevo 키가 필요합니다. `.env` 의 `BREVO_API_KEY` 를 채우지 않으면 메일은 발송되지 않습니다.
- 카카오/구글 소셜 로그인은 각 `*_CLIENT_*` 값을 채워야 동작합니다.
- S3 는 목(mock) 구현이라 실제 AWS 와 동작이 다를 수 있습니다.
- 전체 서비스를 올리면 메모리를 많이 씁니다(약 8GB 이상).
