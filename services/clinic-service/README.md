# clinic-service

PawInTalk 수의사·병원 API입니다. 유저 서비스와 같은 Eureka에 `clinic-service`로 등록되고, 게이트웨이 경로는 `/clinic-service/api/**`입니다.

데이터는 공유 MySQL의 `svc_clinic`을 읽습니다. 스키마는 바꾸지 않습니다. Docker 프로필의 Eureka 주소 기본값은 `http://eureka:8761/eureka/`이고, 배포 네트워크 기본값은 `louiekury-network`입니다.
