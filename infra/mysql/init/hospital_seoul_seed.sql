-- 원본 파일: 유니온클래스_전국동물병원 목록 - 경기1113.xlsx - 서울.csv
-- 실제 지역: 서울특별시 25개 구, 956건. 이전 1110 서울 CSV와 동일한 내용입니다.
-- 서울 동물병원 hospital 시드 (MySQL 8.x / MariaDB, UTF-8)
-- 첨부 DDL로 hospital 테이블을 먼저 생성한 뒤 선택한 데이터베이스에서 실행하십시오.
-- 956건. 기존 uuid 또는 mgmt_no와 일치하는 행은 변경하지 않고 건너뜁니다.
-- id는 실행 시 MAX(id) + CSV No로 배정합니다. AUTO_INCREMENT는 필요하지 않습니다.
-- uuid는 고정 namespace와 관리번호로 만든 UUIDv5입니다.
-- region=원본 권역(누락 1건은 주소로 보완), si=서울특별시, gu=주소에서 추출, gun=NULL.
-- 링크는 지도/플레이스 링크도 포함한 원본 URL입니다. homepage_url에 그대로 저장합니다.
-- tel=원본 첫 번호. 추가 전화번호/영업시간/비고는 remark에 저장합니다.
-- 기존 6자리 우편번호는 보존합니다. 좌표/지오해시는 원본에 없어 NULL입니다.
-- 수의사/소속 관계는 계정·면허 등 필수 정보 부족으로 만들지 않습니다.
-- 서치 일자와 소속 수의사 원문은 hospital_unmapped_source.csv에 보존했습니다.
-- CSV No 521의 인허가일 41723은 Excel 1900 날짜 일련번호로 해석해 2014-03-25로 변환했습니다(가정).
-- created_at/updated_at은 실행 시각입니다. 인허가일과 구분됩니다.
-- 단일 실행자 전제: 실행 중 hospital에 다른 쓰기 작업을 하지 마십시오.
-- 트랜잭션 원자성은 hospital이 InnoDB일 때 보장됩니다.
-- 오류 발생 시 클라이언트에서 중단하고 ROLLBACK 하십시오(mysql --force 사용 금지).
-- 재실행 시 기존 행을 업데이트하지 않습니다. 원본 내용 변경은 별도 갱신이 필요합니다.

USE svc_clinic;

SET NAMES utf8mb4;
DROP TEMPORARY TABLE IF EXISTS `_hospital_seoul_seed_1113`;
CREATE TEMPORARY TABLE `_hospital_seoul_seed_1113` LIKE `hospital`;
SET @hospital_seed_now = CURRENT_TIMESTAMP;
INSERT INTO `_hospital_seoul_seed_1113` (`id`, `uuid`, `region`, `si`, `gun`, `gu`, `name`, `zip_code`, `road_address`, `lot_address`, `tel`, `mgmt_no`, `licensed_at`, `business_no`, `homepage_url`, `logo_url`, `remark`, `latitude`, `longitude`, `geohash`, `created_at`, `updated_at`) VALUES
(1, '154f4a35-fff9-5872-8130-571e4d0bbc91', '서울', '서울특별시', NULL, '종로구', '대학로동물병원', '03075', '서울특별시 종로구 창경궁로 261 (명륜2가)', '서울특별시 종로구 명륜2가 5-99 1통3반 방산빌라 402호', '02-3672-8440', '300000001019950002', '1995-09-05', NULL, 'https://naver.me/GKU0FU2X', NULL, '영업시간: 월,화,수,목,금 10:00-19:00
토 10:00-16:00
휴게시간 13:00-14:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(2, 'e6ae818c-ece2-534c-a3db-b8f4462bf202', '서울', '서울특별시', NULL, '종로구', '해동물병원', '03103', '서울특별시 종로구 지봉로 53-1 (창신동)', '서울특별시 종로구 창신동 80-1', '0507-1460-9098', '300000001020010002', '2001-12-11', NULL, 'https://naver.me/xtNiqhmb', NULL, '영업시간: 월,화,수,목,금 09:00-19:00
토 09:00-15:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(3, '925ee048-0c08-5b57-883f-a656c576d7dc', '서울', '서울특별시', NULL, '종로구', '북악동물병원', '03021', '서울특별시 종로구 자하문로 293 (홍지동)', '서울특별시 종로구 홍지동 127-7 5통5반 지층 3호', '02-391-4575', '300000001020020001', '2002-10-25', NULL, 'https://naver.me/5S9jvF2k', NULL, '영업시간: 월,화,수,목,금 09:00-20:00
토 09:00-19:00
매주 일요일 정기휴무
공휴일 예약진료', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(4, 'efffff1d-cbb9-5c94-a4ad-fc60b1a3c725', '서울', '서울특별시', NULL, '종로구', '올리브동물병원', '03021', '서울특별시 종로구 자하문로 305 (홍지동)', '서울특별시 종로구 홍지동 126-8', '02-391-7502', '300000001020060001', '2006-03-27', NULL, 'https://naver.me/FbOrAnZA', NULL, '영업시간: 월,수,목,토,일 10:00-19:00(접수마감 18:30)
금 10:00-18:00(접수마감 17:30)
휴게시간 13:00-14:30
매주 화요일 정기휴무
비고: https://www.instagram.com/olivefamily', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(5, 'eb9d90c5-af77-554e-a067-178d74acaa55', '서울', '서울특별시', NULL, '종로구', '우리동물병원', '03108', '서울특별시 종로구 지봉로 96-3 (숭인동)', '서울특별시 종로구 숭인동 52-8', '02-3676-1190', '300000001020080001', '2008-03-06', NULL, 'https://naver.me/GZZVpu4Z', NULL, '영업시간: 월,화,수,목,금 10:00-19:00
휴게시간 12:30-14:00
토 12:00-16:00
매주 일요일 정기휴무
법정공휴일 휴무 / 예약진료 가능', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(6, '5056c769-f17c-5c7e-a893-9344763e520b', '서울', '서울특별시', NULL, '종로구', '누리봄동물병원', '03169', '서울특별시 종로구 사직로12길 2 (내자동)', '서울특별시 종로구 내자동 125-3', '02-735-7530', '300000001020090001', '2009-07-08', NULL, 'https://naver.me/5JpWQEEs', NULL, '영업시간: 월,화,수,목,금 19:30-18:30
휴게시간 12:00-13:00
토 09:30-14:00
매주 일요일 정기휴무
비고: https://blog.naver.com/nuribom_', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(7, 'a2cbdb9d-5dc8-55c1-bbd2-ef1c14aa4984', '서울', '서울특별시', NULL, '종로구', '광화문동물병원', '03040', '서울특별시 종로구 자하문로 35-3, 씨에스코즈빌 101호 (통인동)', '서울특별시 종로구 통인동 147-7 씨에스코즈빌', '02-722-8275', '300000001020160001', '2016-02-11', NULL, 'https://naver.me/FxFHIT6E', NULL, '영업시간: 월,화,수,목,금 09:30-19:00
토 09:30-18:00
매주 일요일 정기휴무
비고: https://blog.naver.com/ghmah
https://www.instagram.com/ghm_ah/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(8, '81751bd9-ea64-5f84-b01b-e049cd30300b', '서울', '서울특별시', NULL, '종로구', '경희궁 바른 동물병원', '03165', '서울특별시 종로구 송월길 99, 상가동 2층 2229호 (홍파동, 경희궁자이 2단지)', '서울특별시 종로구 홍파동 199 경희궁자이 2단지 상가동 2229호', '02-735-9088', '300000001020170001', '2017-11-16', NULL, 'https://naver.me/xNLwxgD0', NULL, '영업시간: 월,화,수,목,금 10:00-19:00(접수마감 18:30)
토 10:00-17:00(접수마감 16:30)
휴게시간 13:00-14:00
매주 일요일 정기휴무, 공휴일 휴진
비고: https://blog.naver.com/ghg_petdoctor
https://www.instagram.com/ghg_bareun_ah', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(9, '8a12a0ff-8d0a-50c2-9d31-5a1d397baae6', '서울', '서울특별시', NULL, '종로구', '선동물병원', '03032', '서울특별시 종로구 자하문로 95, 신교빌딩 1층 (신교동)', '서울특별시 종로구 신교동 70-10', '02-733-6030', '300000001020200001', '2020-05-17', NULL, 'https://naver.me/F9Nx6H3X', NULL, '영업시간: 매주 월,화 정기휴무
수,목,금,토,일 10:00-19:00
휴게시간 13:00-14:00', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(10, '667aa07a-6353-557c-947f-dade81c1e428', '서울', '서울특별시', NULL, '종로구', '폴라동물병원', '03107', '서울특별시 종로구 낙산길 311, 지1층 (숭인동)', '서울특별시 종로구 숭인동 20-138 지1층', '0507-0178-1603', '300000001020220001', '2022-06-13', NULL, 'https://naver.me/G38Ecs1P', NULL, '영업시간: 월,화,수,목,금,토,일 11:00-18:00', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(11, '5039a57d-ba81-5d01-ae0b-23170673b805', '서울', '서울특별시', NULL, '종로구', '뉴욕동물병원', '03076', '서울특별시 종로구 창경궁로35길 19, 2층 (혜화동)', '서울특별시 종로구 혜화동 53-11 2층', '02-762-7582', '300000001020230001', '2023-08-21', NULL, 'https://naver.me/xyTYuPuC', NULL, '영업시간: 월,화,수,목,금 09:00-18:00
토,일 09:00-17:00
비고: https://veterrrr.tistory.com/
https://youtube.com/channel/UCaUR1-bn18g3hU1oJ6AwYAQ?si=PfQIYlVx33ZMiGE0
https://blog.naver.com/veterrrr', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(12, '5e178d14-16ba-5d72-9fe5-6de97c3a7870', '서울', '서울특별시', NULL, '종로구', '월드펫동물병원', '03009', '서울특별시 종로구 평창문화로 75, 글로리아타운 111호 (평창동)', '서울특별시 종로구 평창동 158-1 글로리아타운', '02-379-75745~5', '300000001019990001', '1999-04-23', '877-30-01314', 'https://naver.me/502v2SEj', NULL, '영업시간: 월,화,수,목,금 09:00-18:00
휴게시간 12:00-13:00
토 09:00-15:00
매주 일요일 정기휴무
비고: https://blog.naver.com/vetline
https://youtube.com/@yoonsem?si=GHxnhYw5l0dtUjoP
https://www.instagram.com/_yoonsem/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(13, '4295b57a-d866-581d-b83b-71a9dc55b6cb', '서울', '서울특별시', NULL, '중구', '힐스타운동물병원', '04595', '서울특별시 중구 다산로 32, 스포츠상가동 106-2호 (신당동, 남산타운)', '서울특별시 중구 신당동 844 남산타운', '02-2237-7582', '301000001020230001', '2023-02-22', NULL, 'https://naver.me/5S94kIW3', NULL, '영업시간: 월,화,수,목,금 09:00-19:00(접수마감 18:50)
토 09:00-17:00(접수마감 16:50)
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://blog.naver.com/hillstown7582', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(14, '307d6682-c26e-5d75-9454-4881da3652a8', '서울', '서울특별시', NULL, '중구', '윤신근박사동물병원', '04624', '서울특별시 중구 퇴계로 226 (필동2가)', '서울특별시 중구 필동2가 53', '02-2272-1234', '301000001019900001', '1990-09-25', NULL, 'https://naver.me/G381rSIr', NULL, '영업시간: 월,화,수,목,토,일 10:30-18:00
매주 금요일 정기휴무
박사님 진료 12:00-18:00
비고: http://윤신근박사동물병원.kr', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(15, '53ada740-c1c3-51df-85a8-a63b72ff87b1', '서울', '서울특별시', NULL, '중구', '바우미우동물병원', '04608', '서울특별시 중구 다산로 175, 명덕빌딩 (신당동)', '서울특별시 중구 신당동 336-3 명덕빌딩', '02-2237-3366', '301000001019920001', '1992-02-12', NULL, 'https://naver.me/GfCSGKuG', NULL, '영업시간: 월,화,수,목,금 09:00-19:00
토 09:00-16:00
일 10:00-16:00
휴게시간 12:00-13:00
비고: https://blog.naver.com/bowmeowah', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(16, '68ce216a-0ea3-533a-ba4a-d54fa894c868', '서울', '서울특별시', NULL, '중구', '황동물병원', '04619', '서울특별시 중구 퇴계로 254-1 (묵정동)', '서울특별시 중구 묵정동 32-1', '02-2278-0075', '301000001019950001', '1995-05-12', NULL, 'https://naver.me/G58VZBpt', NULL, NULL, NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(17, '0ef66e79-c60a-5456-b4c1-60bbb3bf94d7', '서울', '서울특별시', NULL, '중구', '대한동물병원', '04558', '서울특별시 중구 퇴계로 227 (충무로4가)', '서울특별시 중구 충무로4가 93-1', '02-2263-6134', '301000001019950002', '1995-08-02', NULL, 'https://naver.me/FY3fbkOq', NULL, '영업시간: 월,화,수,목,금 10:00-20:00
토 10:00-19:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(18, 'df8bc6a3-beb5-5046-a99d-a954ed1a970d', '서울', '서울특별시', NULL, '중구', '남산동물병원', '04595', '서울특별시 중구 다산로 32, 5상가동 217호 (신당동, 남산타운)', '서울특별시 중구 신당동 844 남산타운', '0507-1449-8328', '301000001020000002', '2002-08-10', NULL, 'https://naver.me/Gsjr6JnX', NULL, '영업시간: 월,화,수,목,금,토 09:30-19:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(19, 'a8ea9bf5-cb5d-5573-84c1-62f064e09894', '서울', '서울특별시', NULL, '중구', '미래지동물의료센터', '04598', '서울특별시 중구 다산로 107, 2층 (신당동)', '서울특별시 중구 신당동 368-19', '0507-1418-7574', '301000001020010001', '2001-12-26', NULL, 'https://naver.me/FK5IEPIr', NULL, '영업시간: 월,화,수,목,금 10:00-20:00
토,일 10:00-19:00(일요일 진료 없이 판매만)
휴게시간 12:30-13:30
비고: https://pf.kakao.com/_VxgQxfK
https://blog.naver.com/miraeji_amc_official
https://www.instagram.com/miraejiamc', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(20, '6cdeea4e-e4d0-5b9a-a9f7-3249f72a83f8', '서울', '서울특별시', NULL, '중구', '백슬동물병원', '04500', '서울특별시 중구 만리재로 175, 지하1층 401-1호 (만리동2가, 서울역센트럴자이)', '서울특별시 중구 만리동2가 273 서울역센트럴자이', '02-393-7588', '301000001020110002', '2011-06-30', NULL, 'https://naver.me/FgHhc9MK', NULL, '영업시간: 월,수,목,금,토,일 10:00-19:00
매주 화요일 정기휴무
추가 전화번호: 010-2587-7588
비고: https://www.ssah.co.kr/
https://blog.naver.com/baekseul_blog
https://cafe.naver.com/ssah
https://youtube.com/channel/UCSvEgCE0m_DRftgJ_i_QVig?si=7cw9wiUyyzcsdRbi', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(21, '2d8ce97a-75ce-548d-9134-6541765e835e', '서울', '서울특별시', NULL, '중구', '좋아요동물병원', '04584', '서울특별시 중구 다산로36길 83, 1층 (신당동)', '서울특별시 중구 신당동 44-17', '0507-1404-6675', '301000001020140001', '2014-06-20', NULL, 'https://naver.me/57VKCft5', NULL, '영업시간: 월,화,수,목,금 10:00-19:00(접수마감 18:30)
토 10:00-18:00(접수마감) 17:30
휴게시간 12:00-13:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(22, '2789e4bb-970a-5e7d-bde4-18e02074c877', '서울', '서울특별시', NULL, '중구', '바른동물병원', '04575', '서울특별시 중구 퇴계로 447, 1층 131호 (황학동, 황학 아크로타워)', '서울특별시 중구 황학동 2523 황학 아크로타워', '02-2232-7975', '301000001020160002', '2016-02-11', NULL, 'https://naver.me/FJbml54E', NULL, '영업시간: 월,화,수,목,금 10:00-19:00
휴게시간 13:00-14:00
토 10:00-15:00
매주 일요일 정기휴무
비고: https://barunah.co.kr/
https://blog.naver.com/yanmj
https://www.instagram.com/barun_ah', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(23, 'c8a67837-d9cb-5b1e-af57-d0ca40c95532', '서울', '서울특별시', NULL, '중구', '애니컴메디컬센터', '04599', '서울특별시 중구 다산로 83-1, 3층 (신당동)', '서울특별시 중구 신당동 353-130', '02-2232-9702', '301000001020190003', '2019-04-01', NULL, 'https://naver.me/5VmyiiYM', NULL, '영업시간: 월,화,수,금 09:00-20:30
목,토 09:00-19:00
매주 일요일 정기휴무
비고: https://www.anicomvet.com/
http://pf.kakao.com/_xlLCCT
https://blog.naver.com/anicomvet
https://www.instagram.com/anicomvet
https://youtube.com/@anicomvet?si=7OQ6DGuqxVNQuFoM', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(24, '84406d1a-7000-542a-844e-a4580dd00757', '서울', '서울특별시', NULL, '중구', '메종동물병원', '04585', '서울특별시 중구 다산로 230, 하나빌딩 1층 (신당동)', '서울특별시 중구 신당동 102-6', '0507-1442-7561', '301000001020190004', '2019-05-13', NULL, 'https://naver.me/502wxVGP', NULL, '영업시간: 월,화,수,목,금 10:00-20:00
토 10:00-19:00
휴게시간 12:30-13:30
매주 일요일 정기휴무
비고: https://blog.naver.com/maison_ah
https://www.instagram.com/maison_animal_hospital', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(25, 'f3b830e9-80f3-5292-978c-2b40354053b2', '서울', '서울특별시', NULL, '중구', '웰니스클리닉(청계천점)', '04572', '서울특별시 중구 청계천로 400, 지하 1층 (황학동, 롯데캐슬베네치아)', '서울특별시 중구 황학동 2545 롯데캐슬베네치아', '010-6631-7585', '301000001020190005', '2019-06-20', NULL, 'https://naver.me/FEUb7tjc', NULL, '영업시간: 월,화,목,금 10:00-19:00(접수마감 18:30)
토 10:00-16:00(접수마감 15:30)
휴게시간 13:00-14:00
매주 수,일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(26, 'be29afa7-201d-5791-be81-22c456e81d95', '서울', '서울특별시', NULL, '중구', '헬릭스동물암센터', '04561', '서울특별시 중구 을지로38길 20, 뉴천지관광호텔 1층 (을지로5가)', '서울특별시 중구 을지로5가 133-1 뉴천지관광호텔', '070-4680-7468', '301000001020190007', '2019-08-01', NULL, 'https://naver.me/xVB5ynas', NULL, '영업시간: 월,화,수,목,금,토,일 10:00-19:00', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(27, 'a74f62b5-4111-51e1-a32f-76f8c5c05637', '서울', '서울특별시', NULL, '중구', '서울동물영상종양센터', '04561', '서울특별시 중구 을지로38길 20, 뉴천지관광호텔 1층 (을지로5가)', '서울특별시 중구 을지로5가 133-1 뉴천지관광호텔', '02-6956-7502', '301000001020190008', '2019-08-01', NULL, 'https://naver.me/G9rJHkg7', NULL, '영업시간: 월,화,수,목,금,토 09:00-19:00
매주 일요일 정기휴무
비고: https://www.svicc.co.kr/
https://blog.naver.com/svicc
https://www.instagram.com/SVICC2020', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(28, 'b7d4a2ec-a2fb-5acb-88fc-3a819454a860', '서울', '서울특별시', NULL, '중구', '웰튼동물의료센터', '04574', '서울특별시 중구 난계로 197, 1,2,4층 (황학동)', '서울특별시 중구 황학동 1596', '0507-1449-2243', '301000001020200001', '2020-06-25', NULL, 'https://naver.me/GG7Ma7Yi', NULL, '영업시간: 화,수,목,금,토 00:00-24:00
일,월 10:00-22:00
추가 전화번호: 02-2253-2233
비고: https://link.inpock.co.kr/weltonamc
https://pf.kakao.com/_ppxoUxb
https://blog.naver.com/weltonamc2
https://www.instagram.com/weltonamc', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(29, '62072042-4141-5af7-a95f-918f97b2444c', '서울', '서울특별시', NULL, '중구', 'SD동물의료센터 서울점', '04580', '서울특별시 중구 왕십리로 407, 2층 (신당동, 신당 파인힐 하나유보라)', '서울특별시 중구 신당동 855 신당 파인힐 하나유보라', '0507-1329-0303', '301000001020210001', '2021-11-17', NULL, 'https://naver.me/Gsj2eGok', NULL, '영업시간: 월,화,수,목,금,토,일 00:00-24:00
비고: https://sdamc.co.kr/
https://pf.kakao.com/_cxaMMb
https://blog.naver.com/sdamc00
https://www.instagram.com/sd_amc
https://youtube.com/@sdamc?si=pp38LFZ4tPTgmnll', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(30, 'c60dee40-ebae-50a4-97e7-c49e031d0a29', '서울', '서울특별시', NULL, '용산구', '바다동물병원', '04385', '서울특별시 용산구 서빙고로 67, 지하1층 비21호 (용산동5가, 파크타워)', '서울특별시 용산구 용산동5가 24 파크타워 지하1층 비21호', '0507-1360-2561', '302000001020160001', '2016-10-21', NULL, 'https://naver.me/5apR0Hw5', NULL, '영업시간: 월,화,목,금 09:00-19:00
수,일 10:00-17:00
토 08:00-18:00
비고: https://blog.naver.com/seoulvet-
https://www.instagram.com/badavet', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(31, '77b3112a-4a16-5637-8afc-ce72c7345643', '서울', '서울특별시', NULL, '용산구', '24시 시유동물메디컬센터', '04427', '서울특별시 용산구 이촌로64길 24, 지상1층 101호 (이촌동)', '서울특별시 용산구 이촌동 302-88 지상1층 101호', '0507-1439-0179', '302000001020160002', '2016-12-15', NULL, 'https://naver.me/FfeouiuZ', NULL, '영업시간: 월,화,수,목,금,토,일 00:00-24:00
진료 10:00-20:30
휴게시간 13:00-14:00, 17:00-18:00
비고: https://pf.kakao.com/_jGNxhX
https://blog.naver.com/seeu_amc
https://www.instagram.com/seeu_amc/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(32, '46dd8935-b82a-552c-bb85-f5b963f1a3cc', '서울', '서울특별시', NULL, '용산구', '베이동물병원', '04426', '서울특별시 용산구 이촌로 248, 11동 102호 (이촌동, 한강맨션)', '서울특별시 용산구 이촌동 300-23 한강맨션 11동 102호', '0507-1444-7589', '302000001020170001', '2017-03-08', NULL, 'https://naver.me/F74BaELn', NULL, '영업시간: 월,수,목,금,토,일 10:00-20:00
매주 화요일 정기휴무
매월 마지막 주 수요일 휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(33, '8c1a4c72-6ca3-5f30-b9b8-e7f46c3f4a74', '서울', '서울특별시', NULL, '용산구', '24시 더힐동물의료센터', '04419', '서울특별시 용산구 독서당로 81-1, 아이리스프라자 지상3층 (한남동)', '서울특별시 용산구 한남동 29-6 아이리스프라자 지상3층', '02-792-8275', '302000001020170002', '2017-09-26', NULL, 'https://naver.me/xIeM7s2C', NULL, '영업시간: 월,화,수,목,금,토 09:00-21:00
일 09:00-익일 09:00
휴게시간 12:00-13:00
비고: https://blog.naver.com/thehillvet
https://blog.naver.com/thehillvmc', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(34, 'e97318d0-4585-5d30-a57b-84884295d9a7', '서울', '서울특별시', NULL, '용산구', '원스동물병원', '04309', '서울특별시 용산구 청파로47길 16, 지상1층 (청파동2가)', '서울특별시 용산구 청파동2가 90-20 지상1층', '02-719-8275', '302000001020190001', '2019-04-19', NULL, 'https://naver.me/xDJySc2U', NULL, '영업시간: 월,화,수,목,금,토 10:00-20:00(접수마감 19:30)
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://blog.naver.com/onceah
https://www.instagram.com/once_ah', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(35, '009a2990-e86e-5ff3-ba1e-e2024332ac0e', '서울', '서울특별시', NULL, '용산구', '이상윤동물병원', '04426', '서울특별시 용산구 이촌로 248, 31동 105-2호 (이촌동, 한강맨션)', '서울특별시 용산구 이촌동 300-23 한강맨션', '02-792-5455', '302000001020230001', '2023-02-01', NULL, 'https://naver.me/FEUschOx', NULL, '영업시간: 월,화,수,목,금,토 10:00-19:00
휴게시간 13:00-14:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(36, '83edb99d-ad1f-5a89-a3c4-1105ab506ab8', '서울', '서울특별시', NULL, '용산구', '에스동물병원', '04387', '서울특별시 용산구 서빙고로 17, 헤링턴스퀘어 센트럴파크 Mall B102동 1층, 147호 (한강로3가)', '서울특별시 용산구 한강로3가 98', '0507-1319-7975', '302000001020230002', '2023-03-16', NULL, 'https://naver.me/xl0aki65', NULL, '영업시간: 월,화,수,목,금 10:00-20:00
휴게시간 13:00-14:00
토 10:00-15:00
매주 일요일 정기휴무
비고: https://blog.naver.com/sanimalclinic', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(37, 'c34cf920-5add-5a9d-a6d6-5edaa782dfea', '서울', '서울특별시', NULL, '용산구', '위런한방재활동물병원', '04378', '서울특별시 용산구 한강대로 95, 225호 (한강로2가, 래미안용산 더 센트럴)', '서울특별시 용산구 한강로2가 422 래미안용산 더 센트럴 225호', '02-2138-3877', '302000001020240001', '2024-02-26', NULL, 'https://naver.me/xcnkUD9b', NULL, '영업시간: 화,수,토 10:00-19:00
휴게시간 13:00-14:00
목금 13:00-21:00
매주 일,월요일 정기휴무
비고: https://blog.naver.com/werunvet
https://www.instagram.com/werunvet
https://youtube.com/@werun2024?si=RIE099_5lufm0FRS', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(38, '80659e12-919e-5d16-a654-0f75a9ca6e87', '서울', '서울특별시', NULL, '용산구', '한남심장내과동물병원', '04410', '서울특별시 용산구 독서당로 46, 111호,112호 (한남동, 한남아이파크)', '서울특별시 용산구 한남동 828 한남아이파크', '02-6085-4777', '302000001020250001', '2025-03-12', NULL, 'https://naver.me/GYCsukyc', NULL, '영업시간: 월,화,수,목,금,토,일 09:30-19:00
휴게시간 12:30-14:00
비고: https://hannamheart.com/
https://pf.kakao.com/_cxevnn
https://blog.naver.com/moa4777
https://www.instagram.com/hannamheart', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(39, '232c5080-1391-5194-be5a-1a0bafcfc5c7', '서울', '서울특별시', NULL, '용산구', '용산마음동물병원', '04368', '서울특별시 용산구 백범로 340, 2층 (원효로2가)', '서울특별시 용산구 원효로2가 1-36', '02-711-7580', '302000001020250002', '2025-07-07', NULL, 'https://naver.me/GxL940yq', NULL, '영업시간: 월,화,수,목,금 10:00-20:00
토 10:00-18:00
일 10:00-17:00
휴게시간 13:00-13:30
비고: https://blog.naver.com/rkwmn67022
https://www.instagram.com/yongsan_mah', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(40, '258981f8-1cf6-509a-bc6b-15039ec697dc', '서울', '서울특별시', NULL, '용산구', '더베이스 동물피부과병원', '04378', '서울특별시 용산구 한강대로 95, B동 지하2층 263호 (한강로2가, 래미안용산 더 센트럴)', '서울특별시 용산구 한강로2가 422 래미안용산 더 센트럴', '0507-1307-0175', '302000001020260001', '2026-05-20', NULL, 'https://naver.me/GqfJxOSW', NULL, '영업시간: 월,화,수,목,금 09:30-18:30(접수마감 18:00)
휴게시간 13:30-14:30
토 09:30-14:30(접수마감 14:00)
매주 일요일 정기휴무
비고: https://thebasevd.co.kr/
https://blog.naver.com/dermajino
https://www.instagram.com/thebase_vd', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(41, '160211fe-c978-53b1-8b54-a04236d96ed9', '서울', '서울특별시', NULL, '용산구', '남산동물병원', '04325', '서울특별시 용산구 후암로 51, 지상1층 (후암동)', '서울특별시 용산구 후암동 63-1 지상1층', '02-778-7582', '302000001020020002', '2002-12-23', NULL, 'https://naver.me/GEXPGWdJ', NULL, '영업시간: 월,화,목,금 09:30-19:00(접수마감 18:30)
수 10:00-18:00(접수마감 17:30)
토 09:30-18:00(접수마감 17:30)
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(42, '946fda69-4325-5183-8a25-81af7e4b501e', '서울', '서울특별시', NULL, '용산구', '효창동물병원', '04317', '서울특별시 용산구 백범로 293 (효창동)', '서울특별시 용산구 효창동 70-11', '02-711-4527', '302000001020020003', '2002-12-23', NULL, 'https://naver.me/G7VuAhbB', NULL, '영업시간: 월,화,수,목,금 09:00-19:30
토 09:00-18:00
휴게시간 12:30-13:30
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(43, '2d0d79aa-f19b-549e-b627-1954412ddf02', '서울', '서울특별시', NULL, '용산구', '열린동물병원', '04364', '서울특별시 용산구 원효로 171, 신영빌딩 (원효로2가)', '서울특별시 용산구 원효로2가 84-10 신영빌딩', '02-3273-0075', '302000001020020009', '2002-12-27', NULL, 'https://naver.me/5S9hCk00', NULL, '영업시간: 월,화,수,목,금 09:00-20:00
토 09:00-19:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(44, '7774fa53-90af-5f62-ac5b-dff732f0a2fe', '서울', '서울특별시', NULL, '용산구', '원효동물병원', '04363', '서울특별시 용산구 새창로 122-2(용문동)', '서울특별시 용산구 용문동 25-36', '02-719-7070', '302000001020020014', '2002-12-30', NULL, 'https://naver.me/xa5AH0Rp', NULL, '영업시간: 월,화,수,목,금 10:00-18:30
토 10:00-14:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(45, '8036e1fb-04df-5e12-8742-47725068d09f', '서울', '서울특별시', NULL, '용산구', '한사랑동물병원', '04339', '서울특별시 용산구 신흥로 36-1, 1층 (용산동2가)', '서울특별시 용산구 용산동2가 45-7', '02-749-8275', '302000001020030004', '2003-08-01', NULL, 'https://naver.me/x2jAKZcW', NULL, '영업시간: 월,화,목,금,토 11:00-19:00(접수마감 18:30)
휴게시간 12:00-13:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(46, '2cde350c-006c-5d3b-9671-718ef24641d2', '서울', '서울특별시', NULL, '용산구', '청화동물병원 & KAT', '04393', '서울특별시 용산구 장문로 18, 2층 (동빙고동)', '서울특별시 용산구 동빙고동 7-19', '02-792-7602', '302000001020050004', '2005-06-24', NULL, 'https://naver.me/GeURKhdm', NULL, '영업시간: 월,화,수,목,금,토 09:00-19:00
휴게시간 12:00-13:00
매주 일요일 정기휴무
비고: https://blog.naver.com/chungwhavet
https://www.facebook.com/KATpetrelocation', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(47, '42a0554f-b0c0-512f-85ea-cce9451121b7', '서울', '서울특별시', NULL, '용산구', '펫토이동물병원', '04403', '서울특별시 용산구 대사관로 32 (한남동)', '서울특별시 용산구 한남동 653-26', '02-795-2184', '302000001020050005', '2005-11-04', NULL, 'https://naver.me/5wW9KdBf', NULL, '영업시간: 월,화,수,목,금 09:30-19:30
토 10:00-19:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(48, 'a11d0538-37dd-5d92-9cfc-d448ffc7ba6a', '서울', '서울특별시', NULL, '용산구', '금강동물병원', '04425', '서울특별시 용산구 이촌로 300, 렉스상가 8-1,8-2호 (이촌동)', '서울특별시 용산구 이촌동 301-263 렉스상가 8-1,8-2호', '02-798-7512', '302000001020090002', '2009-04-15', NULL, 'https://naver.me/5bVZNqCe', NULL, '영업시간: 월,화,수,목,금,토,일 10:00-20:00', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(49, '02f495c0-f9bc-5261-8678-ad6753c56400', '서울', '서울특별시', NULL, '용산구', '라온동물병원', '04343', '서울특별시 용산구 회나무로 7, 2층 (이태원동)', '서울특별시 용산구 이태원동 647', '0507-1446-7595', '302000001020090003', '2009-05-01', NULL, 'https://naver.me/IItJyXiV', NULL, '영업시간: 월,화,수,금 10:00-19:00(접수마감 18:30)
휴게시간 12:30-13:30
목 10:00-14:00(접수마감 13:50)
토 10:00-16:00(접수마감 15:50)
매주 일요일 정기휴무
비고: https://blog.naver.com/raonah
https://www.instagram.com/raon_7582', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(50, '9ba42ad0-5e36-53b5-9bde-2351f732c790', '서울', '서울특별시', NULL, '용산구', '아프리카 동물병원', '04331', '서울특별시 용산구 후암로 32 (후암동)', '서울특별시 용산구 후암동 244-11', '02-773-1119', '302000001020100001', '2010-10-29', NULL, 'https://naver.me/xbA34IoB', NULL, '영업시간: 월,화,수,목,금 10:00-19:00
터 10:00-14:30
매주 일요일 정기휴무
비고: https://www.instagram.com/africa_vet_yongsan', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(51, '9135dd24-083c-5dd0-97bd-f3b33e156b45', '서울', '서울특별시', NULL, '용산구', '엉클장동물병원', '04315', '서울특별시 용산구 백범로 341, A동 지상1층 106호 (원효로1가, 리첸시아 용산)', '서울특별시 용산구 원효로1가 133-3 리첸시아 용산 A동 106호', '0507-1493-0197', '302000001020110001', '2011-01-26', NULL, 'https://naver.me/FFG6QUkT', NULL, '영업시간: 월,화,수,목,금 10:00-18:00
토 10:00-14:00
매주 일요일 정기휴무
비고: https://www.instagram.com/unclejangvet', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(52, 'b67352b8-11d0-55b2-99ab-b5971c619923', '서울', '서울특별시', NULL, '용산구', '펫동물병원', '04318', '서울특별시 용산구 백범로 285, 지상1층 (효창동)', '서울특별시 용산구 효창동 79-1 지상1층', '02-3275-0079', '302000001020110002', '2011-01-31', NULL, 'https://naver.me/xY4CVmib', NULL, '영업시간: 월,화,수,목,금 10:00-18:30
휴게시간 13:00-14:00
토 10:00-18:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(53, '3998982c-c849-5c4b-bdaf-36f1c58fdb79', '서울', '서울특별시', NULL, '용산구', '달래동물의료센터', '04418', '서울특별시 용산구 한남대로 76, 한남프라자 2층 (한남동)', '서울특별시 용산구 한남동 707-36 한남프라자 2층', '0507-1494-1482', '302000001020120001', '2012-01-02', NULL, 'https://naver.me/G8sxReU0', NULL, '영업시간: 월,화,수,목,금,토 10:00-21:00
일 10:00-18:00
휴게시간 12:00-13:00
비고: https://blog.naver.com/seonah_11', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(54, '41548cc1-0345-504d-8e7e-1fd2b1a05e67', '서울', '서울특별시', NULL, '용산구', '민트동물병원', '04359', '서울특별시 용산구 원효로 51, 1층 (산천동, 삼성테마트)', '서울특별시 용산구 산천동 202 삼성테마트 1층', '0507-1401-2235', '302000001020120003', '2012-03-07', NULL, 'https://naver.me/xeAPteXO', NULL, '영업시간: 월,화,수,목,금 10:30-20:00
토 10:30-18:00
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://www.mintpet.co.kr/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(55, '24aa8f80-cfe5-5022-b0fc-29c7d2b81dcd', '서울', '서울특별시', NULL, '용산구', '이태원동물병원', '04345', '서울특별시 용산구 녹사평대로 210, 지하1, 1, 2층층 일부호 (이태원동)', '서울특별시 용산구 이태원동 531', '02-797-6677', '302000001020120005', '2012-06-20', NULL, 'https://naver.me/G8s8uFHi', NULL, '영업시간: 월,화,수,목,금,토,일 09:00-18:00
휴게시간 13:00-14:00
비고: https://blog.naver.com/vetmedic67', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(56, '1dbc9235-d23f-546c-b20b-3a04813872e4', '서울', '서울특별시', NULL, '용산구', '퍼스동물병원', '04339', '서울특별시 용산구 신흥로 54, 106호 (용산동2가, 북동연립)', '서울특별시 용산구 용산동2가 45-1 106호', '02-790-7508', '302000001020130003', '2013-10-28', NULL, 'https://naver.me/F88IOFhR', NULL, '영업시간: 월,화,수,목,금 10:00-19:00
토 10:00-16:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(57, '04173e7a-7bf0-5145-8fe1-8d27a9aab65d', '서울', '서울특별시', NULL, '용산구', '좋아서하는동물병원', '04315', '서울특별시 용산구 백범로 341, B동 지상1층 113,114호 (원효로1가, 리첸시아 용산)', '서울특별시 용산구 원효로1가 133-3 리첸시아 용산 B동 113,114호', '02-703-0075', '302000001020150002', '2015-02-06', NULL, 'https://naver.me/xf5vwI0U', NULL, '영업시간: 월,화,목,금 10:00-19:00(접수마감 12:30, 18:30)
토 10:00-16:00(접수마감 12:30, 15:30)
휴게시간 13:00-14:00
매주 수,일요일 정기휴무
비고: https://joavet.co.kr/
https://www.instagram.com/joavetclinic/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(58, '37caff76-e756-56ba-b45c-c56044beacd1', '서울', '서울특별시', NULL, '성동구', '라임동물병원', '04707', '서울특별시 성동구 무학로 16 (홍익동)', '서울특별시 성동구 홍익동 398-2', '02-2281-8122', '303000001020130001', '2013-03-26', NULL, 'https://naver.me/FlZEWQTe', NULL, '영업시간: 월,화,수,목,금 10:00-19:30(접수마감 19:00)
토 10:00-17:00(접수마감 16:30)
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://blog.naver.com/limeamc', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(59, 'da0f8be8-22b5-5953-9b55-bd97cac46e34', '서울', '서울특별시', NULL, '성동구', '중심동물병원', '04759', '서울특별시 성동구 마조로 55, 상가동 1층 119호 (마장동, 금호어울림아파트)', '서울특별시 성동구 마장동 821 금호어울림아파트', '0507-1445-2226', '303000001020260001', '2026-07-31', NULL, 'https://naver.me/5GcEap4P', NULL, '영업시간: 월,화,수 10:00-19:00
매주 목,금,토,일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(60, '1f16c331-84a5-5966-93b8-e272d2e0df24', '서울', '서울특별시', NULL, '성동구', '바른동물병원', '04738', '서울특별시 성동구 독서당로 272, 상가동 2층 206호 (금호동4가, 금호동 대우아파트)', '서울특별시 성동구 금호동4가 800 금호동대우아파트 상가동 206호', '02-2297-7570', '303000001020130006', '2013-12-19', NULL, 'https://naver.me/xJi7nUGF', NULL, '영업시간: 월,화,수,금 10:00-19:00(접수마감 18:00)
토 10:00-18:00(접수마감 17:00)
매주 목,일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(61, '5298c27c-e0cb-5679-95e2-f81688a82234', '서울', '서울특별시', NULL, '성동구', '기린동물병원', '04758', '서울특별시 성동구 마장로 296 (마장동)', '서울특별시 성동구 마장동 791-9', '02-2291-8275', '303000001020130007', '2013-12-30', NULL, 'https://naver.me/58NoXt2H', NULL, '영업시간: 월,화,수,목,금 10:00-18:30
토 10:00-12:00
매주 일요일 정기휴무
비고: https://blog.naver.com/kirinvet', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(62, '02687126-8cc4-57ab-9472-d92734219370', '서울', '서울특별시', NULL, '성동구', '조은동물병원', '04710', '서울특별시 성동구 왕십리로 381 (하왕십리동)', '서울특별시 성동구 하왕십리동 892-4', '0507-1399-0075', '303000001020140001', '2014-02-27', NULL, 'https://naver.me/5fIKuuTA', NULL, '영업시간: 월,화,금,토 09:00-20:00(접수마감 19:30)
수,일 10:00-19:00(접수마감 18:30)
휴게시간 13:00-14:00', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(63, '04bcfbc1-6e6f-5897-b867-2a634b1b2bc3', '서울', '서울특별시', NULL, '성동구', '오석헌동물병원', '04733', '서울특별시 성동구 독서당로 223 1층 (옥수동, 래미안옥수리버젠상가)', '서울특별시 성동구 옥수동 561 래미안옥수리버젠 상가동 420호', '02-6402-0301', '303000001020160001', '2016-02-25', NULL, 'https://naver.me/Fr7x6kTE', NULL, '영업시간: 월,화,수,목,금 09:30-18:30
토 09:30-17:00
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://blog.naver.com/oshvet
https://www.instagram.com/oshvetclinic', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(64, 'ccad7b7f-72d3-54bc-b0b1-5ab1211eb592', '서울', '서울특별시', NULL, '성동구', '제인동물병원', '04781', '서울특별시 성동구 뚝섬로 395 (성수동2가)', '서울특별시 성동구 성수동2가 339-23', '02-468-7582', '303000001020160002', '2016-03-24', NULL, 'https://naver.me/GTnAhQ53', NULL, '영업시간: 월,화,수,목,금 09:30-18:00(접수마감 12:45, 17:45)
휴게시간 13:00-14:00
토 09:30-15:00(접수마감 14:45)
매주 일요일 정기휴무
비고: https://www.janepetclinic.com/
https://www.instagram.com/janepetclinic', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(65, 'dc1fd41f-c0ad-52a4-a45c-debfb419dc16', '서울', '서울특별시', NULL, '성동구', '금호동물병원', '04728', '서울특별시 성동구 금호로 105, 비201호 (금호동2가, 래미안하이리버 상가동)', '서울특별시 성동구 금호동2가 1217 래미안하이리버 상가동 비201호', '02-2281-0049', '303000001020160004', '2016-10-21', NULL, 'https://naver.me/FJbSpPsK', NULL, '영업시간: 월,화,수,목,금 10:00-19:00
토 10:00-17:00
일 12:00-16:30
비고: https://blog.naver.com/kumhoah
https://www.instagram.com/kumho_ah', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(66, 'f478c3eb-173d-51d6-8868-fec38af186b0', '서울', '서울특별시', NULL, '성동구', '포레동물병원', '04788', '서울특별시 성동구 상원길 59, 쌍용아파트상가B동 107호 (성수동1가)', '서울특별시 성동구 성수동1가 706 쌍용아파트상가B동 107호', '02-468-7975', '303000001020160006', '2016-11-22', NULL, 'https://naver.me/FdCknA1t', NULL, '영업시간: 화,수,목,금 10:00-19:00
토 10:00-14:00
매주 일,월요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(67, '427d1ad6-d1ca-5753-980f-40d7cd88ef9d', '서울', '서울특별시', NULL, '성동구', '스테이동물병원', '04731', '서울특별시 성동구 매봉길 50 (옥수동, 이편한세상옥수파크힐스)', '서울특별시 성동구 옥수동 528 이편한세상옥수파크힐스', '0507-1421-7502', '303000001020160007', '2016-12-19', NULL, 'https://naver.me/F42A4MaR', NULL, '영업시간: 월,화,수,목,금 10:00-20:00
토 10:00-18:00
매주 일요일 정기휴무
비고: https://blog.naver.com/stayah', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(68, 'be848532-bb36-5669-b2ce-2a8a32cf544a', '서울', '서울특별시', NULL, '성동구', '바라봄동물병원', '133855', '서울특별시 성동구 왕십리로 410, 127동 지하층 030호 (하왕십리동, 센트라스)', '서울 성동구 하왕십리동 700', '02-2297-9300', '303000001020170001', '2017-01-19', NULL, 'https://naver.me/GlJn8tur', NULL, '영업시간: 월,화,수,목,금 10:19:00
휴게시간 13:00-14:00
토 10:00-15:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(69, 'd0a6d49e-849b-5490-980c-9a8d8a26158e', '서울', '서울특별시', NULL, '성동구', '달링동물병원', '04773', '서울특별시 성동구 왕십리로 16 (성수동1가, 트리마제)', '서울특별시 성동구 성수동1가 718 트리마제', '0507-1321-8215', '303000001020180002', '2018-07-06', NULL, 'https://naver.me/G7VtrhEj', NULL, '영업시간: 월,화,수,목,금 10:00-19:00(접수마감 18:30)
휴게시간 13:00-14:00
매주 토,일요일 정기휴무
추가 전화번호: 02-466-8215
비고: https://www.instagram.com/darlingvetclin', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(70, '4dde1364-ac2a-5f92-bf1d-a01d139c35a0', '서울', '서울특별시', NULL, '성동구', '베이지동물병원', '04701', '서울특별시 성동구 왕십리로 410, D동 106호 (하왕십리동, 센트라스)', '서울특별시 성동구 하왕십리동 1070 센트라스상가 D동 106호', '0507-1484-9888', '303000001020190003', '2019-09-19', NULL, 'https://naver.me/5duYp7as', NULL, '영업시간: 월,화,목,금,토,일 10:00-20:00(접수마감 19:30)
휴게시간 13:00-14:00
매주 수요일 정기휴무
추가 전화번호: 02-2295-9888
비고: https://pf.kakao.com/_leGDT
https://blog.naver.com/beigeamc
https://www.instagram.com/beigeamc/?next=%2F', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(71, 'f3dce388-5bd0-56b8-8dcf-d9e3ed8994f3', '서울', '서울특별시', NULL, '성동구', '오늘동물병원', '04778', '서울특별시 성동구 왕십리로 104, 영화빌딩 2층 (성수동1가)', '서울특별시 성동구 성수동1가 656-968 영화빌딩 2층', '02-469-7975', '303000001020200001', '2020-04-17', NULL, 'https://naver.me/xl0DXjKL', NULL, '영업시간: 월,화,수,목,금,토 09:30-19:00(접수마감 18:30)
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://oneulah.com/
https://blog.naver.com/oneulah
https://www.instagram.com/oneulah', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(72, '6959860e-1591-5484-a6e4-23e3df01ab9b', '서울', '서울특별시', NULL, '성동구', '조형선외과동물병원', '04727', '서울특별시 성동구 금호로 146, 제1, 2층 (금호동1가)', '서울특별시 성동구 금호동1가 526', '0507-1390-0119', '303000001020220002', '2022-12-08', NULL, 'https://naver.me/58NdGNrk', NULL, '영업시간: 월,화,수,목,금 09:30-19:30
휴게시간 13:00-14:00
토 09:30-15:30
매주 일요일 정기휴무
추가 전화번호: 02-2282-0119
비고: https://sunvsc.notion.site/
https://pf.kakao.com/_xhxmqxaxj
https://blog.naver.com/sunvsc2022
https://www.instagram.com/sun_vsc', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(73, '637f6543-982c-51ad-98ca-6bf5ce01e463', '서울', '서울특별시', NULL, '성동구', 'BK심장동물병원', '04745', '서울특별시 성동구 고산자로6길 40, 행당동 레몬프라자 1층 113호 (행당동)', '서울특별시 성동구 행당동 140 행당동 레몬프라자 1층 113호', '02-790-9808', '303000001020240002', '2024-02-07', NULL, 'https://naver.me/G9rGFLx9', NULL, '영업시간: 월,화,수,목,금 09:00-19:00
토 09:00-17:00
휴게시간 12:00-13:00
매주 일요일 정기휴무
비고: https://bkhamc.co.kr/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(74, 'b73bbe80-23db-5fe4-87ca-4fe110d3e15f', '서울', '서울특별시', NULL, '성동구', '성수 숲속 피부과 동물병원', '04769', '서울특별시 성동구 서울숲2길 32-14, 지하1층 B114호 (성수동1가, 갤러리아 포레)', '서울특별시 성동구 성수동1가 685-696 갤러리아 포레 지하1층 B114호', '02-2205-2975', '303000001020240003', '2024-04-04', NULL, 'https://naver.me/FqWQtwsQ', NULL, '영업시간: 월,화,수,목,금,토 10:00-20:00(접수마감 19:30)
휴게시간 13:00-14:00
일 10:00-15:00(접수마감 14:30)
추가 전화번호: 010-9152-7500
비고: https://blog.naver.com/vetskin
https://www.instagram.com/skin75vet', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(75, 'e568543c-95e6-54a3-8425-41a387a71373', '서울', '서울특별시', NULL, '성동구', '왕십리동물병원', '04709', '서울특별시 성동구 무학로6길 50, 101동 225호 (도선동, 성동삼성쉐르빌)', '서울특별시 성동구 도선동 69 성동삼성쉐르빌 101동 225호', '0507-1425-9976', '303000001020240004', '2024-07-26', NULL, 'https://naver.me/FsRtbzIG', NULL, '영업시간: 월,화,금 14:00-19:00
매주 수,목,토,일 정기휴무
비고: http://pf.kakao.com/_THxocG', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(76, 'a3955648-cedd-5300-a705-26d1f6e3202d', '서울', '서울특별시', NULL, '성동구', '평생피부과동물병원', '04717', '서울특별시 성동구 행당로 76, 110호 (행당동, 한진노변상가)', '서울특별시 성동구 행당동 346 한진노변상가 110호', '02-3395-0075', '303000001020030006', '2003-01-24', NULL, 'https://naver.me/5GpANif4', NULL, '영업시간: 월,화,수,금 09:30-19:00
토 19:30-18:00
휴게시간 12:00-13:30
매주 목,일요일 정기휴무
비고: http://www.dogatopy.co.kr/
https://blog.naver.com/dogatopy
https://youtube.com/@healing_vet?si=ejBwPX47kFDyCBGk', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(77, 'e73a7598-8c07-5b22-80e6-aad1ad279dbc', '서울', '서울특별시', NULL, '성동구', '오렌지동물병원', '04716', '서울특별시 성동구 행당로8길 41-2 (행당동)', '서울특별시 성동구 행당동 322-100', '0507-1443-7592', '303000001020030007', '2003-01-24', NULL, 'https://naver.me/FEUL9HIX', NULL, '영업시간: 월,화,수,목,금 09:30-20:30(접수마감 20:00)
토,일 09:00-20:00(접수마감 19:30)
휴게시간 13:00-14:00
비고: https://blog.naver.com/kdh3v7', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(78, 'b46a1909-f093-5e6f-968e-ced9c3b3cb46', '서울', '서울특별시', NULL, '성동구', '한빛동물병원', '04726', '서울특별시 성동구 금호산길 58(금호동2가)', '서울특별시 성동구 금호동2가 485-1', '0507-1398-1848', '303000001020040004', '2004-08-19', NULL, 'https://naver.me/FPnGlLtq', NULL, '영업시간: 월,화,수,목,금 10:00-19:00
토 10:00-17:00
휴게시간 13:00-14:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(79, 'bc79c01d-d163-5c31-855a-46a70d94b5f4', '서울', '서울특별시', NULL, '성동구', '아지동물병원', '04725', '서울특별시 성동구 독서당로 289 (금호동4가,지상1층)', '서울특별시 성동구 금호동4가 1108 지상1층', '02-6085-7750', '303000001020060001', '2006-10-23', NULL, 'https://naver.me/F747rMIR', NULL, '영업시간: 월 14:00-21:00
화,수,목,금 09:30-19:30
휴게시간 12:30-14:00
토 09:30-18:00
휴게시간 13:00-14:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(80, 'd9266556-e990-534e-b261-b32126b57336', '서울', '서울특별시', NULL, '성동구', '24시센트럴동물메디컬센터', '04714', '서울특별시 성동구 고산자로 207 (행당동)', '서울특별시 성동구 행당동 318-36', '02-3395-7974~5', '303000001020070002', '2007-07-25', NULL, 'https://naver.me/xAFXKH0h', NULL, '영업시간: 월,화,수,목,금,토,일 00:00-24:00
일반진료 09:00-19:00
야간진료 19:00-09:00
휴게시간 13:00-14:00
비고: http://www.xn--24-qp6i57v43be1or8g.com/
https://blog.naver.com/vetjin78
https://www.instagram.com/central_a.m.c/
https://youtube.com/channel/UCBL0hB8MIl04MpuoGtl93gA?si=96Y3yDIZTEQLgzEj', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(81, 'f5c45d45-4a12-5cc6-8be2-25477c8895d1', '서울', '서울특별시', NULL, '성동구', '이윤세동물병원', '04717', '서울특별시 성동구 행당로 76, 한진노변상가 109호 (행당동)', '서울특별시 성동구 행당동 346 한진노변상가 109호', '02-2282-7503', '303000001020080001', '2008-09-08', NULL, 'https://naver.me/5PVDFy2i', NULL, '영업시간: 월,화,수,목,금,토 10:00-21:00
일 10:00-18:00', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(82, '76de9a6a-c7da-592b-a207-e80c4e411c33', '서울', '서울특별시', NULL, '성동구', '한양동물메디컬센터', '04751', '서울특별시 성동구 왕십리로 282 (행당동)', '서울특별시 성동구 행당동 226-3', '02-2281-5200', '303000001020100001', '2010-04-01', NULL, 'https://naver.me/Gxk1ifac', NULL, '영업시간: 월,화,수,목,금,토 10:00-19:00
일 11:00-18:00
추가 전화번호: 0507-1444-5200
비고: https://blog.naver.com/hyamc', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(83, '651ef5f0-759e-5ae7-b752-32a66a56712c', '서울', '서울특별시', NULL, '성동구', '옥수수 동물병원', '04739', '서울특별시 성동구 독서당로40길 39, 어울림상가 301~304호 (옥수동)', '서울특별시 성동구 옥수동 560 어울림상가 301~4호', '02-2291-7582', '303000001020120002', '2012-10-31', NULL, 'https://naver.me/GZZVqr3Z', NULL, '영업시간: 월,화,수,목,금 10:00-19:00
토 10:00-17:00
휴게시간 13:00-14:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(84, '34d940ad-3df1-5542-9c90-4b2badd5a210', '서울', '서울특별시', NULL, '광진구', '다온동물병원', '04908', '서울특별시 광진구 면목로 142 (중곡동)', '서울특별시 광진구 중곡동 193-29', '0507-1446-7586', '304000001020120003', '2012-06-12', NULL, 'https://naver.me/G4W8rDSa', NULL, '영업시간: 월,화,수,목,금 10:00-20:00
토 10:00-19:00
휴게시간 12:30-14:00
일 12:00-17:00
비고: https://blog.naver.com/daon7582', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(85, '5b5aa2bc-3a45-5cfe-82e7-d8cd103bce39', '서울', '서울특별시', NULL, '광진구', '자양동물병원', '05099', '서울특별시 광진구 뚝섬로52길 4 (자양동)', '서울특별시 광진구 자양동 606-27', '0507-1403-0975', '304000001020130002', '2013-06-27', NULL, 'https://naver.me/x4FK3n1N', NULL, '영업시간: 월,화,수,목,금 10:30-20:30
토 10:30-16:30
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://blog.naver.com/fdgerfdger', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(86, 'dc0a67c4-6c62-57d0-b49c-afda777864ac', '서울', '서울특별시', NULL, '광진구', '드림펫 동물병원', '04908', '서울특별시 광진구 능동로 407, 2층 (중곡동)', '서울특별시 광진구 중곡동 166-6', '0507-1448-7588', '304000001020130003', '2013-10-23', NULL, 'https://naver.me/xbA3efee', NULL, '영업시간: 월,수,금 10:00-18:00
화,목 10:00-19:00
토 10:00-17:00
휴게시간 12:30-13:30
매주 일요일 정기휴무
비고: https://www.doggynkitty.co.kr/mall/index.php', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(87, 'e9d1dcda-a7c7-537f-8964-5d183db08d6d', '서울', '서울특별시', NULL, '광진구', '서울동물병원', '04931', '서울특별시 광진구 천호대로 623-1, 1층 (중곡동)', '서울특별시 광진구 중곡동 119-7', '02-2038-8253', '304000001020140004', '2014-12-10', NULL, 'https://naver.me/5vcLDbM9', NULL, '영업시간: 월,화,수,목,금,토 10:00-20:00
일 10:00-16:00
휴게시간 12:30-13:30', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(88, '028100d6-5ccd-5b59-8cf3-1442396c9a34', '서울', '서울특별시', NULL, '광진구', '로얄도그앤캣메디컬센터 스타건대점', '05074', '서울특별시 광진구 능동로 49 (자양동, 영지빌딩)', '서울특별시 광진구 자양동 550-1', '0507-1477-6613', '304000001020160001', '2016-04-04', NULL, 'https://naver.me/FDnqL6VI', NULL, '영업시간: 월 09:00-24:00
화,수,목,금 00:00-24:00
토 00:00-22:30
일 10:00-22:30
비고: https://blog.naver.com/star_amc
https://www.instagram.com/royal_dogncat', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(89, 'f20d0991-cd59-5f76-8ddd-4203c6b6d122', '서울', '서울특별시', NULL, '광진구', '파라곤동물병원', '05003', '서울특별시 광진구 광나루로 361, 2동 103호 (군자동, 광진동양파라곤)', '서울 광진구 군자동 360-20', '0507-1435-7588', '304000001020170001', '2017-01-25', NULL, 'https://naver.me/F1rPMuLE', NULL, '영업시간: 월,화,수,목,금 11:00-16:00
매주 토,일요일 정기휴무
비고: https://blog.naver.com/dvmseo
https://smartstore.naver.com/paragonah
https://www.instagram.com/paragonah/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(90, '24870b4e-212c-5ead-88fe-580e4a99df77', '서울', '서울특별시', NULL, '광진구', '쿨펫동물병원', '05065', '서울특별시 광진구 아차산로 272 (자양동, 이마트 자양점)', '서울 광진구 자양동 227-7', '0507-1419-1256', '304000001020170002', '2017-03-28', NULL, 'https://naver.me/xhzrTOsV', NULL, '영업시간: 월,화,수,목,금,토,일 10:00-21:00
비고: https://blog.naver.com/dvmtara', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(91, 'eff793ea-17d0-5b73-a229-e3434ad8b0ff', '서울', '서울특별시', NULL, '광진구', '연두동물병원', '05031', '서울특별시 광진구 광나루로 524 (구의동)', '서울 광진구 구의동 233-23', '0507-1324-0975', '304000001020170004', '2017-09-25', NULL, 'https://naver.me/GL8LiDfE', NULL, '영업시간: 월,화,수,목,금 10:00-19:30(접수마감 19:00)
토 10:00-18:00(접수마감 17:30)
휴게시간 13:00-14:00
매주 일요일 정기휴무
추가 전화번호: 02-455-0975
비고: https://blog.naver.com/yeonduah
https://www.instagram.com/yeondooah', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(92, 'e9484bfb-12aa-595d-b715-849b7627e976', '서울', '서울특별시', NULL, '광진구', '광진 필 동물의료센터', '05118', '서울특별시 광진구 광나루로56길 66, 201, 202호 (구의동)', '서울특별시 광진구 구의동 611 구의현대2단지아파트', '02-446-8175', '304000001020170006', '2017-12-08', NULL, 'https://naver.me/5S9QZbAh', NULL, '영업시간: 월,화,수,목,금,토 10:00-21:30(접수마감 21:00)
일 10:00-19:00(접수마감 18:00)
휴게시간 13:00-14:00
비고: https://blog.naver.com/philamc
https://www.instagram.com/phil_animalhospital', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(93, '64a19a8a-1822-5637-8485-f081799581a5', '서울', '서울특별시', NULL, '광진구', '스마트동물병원 군자점', '04915', '서울특별시 광진구 능동로43길 3-5 (중곡동)', '서울특별시 광진구 중곡동 162-8', '0507-1429-7595', '304000001020180001', '2018-04-18', NULL, 'https://naver.me/Fy2zjA2n', NULL, '영업시간: 월,화,수,금 10:00-20:00(접수마감 19:30)
목 15:00-20:00(접수마감 19:30)
토 10:00-18:00(접수마감 17:30)
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://blog.naver.com/smart4647582', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(94, 'a88e56ae-fce7-5f65-a851-99b1e2bb449f', '서울', '서울특별시', NULL, '광진구', '아이본동물병원', '05056', '서울특별시 광진구 자양로 65, 화성빌딩 1층 (자양동)', '서울특별시 광진구 자양동 657-5 화성빌딩 1층', '0507-1434-5975', '304000001020190001', '2019-03-14', NULL, 'https://naver.me/5WOQFLmg', NULL, '영업시간: 월,화,수,목 10:00-19:30(접수마감 19:00)
금 10:00-18:30(접수마감 18:00)
휴게시간 13:00-14:00
토 10:00-14:30(접수마감 14:00)
매주 일요일 정기휴무
추가 전화번호: 02-455-5975
비고: https://www.i-boneamc.com/
https://blog.naver.com/eyebone86
https://www.instagram.com/ibonevet
https://youtube.com/channel/UC9PjWpWzOT14k7AiejPMtLw?si=5tRUQxsfxaWn-6Fd
https://www.threads.com/@ibonevet?igshid=NTc4MTIwNjQ2YQ%3D%3D', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(95, 'f2d7baba-624f-50ff-9227-c9a4985c48a7', '서울', '서울특별시', NULL, '광진구', '우주동물병원', '05051', '서울특별시 광진구 아차산로 380, 301호 (자양동)', '서울특별시 광진구 자양동 216-9', '010-5193-0054', '304000001020210001', '2021-04-27', NULL, 'https://naver.me/FMcga9yf', NULL, '영업시간: 월,화,목,금,토 10:00-19:00
휴게시간 13:00-14:00
매주 수,일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(96, '156e5fd8-1fd1-5073-9f21-d66426a52dbd', '서울', '서울특별시', NULL, '광진구', '다봄동물병원', '05024', '서울특별시 광진구 자양로 163, 우남빌딩 (구의동)', '서울특별시 광진구 구의동 254-36 우남빌딩 1층', '02-456-7775', '304000001020240001', '2024-04-03', NULL, 'https://naver.me/5k7fmP55', NULL, '영업시간: 월,화,수,목,금,토 10:00-19:30
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://blog.naver.com/dabom365
https://www.instagram.com/dabom_ah', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(97, '316894bd-d2f4-5fb5-8a98-7f47532223f2', '서울', '서울특별시', NULL, '광진구', '아크로벳내과동물병원', '05033', '서울특별시 광진구 광나루로 582, 세종빌딩 1층 (구의동)', '서울특별시 광진구 구의동 202-3 1층', '0507-1387-7121', '304000001020240002', '2024-05-24', NULL, 'https://naver.me/GmbMY6D5', NULL, '영업시간: 월,화,수,목,금,토,일 10:00-19:00(접수마감 18:30)
휴게시간 12:00-13:00
추가 전화번호: 02-2088-7119
비고: https://talk.naver.com/profile/w1d8lg7/form/1
https://blog.naver.com/acrovet_
https://www.instagram.com/acrovet_ah/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(98, '74e93eec-95fa-51d1-9a82-ae6a4c30269c', '서울', '서울특별시', NULL, '광진구', '비비동물병원', '05085', '서울특별시 광진구 능동로 21, 1층 (자양동)', '서울특별시 광진구 자양동 65-1', '02-2039-7770', '304000001020240003', '2024-10-07', NULL, 'https://naver.me/G58vRDuh', NULL, '영업시간: 월,화,수,목,금,토 10:00-20:00(접수마감 19:15)
일 10:00-18:00(접수마감 17:15)
휴게시간 13:00-14:00
비고: https://bibianimal.com/
https://blog.naver.com/bibi_animal_hospital
https://www.instagram.com/bibi.animal', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(99, 'ea73f05d-0531-500b-a67e-4a56b7e283b5', '서울', '서울특별시', NULL, '광진구', '서울대학교동물검진센터', '05116', '서울특별시 광진구 구의강변로 46, 금성빌딩 1,2층 (구의동)', '서울특별시 광진구 구의동 594-4 금성빌딩', '02-6930-5747', '304000001020250001', '2025-05-22', NULL, 'https://naver.me/55rlh9jF', NULL, '영업시간: 월,화,수,목,금 08:00-17:00
매주 토,일요일 정기휴무
비고: https://animalhealthcare.kr/
https://litt.ly/snuahcc
https://blog.naver.com/snu_ahcc
https://www.instagram.com/snu.ahcc/
https://youtube.com/@snu_ahcc?si=LGtXw-y-3gGOu-vF', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(100, '65f296c1-6ac2-5714-8e5a-4ea19754d842', '서울', '서울특별시', NULL, '광진구', '프라임동물병원', '05046', '서울특별시 광진구 아차산로 451 (구의동)', '서울특별시 광진구 구의동 659 세림리오빌아파트 제비1-1호', '02-457-0292', '304000001019970002', '1997-11-27', NULL, 'https://naver.me/GctEXbVe', NULL, '영업시간: 월,화,수,목,금 09:00-18:00(접수마감 17:30)
휴게시간 12:00-13:00
토 09:00-12:00(접수마감 11:30)
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now);

INSERT INTO `_hospital_seoul_seed_1113` (`id`, `uuid`, `region`, `si`, `gun`, `gu`, `name`, `zip_code`, `road_address`, `lot_address`, `tel`, `mgmt_no`, `licensed_at`, `business_no`, `homepage_url`, `logo_url`, `remark`, `latitude`, `longitude`, `geohash`, `created_at`, `updated_at`) VALUES
(101, 'fdf3a8c5-77c5-51d5-9160-e699f22f8c95', '서울', '서울특별시', NULL, '광진구', '동서울동물병원', '04984', '서울특별시 광진구 아차산로 493 (광장동)', '서울특별시 광진구 광장동 517-5 삼익아파트', '02-444-7533', '304000001019990002', '1999-01-22', NULL, 'https://naver.me/G38qoqxc', NULL, NULL, NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(102, '5c478c27-4ec1-5063-8074-6b4af137ba4b', '서울', '서울특별시', NULL, '광진구', '피카소동물병원', '05009', '서울특별시 광진구 광나루로 392-1 (화양동)', '서울특별시 광진구 화양동 216', '02-467-3673', '304000001020000002', '2000-11-27', NULL, 'https://naver.me/xxYVnJO0', NULL, '영업시간: 월,화,수,목,금,토 10:00-19:00
일 10:00-17:00
휴게시간 12:00-13:30
비고: https://blog.naver.com/picaso467', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(103, 'd7d5b53a-05c6-5bfd-b574-cd1ee72e4488', '서울', '서울특별시', NULL, '광진구', '용마동물병원', '04944', '서울특별시 광진구 용마산로 66 (중곡동)', '서울특별시 광진구 중곡동 58-18', '02-446-2349', '304000001020000003', '2000-07-21', NULL, 'https://naver.me/5mIRuMs6', NULL, '영업시간: 월,화,수,목,금 09:30-19:00
토 09:30-16:00
휴게시간 13:00-14:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(104, '3a2d33f7-d7fa-585a-91a3-4ae323699fe7', '서울', '서울특별시', NULL, '광진구', '중곡동물병원', '04909', '서울특별시 광진구 긴고랑로 47 (중곡동)', '서울특별시 광진구 중곡동 241-34', '0507-1448-5595', '304000001020020001', '2002-12-26', NULL, 'https://naver.me/FUhskiUb', NULL, '영업시간: 월,화,수,금 10:00-19:00(접수마감 18:30)
목 10:00-14:00(접수마감 13:30)
토 10:00-18:00(접수마감 17:30)
휴게시간 13:00-14:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(105, '54328f36-4fcc-50c3-a028-7e2f76780c1c', '서울', '서울특별시', NULL, '광진구', '방주종합동물병원', '04928', '서울특별시 광진구 능동로 334 (중곡동)', '서울특별시 광진구 중곡동 161-27', '02-454-9975', '304000001020020003', '2002-03-07', NULL, 'https://naver.me/G4WoFdwm', NULL, '영업시간: 월,화,수,목,금,토 10:00-20:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(106, 'd5f1b2dc-f675-5314-9c1f-943904326464', '서울', '서울특별시', NULL, '광진구', '광진동물의료센터', '04976', '서울특별시 광진구 광나루로 507 (구의동)', '서울특별시 광진구 구의동 68-37', '0507-1494-4547', '304000001020030003', '2003-09-26', NULL, 'https://naver.me/5oEzrI49', NULL, '영업시간: 월,화,수,목,금,토,일 09:00-22:00
추가 전화번호: 02-457-4545
비고: https://kjamc.kr/
http://kjamc.com/
https://pf.kakao.com/_UxkNhG
https://blog.naver.com/kj_amc
https://www.instagram.com/kj_amc', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(107, '204994ed-8fb8-5983-be2c-08a148bfbfa0', '서울', '서울특별시', NULL, '광진구', '건국대학교 부속동물병원', '05029', '서울특별시 광진구 능동로 120 (화양동)', '서울특별시 광진구 화양동 1', '02-450-3664', '304000001020040003', '2013-05-07', NULL, 'https://naver.me/xtgf378C', NULL, '영업시간: 월,화,수,목,금 09:00-17:30
휴게시간 12:00-13:00
응급) 월,화,수,목,금,토,일 09:00-21:00
비고: https://vmth.konkuk.ac.kr/vmth/index.do
https://youtube.com/channel/UC-lWsB3N-9Q3r8tMf5WJMVg?si=WTtlkTntbUEAk7m6', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(108, 'e9e451cd-4530-5ec9-bf10-e18b76c0c9e8', '서울', '서울특별시', NULL, '광진구', '쥬라기동물병원', '04984', '서울특별시 광진구 광나루로 601 (광장동)', '서울특별시 광진구 광장동 530-39', '02-455-7570', '304000001020050001', '2005-01-11', NULL, 'https://naver.me/5ch7yFpk', NULL, '영업시간: 월,화,수,목,금,토 09:00-19:00
휴게시간 13:00-14:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(109, 'c205b9c2-ab73-5bc5-b602-922c136ac4de', '서울', '서울특별시', NULL, '광진구', '이다종합동물병원', '05085', '서울특별시 광진구 뚝섬로 504 (자양동)', '서울특별시 광진구 자양동 553-280', '02-463-7075', '304000001020050002', '2005-06-02', NULL, 'https://naver.me/FgTUTf6J', NULL, '영업시간: 월,화,수,목,금 09:30-19:00
토 09:30-17:00
휴게시간 13:00-14:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(110, '07e3b51a-914e-5ab2-8af8-3fc2d31baae7', '서울', '서울특별시', NULL, '광진구', '나래동물병원', '04997', '서울특별시 광진구 능동로 283 (군자동)', '서울특별시 광진구 군자동 1-2', '0507-1437-3216', '304000001020050004', '2005-10-05', NULL, 'https://naver.me/5nhkaAu8', NULL, '영업시간: 월,화,수,금 10:00-21:00(접수마감 20:00)
토 10:00-20:00(접수마감 19:00)
휴게시간 12:30-13:30
매주 목,일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(111, 'ef3d60d3-f5e1-5833-af73-ea9d4d766f01', '서울', '서울특별시', NULL, '광진구', '보람동물병원', '05004', '서울특별시 광진구 군자로 84 (군자동)', '서울특별시 광진구 군자동 363-4', '02-465-7582', '304000001020060003', '2006-07-03', NULL, 'https://naver.me/G4dHZutd', NULL, NULL, NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(112, '76337967-c149-53a5-813d-c0566c03299c', '서울', '서울특별시', NULL, '광진구', '애플동물병원', '04987', '서울특별시 광진구 천호대로 644 (능동)', '서울특별시 광진구 능동 256-2', '02-455-0077', '304000001020070003', '2007-07-05', NULL, 'https://naver.me/FbO1cAMC', NULL, '영업시간: 월,화,수,목,금,토 10:00-21:30(접수마감 21:00)
일 10:00-18:00(접수마감 17:30)
휴게시간 12:00-13:00
비고: https://www.instagram.com/groomer.sso/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(113, '95d3f421-45d8-55f4-b246-22406f495d6d', '서울', '서울특별시', NULL, '광진구', '로엘동물병원', '05099', '서울특별시 광진구 뚝섬로 622-1 (자양동)', '서울특별시 광진구 자양동 606-14', '02-457-8575', '304000001020080001', '2008-03-04', NULL, 'https://naver.me/FdCm8EsV', NULL, '영업시간: 월,화,수,목 10:30-20:00(접수마감 19:30)
금 10:30-18:00(접수마감 17:30)
일 11:30-19:30(접수마감 19:00)
휴게시간 13:00-14:00
매주 토요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(114, '4052acbb-5cc9-5d0c-947f-78e107567996', '서울', '서울특별시', NULL, '광진구', '해맑은동물병원', '05102', '서울특별시 광진구 뚝섬로 670 (자양동)', '서울특별시 광진구 자양동 662-13', '02-6954-7582', '304000001020080002', '2008-04-30', NULL, 'https://naver.me/xIesvppC', NULL, '영업시간: 월,화,수,목,금,토 10:00-19:00
휴게시간 12:00-13:00
일 13:00-19:00', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(115, '20ddbc94-e991-5a90-817f-6c01a4a47fad', '서울', '서울특별시', NULL, '광진구', '노룬산동물병원', '05081', '서울특별시 광진구 뚝섬로 462 (자양동)', '서울특별시 광진구 자양동 236-127', '02-464-2748', '304000001020080003', '2008-07-29', NULL, 'https://naver.me/GNWLDoRL', NULL, '영업시간: 월,화,수,목,금 10:00-19:00
토 10:00-17:00
휴게시간 12:00-13:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(116, '22e4daee-62ff-5952-9b3c-17585f5a5858', '서울', '서울특별시', NULL, '광진구', '준동물병원', '05070', '서울특별시 광진구 뚝섬로 541 (자양동)', '서울특별시 광진구 자양동 553-588', '0507-1338-2263', '304000001020110001', '2011-06-01', NULL, 'https://naver.me/xiqRaTO8', NULL, '영업시간: 월,화,목,금 10:30-19:00(접수마감 18:55)
수 10:30-18:00(접수마감 17:55)
휴게시간 13:00-14:00
토 09:30-16:00(접수마감 15:55)
매주 일요일 정기휴무
비고: https://blog.naver.com/wwqwe12', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(117, '017517c2-41ed-56a4-8d41-ec2fbbd9d31e', '서울', '서울특별시', NULL, '광진구', '나루동물병원', '04983', '서울특별시 광진구 아차산로 537-17 (광장동)', '서울특별시 광진구 광장동 582', '0507-1430-7591', '304000001020120002', '2012-05-23', NULL, 'https://naver.me/FcmdoctU', NULL, '영업시간: 월,화,수,목,금 10:00-19:00(접수마감 18:30)
토 10:00-17:00(접수마감 16:30)
휴게시간 12:00-13:00
매주 일요일 정기휴무
비고: http://naruanimal.ad-media.kr/main
https://www.instagram.com/naru_animalhospital', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(118, '2db69304-8c26-59ff-97a6-19ae8981c31d', '서울', '서울특별시', NULL, '동대문구', '맑은 동물병원', '02586', '서울특별시 동대문구 청계천로 417, 108호 (신설동, 청계천 대성 스카이렉스1)', '서울특별시 동대문구 신설동 109-13 청계천 대성 스카이렉스1', '02-2234-1379', '305000001020070001', '2007-05-11', NULL, 'https://naver.me/5PVDFsSr', NULL, '영업시간: 월,수,금 09:00-18:00(접수마감 17:30)
휴게시간 12:30-13:30
화,목 15:00-22:00(접수마감 21:30)
휴게시간 18:30-19:30
매주 토,일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(119, 'd490299a-69c6-52f1-b90b-4cbdcbc5ba7f', '서울', '서울특별시', NULL, '동대문구', '그린동물병원', '02566', '서울특별시 동대문구 정릉천동로 58, 1층 125호 (용두동, 롯데캐슬피렌체)', '서울특별시 동대문구 용두동 790 롯데캐슬피렌체', '02-957-7075', '305000001020100001', '2010-06-29', NULL, 'https://naver.me/GctO1mRx', NULL, '영업시간: 월,화,수,목,금 10:30-19:00
토 10:30-15:30
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(120, '305f4f88-cf9c-5491-bdaf-642903940785', '서울', '서울특별시', NULL, '동대문구', '엘동물병원', '02566', '서울특별시 동대문구 고산자로 393-1 (용두동)', '서울특별시 동대문구 용두동 38-19', '02-3295-3927', '305000001020110001', '2011-11-25', NULL, 'https://naver.me/x7nN4kjl', NULL, '영업시간: 월,화,수,목,금 10:00-19:00
휴게시간 12:00-13:00
토 10:00-15:00
매주 일요일 정기휴무
비고: https://open.kakao.com/o/sCyvN2Of
https://blog.naver.com/haego99
https://www.instagram.com/el_animal_salon', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(121, 'cd49a504-ea95-5213-a7ed-01b8bf9a4643', '서울', '서울특별시', NULL, '동대문구', '제연동물병원', '02552', '서울특별시 동대문구 답십리로 77 (전농동)', '서울특별시 동대문구 전농동 652-1', '02-2242-7975', '305000001020130003', '2013-03-26', NULL, 'https://naver.me/GOPmCiqM', NULL, '영업시간: 월,화,목,금 10:00-19:30
수 14:00-19:30
토 10:00-16:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(122, '36932b9a-4303-5cf3-8850-3c59aaaf6da2', '서울', '서울특별시', NULL, '동대문구', 'VIP동물의료센터 동대문점', '02628', '서울특별시 동대문구 한천로14길 87(장안동)', '서울특별시 동대문구 장안동 376-3', '02-2215-7522', '305000001020130004', '2013-05-24', NULL, 'https://naver.me/GHvqyC2z', NULL, '영업시간: 월,화,수,목,금,토 00:00-24:00
일 00:00-21:00
휴게시간 13:00-14:00
비고: https://www.vipah.co.kr/kr/medical/branches/dongdaemun
https://blog.naver.com/medicine11324
https://www.instagram.com/vip_amc/
https://youtube.com/@vip0024?si=PEqyrl3Rjq89aW8p', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(123, '28c958b7-d75c-5448-bcc8-3563e50b1df8', '서울', '서울특별시', NULL, '동대문구', '페트로동물의료원', '02529', '서울특별시 동대문구 답십리로63길 1(장안동)', '서울특별시 동대문구 장안동 140-8', '02-2249-0075', '305000001020130005', '2013-06-11', NULL, 'https://naver.me/5apRkUV4', NULL, '영업시간: 월,화,수,목,금 09:30-19:30
토 10:00-18:00
휴게시간 12:30-13:30
매주 일요일 정기휴무
비고: https://pf.kakao.com/_MxgUexb
https://blog.naver.com/petropolis
https://www.instagram.com/petroanimalhospital', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(124, '24579558-ae05-5863-9009-6db0d5e24409', '서울', '서울특별시', NULL, '동대문구', '하나동물병원', '02496', '서울특별시 동대문구 망우로 66 (휘경동)', '서울특별시 동대문구 휘경동 267-84', '02-6242-7500', '305000001020140001', '2014-05-27', NULL, 'https://naver.me/Gj6gDn5G', NULL, '영업시간: 월,화,수,금 09:00-19:00
토 09:00-16:00
매주 목,일요일 정기휴무
비고: https://litt.ly/hanavet
https://pf.kakao.com/_xgpxahX
https://blog.naver.com/hana_ah2014
https://www.instagram.com/2014.vethana', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(125, '5ed60091-8c32-5071-85a3-f3c9849a4729', '서울', '서울특별시', NULL, '동대문구', '봄봄동물병원', '02460', '서울특별시 동대문구 회기로18길 46 (회기동)', '서울특별시 동대문구 회기동 62-8', '02-969-7579', '305000001020140002', '2014-05-27', NULL, 'https://naver.me/FpxBB6Uo', NULL, '영업시간: 월,화,수,목,금 10:00-19:00
토 10:00-17:00
휴게시간 12:00-13:00
매주 일요일 정기휴무
비고: https://pf.kakao.com/_SvxlBn
https://blog.naver.com/bombomah
https://www.instagram.com/bombom_animal_hospital', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(126, '824dbd2d-f7a6-51c8-913a-ff641c07ff4b', '서울', '서울특별시', NULL, '동대문구', '아띠동물의료센터', '02553', '서울특별시 동대문구 사가정로 51 (전농동)', '서울특별시 동대문구 전농동 322-31', '02-6242-8275', '305000001020150001', '2015-06-23', NULL, 'https://naver.me/5MVzI0YB', NULL, '영업시간: 월,화,수,목,금 10:00-21:30(접수마감 20:30)
토,일 10:00-19:30(접수마감 18:30
휴게시간 13:00-14:00
비고: https://blog.naver.com/attiah', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(127, '2acc4e4c-e47d-53c8-b5db-0c9a666d5e1f', '서울', '서울특별시', NULL, '동대문구', '스마트동물병원 동대문점', '02529', '서울특별시 동대문구 한천로 164, 1층 (장안동)', '서울특별시 동대문구 장안동 483', '02-2242-0175', '305000001020160001', '2016-05-24', NULL, 'https://naver.me/xVBNi9dM', NULL, '영업시간: 월,화,수,목,금,토,일 00:00-24:00
비고: https://blog.naver.com/smartddm', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(128, '0c6c3ab1-c2a6-57e0-9936-4629ba94fc41', '서울', '서울특별시', NULL, '동대문구', '바론동물병원', '02418', '서울특별시 동대문구 이문로 136, 2층 208호 (이문동, 이문동 웰츠타워)', '서울특별시 동대문구 이문동 292-10 이문동 웰츠타워', '02-965-0075', '305000001020170001', '2017-03-23', NULL, 'https://naver.me/FQVrhlEL', NULL, '영업시간: 월,화,수,목,금 10:00-19:30(접수마감 12:30, 19:00)
토 10:00-17:30(접수마감12:30, 17:00)
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://blog.naver.com/baronah
https://www.instagram.com/baronamc', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(129, '348f1711-aaf4-5e52-8bc0-dc30e774ce16', '서울', '서울특별시', NULL, '동대문구', '더케이동물병원', '02598', '서울특별시 동대문구 답십리로 140, 세기프라자 2층 211호 (답십리동)', '서울특별시 동대문구 답십리동 1003-2 세기프라자', '02-2213-8875', '305000001020170002', '2017-08-02', NULL, 'https://naver.me/FMcg3qz8', NULL, '영업시간: 월,화,수,목,금,토 10:00-21:00(접수마감 20:30)
일 10:00-19:00(접수마감 18:30)
휴게시간 12:30-13:30, 18:00-19:00
비고: https://blog.naver.com/thekah', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(130, '640a7074-6ec1-5b61-9300-bde9a61d1f10', '서울', '서울특별시', NULL, '동대문구', '현대종합동물병원', '02523', '서울특별시 동대문구 답십리로 293, 1층 (장안동)', '서울특별시 동대문구 장안동 330-2', '02-2212-7596~7', '305000001020170003', '2017-11-06', NULL, 'https://naver.me/xLW6tb3j', NULL, '영업시간: 월,화,수,목,금,토 09:00-21:00(접수마감 20:00)
일 10:00-19:00(접수마감 18:00)
휴게시간 12:30-13:30
비고: https://blog.naver.com/hd7596
https://www.instagram.com/hyundai_ah', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(131, 'a660d9ac-230f-59ab-a23f-73c8f3c6673c', '서울', '서울특별시', NULL, '동대문구', '하이유 동물병원', '02605', '서울특별시 동대문구 전농로 15-3 (답십리동)', '서울특별시 동대문구 답십리동 490-57', '0507-1320-7510', '305000001020180001', '2018-06-14', NULL, 'https://naver.me/GgWIQebW', NULL, '영업시간: 월,화,수,목,금 10:00-20:00
토 10:00-15:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(132, '2c6b28c8-1b3a-5606-a907-7d13aa84ea66', '서울', '서울특별시', NULL, '동대문구', '아인스동물병원', '02643', '서울특별시 동대문구 장한로 44, 1층 (장안동)', '서울특별시 동대문구 장안동 435-6', '02-2213-0075', '305000001020200001', '2020-01-10', NULL, 'https://naver.me/FqW0aHou', NULL, '영업시간: 월,화,수,목,금 09:00-19:00(접수마감 18:30)
토 09:00-13:00(접수마감 12:30)
휴게시간 12:00-14:00
매주 일요일 정기휴무
비고: https://blog.naver.com/einsamc', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(133, '431ee09f-00ba-5b15-97a3-04133bf88445', '서울', '서울특별시', NULL, '동대문구', '아이원동물병원', '02606', '서울특별시 동대문구 전농로 80, 1층 (답십리동)', '서울특별시 동대문구 답십리동 52-3', '0507-1423-8949', '305000001020200002', '2020-09-16', NULL, 'https://naver.me/xVB7HM3D', NULL, '영업시간: 월,수,목,토 10:00-20:00(접수마감 19:40)
화,금 10:00-21:00(접수마감 20:40)
매주 일요일 정기휴무
비고: https://blog.naver.com/carevet
https://www.instagram.com/ione_a.h', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(134, '884a670f-0fa8-5da3-a487-4011ebe252e4', '서울', '서울특별시', NULL, '동대문구', '땅콩동물병원', '02610', '서울특별시 동대문구 답십리로 224-1 (답십리동)', '서울특별시 동대문구 답십리동 3-125', '02-3394-7075', '305000001020210001', '2021-05-07', NULL, 'https://naver.me/FRLSzRCi', NULL, '영업시간: 월,화,수,목,금,토,일 10:00-19:00
휴게시간 12:30-13:30', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(135, '536d4d24-3ae6-5e9c-9fe8-b0a32653c18b', '서울', '서울특별시', NULL, '동대문구', '24시 루시드동물메디컬센터 동대문점', '02600', '서울특별시 동대문구 전농로 57-1, 1층,2층,지하1층 동대문 루시드 동물메디컬센터 (답십리동)', '서울특별시 동대문구 답십리동 259-22', '02-6217-0202', '305000001020220001', '2022-04-26', NULL, 'https://naver.me/x8tpOZ0j', NULL, '영업시간: 월,화,수,목,금,토,일 00:00-24:00
비고: https://www.lucidamc.co.kr/
https://blog.naver.com/lucidamc
https://www.instagram.com/ddmlucid', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(136, '3ff693d4-299e-5e52-b9e1-878ef04433e5', '서울', '서울특별시', NULL, '동대문구', '서울동물복지지원센터동물병원', '02578', '서울특별시 동대문구 무학로 201 (용두동)', '서울특별시 동대문구 용두동 726-1', '02-921-2413', '305000001020230001', '2023-09-21', NULL, 'https://naver.me/GIIWPHi1', NULL, NULL, NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(137, 'd5240e93-fcfc-53c1-8813-1e59e1ca56a7', '서울', '서울특별시', NULL, '동대문구', '심재웅동물병원', '02501', '서울특별시 동대문구 망우로 120 (휘경동)', '서울특별시 동대문구 휘경동 34-48', '02-2244-7755', '305000001019900002', '1990-08-01', NULL, 'https://naver.me/Gub2VnuC', NULL, '영업시간: 월,화,수,목,금 09:30-19:00
토 09:30-15:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(138, '3ac039a3-7f68-5f1e-9ccb-9cc8ddace0ad', '서울', '서울특별시', NULL, '동대문구', '박철환동물병원', '02518', '서울특별시 동대문구 사가정로 221 (장안동)', '서울특별시 동대문구 장안동 100-8', '02-2244-7479', '305000001019970001', '1997-05-09', NULL, 'https://naver.me/5DZpAF6E', NULL, '영업시간: 월,화,수,목,금 09:30-18:30
토 09:30-15:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(139, 'd3ef935a-f465-58b1-9f5e-a9f7eff37654', '서울', '서울특별시', NULL, '동대문구', '뉴월드동물병원', '02626', '서울특별시 동대문구 한천로 94, 1층 (장안동)', '서울특별시 동대문구 장안동 186-12', '0507-1355-5233', '305000001019980001', '1998-02-10', NULL, 'https://naver.me/Ghbm48f0', NULL, '영업시간: 월,화,수,목,금 10:00-20:00
일 10:00-19:00
휴게시간 12:00-13:00
매주 토요일 정기휴무
비고: https://blog.naver.com/newworld_vet
https://blog.naver.com/neworld_vet', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(140, '95238b63-2ac8-5454-88ab-d7c1a16f221f', '서울', '서울특별시', NULL, '동대문구', '그랜드동물병원', '02599', '서울특별시 동대문구 전농로 77(답십리동)', '서울특별시 동대문구 답십리동 250-1', '02-2214-6129', '305000001019990001', '1999-04-14', NULL, 'https://naver.me/IFg4VLOK', NULL, '영업시간: 월,화,수,목,금 10:00-20:00
토 10:00-19:00
휴게시간 13:00-14:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(141, '2fdfdbc9-619f-5d58-ae40-26f02fef30f3', '서울', '서울특별시', NULL, '동대문구', '애니케어동물병원', '02440', '서울특별시 동대문구 이문로 80 (이문동)', '서울특별시 동대문구 이문동 324-3', '02-967-0877', '305000001019990002', '1999-08-18', NULL, 'https://naver.me/xxYVbBh0', NULL, '영업시간: 월,화,수,목,금 10:00-20:00
토 10:00-18:00
매주 일요일 정기휴무
비고: https://blog.naver.com/anycareah', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(142, '2f19f6cc-8a55-54ef-ab38-041237974433', '서울', '서울특별시', NULL, '동대문구', '푸른종합동물병원', '02484', '서울특별시 동대문구 홍릉로 48-1, 1층 (청량리동)', '서울특별시 동대문구 청량리동 359', '02-962-3344', '305000001019990003', '1999-08-26', NULL, 'https://naver.me/FK5Qdu34', NULL, '영업시간: 월,화,수,목,금,토 09:00-19:00
휴게시간 12:30-13:30
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(143, 'cac38da7-b84f-526a-93d3-12f05ccc667a', '서울', '서울특별시', NULL, '동대문구', '장평종합동물병원', '02530', '서울특별시 동대문구 장한로 139 (장안동)', '서울특별시 동대문구 장안동 307-3', '02-2215-2022', '305000001020010001', '2001-05-02', NULL, 'https://naver.me/x2jS1eD4', NULL, '영업시간: 월,화,수,목,금,토 09:30-19:30
일 10:00-19:00
휴게시간 12:00-13:00', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(144, 'f302d81e-5ec3-5ed6-ac12-074c50c097f9', '서울', '서울특별시', NULL, '동대문구', '안암종합동물병원', '02578', '서울특별시 동대문구 안암로 40, 1층 (용두동)', '서울특별시 동대문구 용두동 732-5', '02-925-3686', '305000001020030001', '2003-10-24', NULL, 'https://naver.me/59vFYHGs', NULL, '영업시간: 월,화,수,목,금 11:00-19:00
토 11:00-17:00
휴게시간 12:30-13:30
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(145, '60f8bd7e-04b2-5d8c-94f7-02d59b1d2609', '서울', '서울특별시', NULL, '동대문구', '주주동물병원', '02507', '서울특별시 동대문구 사가정로 121 (전농동)', '서울특별시 동대문구 전농동 38-24', '02-2244-1081', '305000001020040001', '2004-03-30', NULL, 'https://naver.me/5apTU8p7', NULL, '영업시간: 월,목 09:30-22:00
화,수,금,토 09:30-20:00
일 10:00-18:00
비고: http://www.jujuah.co.kr/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(146, '3a2e849e-42ba-5e4c-9833-93e686c5ee90', '서울', '서울특별시', NULL, '동대문구', '토닥토닥동물병원', '02594', '서울특별시 동대문구 답십리로 64, 1층 (전농동)', '서울특별시 동대문구 전농동 648-68 1층', '02-2039-9119', '305000001020260001', '2026-08-18', NULL, 'https://naver.me/GDQwbUyZ', NULL, '영업시간: 월,화,수,목,금 10:00-20:00(접수마감 19:30)
토 10:00-18:00(접수마감 17:30)
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: http://todaktodakah.com/landing.php
https://blog.naver.com/todaktodak_ah
https://www.instagram.com/todaktodak.ah', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(147, '4f2a9175-ebcc-504d-b403-3f3da50fd03b', '서울', '서울특별시', NULL, '동대문구', '청량리슬기동물병원', '02559', '서울특별시 동대문구 왕산로 186, 청량리역 우남SL타워300 218, 219호 (전농동)', '서울특별시 동대문구 전농동 620-15 청량리역 우남SL타워300', '0507-1398-7592', '305000001020240001', '2024-11-21', NULL, 'https://naver.me/FY3ONkM4', NULL, '영업시간: 월,화,목,금,토 10:00-22:00(접수마감 21:00)
수,일 10:00-19:00(접수마감 18:00)
휴게시간 13:00-14:00
비고: https://blog.naver.com/sgpet2024
https://www.instagram.com/seulgi_ah2024/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(148, '9cbddafc-b400-576e-9a9f-0bf5ca95f7d1', '서울', '서울특별시', NULL, '동대문구', '이즈동물병원', '02404', '서울특별시 동대문구 이문로35길 12, 상가 C동 102호 (이문동, 래미안라그란데아파트)', '서울특별시 동대문구 이문동 257-42 래미안라그란데아파트', '0507-1431-0514', '305000001020250001', '2025-02-12', NULL, 'https://naver.me/53lrj5Uw', NULL, '영업시간: 월,수,금 09:30-19:30
화,목 09:30-21:30
토 19:30-17:30
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: http://easeah.kr/
https://pf.kakao.com/_THMin
https://blog.naver.com/easevet0219
https://www.instagram.com/ease.ah/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(149, 'e08c1ccf-31c1-5a40-bb62-49852c0e8de4', '서울', '서울특별시', NULL, '동대문구', '아이랑동물병원', '02404', '서울특별시 동대문구 이문로35길 12, 상가 A동 101호 (이문동, 래미안라그란데아파트)', '서울특별시 동대문구 이문동 257-42 래미안라그란데아파트', '02-2039-7676', '305000001020250002', '2025-03-04', NULL, 'https://naver.me/xdpT5JVk', NULL, '영업시간: 월,화,수,목,금,토 10:00-20:00(접수마감 19:30)
일 10:00-18:00(접수마감 17:30)
휴게시간 13:00-14:00
비고: http://www.irangah.co.kr/
https://pf.kakao.com/_xmbxiXn
https://blog.naver.com/irangah
https://www.instagram.com/irangah_2025', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(150, '1a073cf8-8317-52b6-8946-2ed450e395b9', '서울', '서울특별시', NULL, '중랑구', '모루 동물의료센터', '02086', '서울특별시 중랑구 망우로 373, 1층 (상봉동)', '서울특별시 중랑구 상봉동 74-43', '0507-1401-7533', '306000001020250001', '2025-03-20', NULL, 'https://naver.me/xOxgUupo', NULL, '영업시간: 월 10:00-22:00(접수마감 21:00)
화,수,목,금,토,일 10:00-20:00(접수마감 19:00)
휴게시간 13:00-14:00
매달 4번째 일요일 정기 휴무
추가 전화번호: 02-2038-7533
비고: http://www.moruamc.com/#section03
https://blog.naver.com/moruamc
https://www.instagram.com/moru_amc/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(151, '41a5fec3-f0fe-5294-81c0-a221cf7680bd', '서울', '서울특별시', NULL, '중랑구', '태능동물병원', '02033', '서울특별시 중랑구 동일로 920, 3층 (묵동)', '서울특별시 중랑구 묵동 175-2 3층', '02-973-1953', '306000001019910001', '1991-11-30', NULL, 'https://naver.me/5pwoX9JI', NULL, '영업시간: 월,화,수,목,금 09:30-19:00(접수마감 18:30)
휴게시간 13:00-14:00
토 09:30-16:00(접수마감 15:30)
매주 일요일 정기휴무
비고: https://blog.naver.com/xosmd1953
https://www.facebook.com/kjyah', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(152, 'b8852269-5b35-5630-bf59-222235596e94', '서울', '서울특별시', NULL, '중랑구', '보람동물병원', '02240', '서울특별시 중랑구 면목로 269 (면목동)', '서울특별시 중랑구 면목동 353-4', '02-434-5465', '306000001019950001', '1995-08-02', NULL, 'https://naver.me/F9NKVZld', NULL, NULL, NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(153, 'ca887adb-5111-57b7-ae3a-66ebfac6a58a', '서울', '서울특별시', NULL, '중랑구', '엔젤동물병원', '02161', '서울특별시 중랑구 겸재로 187 (면목동)', '서울특별시 중랑구 면목동 102-51', '02-435-0166', '306000001019960001', '1996-03-26', NULL, 'https://naver.me/xjgQ0rQ2', NULL, '영업시간: 월,화,수,목,금 09:30-19:30
휴게시간 13:00-14:00
토 09:30-14:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(154, '2e862710-05d0-576d-bcc5-2e73342fd0ca', '서울', '서울특별시', NULL, '중랑구', '홍상희동물병원', '02006', '서울특별시 중랑구 동일로 899, 1층 (묵동)', '서울특별시 중랑구 묵동 239-76', '02-974-0339', '306000001019970001', '1997-03-17', NULL, 'https://naver.me/5CWtjzsm', NULL, '영업시간: 월,화,수,목,금 09:30-19:00
휴게시간 13:00-14:00
토 09:30-17:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(155, '8f215716-ad91-5ca7-96c4-69d3d89c1ef9', '서울', '서울특별시', NULL, '중랑구', '하스펫탈동물병원', '02160', '서울특별시 중랑구 면목로 442-1, 1층 (면목동)', '서울특별시 중랑구 면목동 225-7', '02-435-2275', '306000001020000001', '2000-02-29', NULL, 'https://naver.me/IMy1CQ93', NULL, '영업시간: 월,화,수,목,금 10:00-20:00
토 10:00-19:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(156, '1c5e53bf-42bc-5dba-9c18-f23009521f5d', '서울', '서울특별시', NULL, '중랑구', '신내동물병원', '02048', '서울특별시 중랑구 봉화산로 103, 1층 (중화동, 삼일시티빌)', '서울특별시 중랑구 중화동 11-36 삼일시티빌 1층', '0507-1472-0002', '306000001020000002', '2000-07-21', NULL, 'https://naver.me/xiqe2fcI', NULL, '영업시간: 월,화,수,목,금 10:00-18:30(접수마감 18:00)
토 09:30-16:30(접수마감 16:00)
휴게시간 13:00-14:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(157, 'de86fb76-4f21-5281-ac6e-42edce9ab69a', '서울', '서울특별시', NULL, '중랑구', '진정훈동물병원', '02017', '서울특별시 중랑구 봉화산로 39-1, 유정빌딩 2층 (중화동)', '서울특별시 중랑구 중화동 305-44 유정빌딩', '0507-1406-0073', '306000001020010003', '2001-05-09', NULL, 'https://naver.me/xGIBo9J3', NULL, '영업시간: 월,화,수,목,금 10:00-18:00
휴게시간 13:00-14:00
토 10:00-12:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(158, 'd1c972f3-d1c0-5022-8e9c-bffbfa55c53e', '서울', '서울특별시', NULL, '중랑구', '성지동물병원', '02238', '서울특별시 중랑구 면목로 311 (면목동)', '서울특별시 중랑구 면목동 634-5', '02-493-7582', '306000001020010004', '2001-05-31', NULL, 'https://naver.me/xxYLhxxo', NULL, '영업시간: 월,화,수,목,금 10:00-19:00(접수마감 18:30)
토 10:00-15:00(접수마감 14:30)
휴게시간 13:00-14:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(159, 'be28942b-aaae-5e79-a075-a7a84dfe331a', '서울', '서울특별시', NULL, '중랑구', '금란종합동물병원', '02176', '서울특별시 중랑구 용마산로 532, 금란동물병원 (망우동)', '서울특별시 중랑구 망우동 364-27 금란동물병원', '02-492-7582', '306000001020020003', '2002-12-03', NULL, 'https://naver.me/xUw2U4jA', NULL, '영업시간: 월,화,수,목,금 10:00-20:00
휴게시간 12:30-14:00
토 10:00-19:00
일 10:30-18:30
비고: https://blog.naver.com/vca55', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(160, '4d28ff86-5d7d-5534-8cf7-7a90493687ba', '서울', '서울특별시', NULL, '중랑구', '주연동물병원', '02240', '서울특별시 중랑구 면목로 273 (면목동)', '서울특별시 중랑구 면목동 353-25', '02-2207-9931', '306000001020060001', '2006-01-04', NULL, 'https://naver.me/x2jBJxZq', NULL, '영업시간: 월,화,수,목,금 10:00-19:00
휴게시간 13:00-14:00
토 10:00-14:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(161, 'cecd1878-7959-5077-ab13-743b6fece063', '서울', '서울특별시', NULL, '중랑구', '진서동물병원', '02069', '서울특별시 중랑구 신내로10길 7 (신내동)', '서울특별시 중랑구 신내동 571-8', '0507-1318-7530', '306000001020060002', '2006-02-23', NULL, 'https://naver.me/502vXLXj', NULL, '영업시간: 월,화,수,목,금,토 09:00-19:00(접수마감 18:30)
휴게시간 13:00-14:00
매주 일요일 정기휴무
매달 2번째 월요일 휴무
추가 전화번호: 02-432-7530 / 02-432-7545 / 010-6267-0767
비고: https://blog.naver.com/vous1377
https://www.instagram.com/jinseo_1377', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(162, '8bfdc40a-9867-58dc-81b6-d938c01c3413', '서울', '서울특별시', NULL, '중랑구', '세진동물병원', '02073', '서울특별시 중랑구 망우로 415(망우동)', '서울특별시 중랑구 망우동 488-14', '02-2207-3831', '306000001020060003', '2006-02-23', NULL, 'https://naver.me/5PVD44Cs', NULL, '영업시간: 월,화,수,목,금,토,일 10:00-20:00', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(163, 'f6c0f6d4-d11c-5458-8bd9-8d83d124b9c4', '서울', '서울특별시', NULL, '중랑구', '숲속동물병원', '02162', '서울특별시 중랑구 겸재로 207, 1층 (면목동)', '서울특별시 중랑구 면목동 103-4 1층', '02-492-9303', '306000001020060006', '2006-08-01', NULL, 'https://naver.me/xktB4c3G', NULL, '영업시간: 월,화,수,목,금 10:00-19:30
휴게시간 13:00-14:00
토 10:00-14:30
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(164, '932396b1-314b-5505-af54-d4ec526ac547', '서울', '서울특별시', NULL, '중랑구', '면목동물병원', '02227', '서울특별시 중랑구 사가정로 363 (면목동)', '서울특별시 중랑구 면목동 606-6', '02-437-7579', '306000001020090001', '2009-04-08', NULL, 'https://naver.me/IItiOk10', NULL, '영업시간: 월,화,수,목,금,토 10:00-20:00(접수마감 19:30)
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(165, '15b6f702-9a7b-5e4f-9e40-d9266fcb2e22', '서울', '서울특별시', NULL, '중랑구', '하니동물병원', '02024', '서울특별시 중랑구 신내로 225, 디아뜨갤러리 142호 (신내동)', '서울특별시 중랑구 신내동 648 디아뜨갤러리', '02-3422-0977', '306000001020100001', '2010-03-26', NULL, 'https://naver.me/xAF2pk48', NULL, '영업시간: 월,화,수,목,금 10:00-19:50
토 10:00-18:40
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(166, '84b4ba26-c999-5a05-bf84-c8dcfa7d949c', '서울', '서울특별시', NULL, '중랑구', '한국동물메디컬센터', '02145', '서울특별시 중랑구 겸재로 165, 1,2층 (면목동)', '서울특별시 중랑구 면목동 119-10 1,2층', '02-2208-6788', '306000001020100002', '2010-10-27', NULL, 'https://naver.me/531oLyri', NULL, '영업시간: 화,수,목,금,토 10:00-19:00
매주 월,일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(167, 'd4502068-1588-5ef2-885d-9bf49c593680', '서울', '서울특별시', NULL, '중랑구', '닥터아이펫 동물병원', '02098', '서울특별시 중랑구 망우로 315, 2층 (상봉동)', '서울특별시 중랑구 상봉동 99-10', '0507-1321-0329', '306000001020130001', '2013-11-19', NULL, 'https://naver.me/GxkeXipd', NULL, '영업시간: 월,화,목,금,토,일 10:30-18:30(접수마감 18:00)
휴게시간 12:00-13:00
매주 수요일, 매달 2,4번째 일요일 정기휴무
비고: https://dr-ipet.qshop.ai/
https://pf.kakao.com/_Nsiws
https://www.instagram.com/dr.ipet/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(168, 'fb98f1a5-cf4f-5eb9-93ff-0803e9921bc5', '서울', '서울특별시', NULL, '중랑구', '행복이있는동물병원', '02067', '서울특별시 중랑구 봉화산로 232, B동 1층 (신내동)', '서울특별시 중랑구 신내동 405-5', '02-433-3387', '306000001020140002', '2014-12-03', NULL, 'https://naver.me/x0UgDYqO', NULL, '영업시간: 월,화,수,목,금 10:00-19:00
토 10:00-17:00
휴게시간 12:00-13:00
매주 일요일 정기휴무
비고: https://blog.naver.com/zzangyb5', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(169, '8b4cb128-2d6a-569d-8eaf-ce545358270c', '서울', '서울특별시', NULL, '중랑구', '보담동물병원', '02189', '서울특별시 중랑구 용마산로 434 (면목동, 청파빌딩)', '서울특별시 중랑구 면목동 17-31', '0507-1425-7775', '306000001020160001', '2016-04-21', NULL, 'https://naver.me/GPdQYV1K', NULL, '영업시간: 월,화,수,목,금 10:00-19:00(접수마감 18:30)
휴게시간 12:30-13:30
토 10:00-14:00(접수마감 13:30)
매주 일요일 정기휴무
비고: https://pf.kakao.com/_IMZCb
https://blog.naver.com/vet10017', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(170, '60fcec01-f7d0-534a-8b24-cdc5e7810acc', '서울', '서울특별시', NULL, '중랑구', '로얄동물암치료센터', '02140', '서울특별시 중랑구 동일로 640, 지하 2층 (면목동)', '서울특별시 중랑구 면목동 146-75', '02-494-7585', '306000001020170001', '2017-05-18', NULL, 'https://naver.me/FGEQMhXu', NULL, '영업시간: 월,화,수,목,금,토,일 00:00-24:00
비고: https://royalamc.com/
https://blog.naver.com/royalamc7582
https://www.instagram.com/royal_amc', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(171, '6729e7f7-11be-5e68-b8c4-c55cfce5ff60', '서울', '서울특별시', NULL, '중랑구', '아이봄동물병원', '02069', '서울특별시 중랑구 신내로 66 (신내동)', '서울특별시 중랑구 신내동 563-2', '0507-1371-7583', '306000001020190002', '2019-09-06', NULL, 'https://naver.me/GBFU2yAE', NULL, '영업시간: 월,화,수,목,금,토 10:00-20:00(접수마감 19:00)
휴게시간 13:00-16:00
매주 일요일 정기휴무
추가 전화번호: 02-433-7515
비고: https://blog.naver.com/ibomah
https://www.instagram.com/ibomah24', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(172, '6a42ab67-e4a9-5171-80dc-e97f78daed06', '서울', '서울특별시', NULL, '중랑구', '레미동물병원', '02232', '서울특별시 중랑구 동일로 593, 2층 (면목동)', '서울특별시 중랑구 면목동 172-93', '0507-1343-4707', '306000001020200001', '2020-06-10', NULL, 'https://naver.me/FMcMNcA0', NULL, '영업시간: 월,목,금,토,일 10:00-18:30(접수마감 18:00)
휴게시간 13:00-14:00
화 10:00-13:00(접수마감 12:30)
매주 수요일 정기휴무
추가 전화번호: 02-470-4707
비고: https://blog.naver.com/remyamc
https://www.instagram.com/remyamc/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(173, 'd5f13ccf-12cc-59de-bd46-baf8bd9b784d', '서울', '서울특별시', NULL, '중랑구', '치료해주오 동물병원', '02005', '서울특별시 중랑구 동일로 925, 3층 (묵동)', '서울특별시 중랑구 묵동 238-8', '0507-1323-7578', '306000001020200002', '2020-11-09', NULL, 'https://naver.me/xnhwRhnC', NULL, '영업시간: 월,화,수,목,금,토,일 10:00-19:00(접수마감 18:30)
휴게시간 12:30-13:30
매달 4,5번째 일요일 정기휴무
비고: https://juohospital.imweb.me/
https://pf.kakao.com/_QCybb', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(174, 'eeacaf3f-3466-57fe-b7cd-9f50e04feb86', '서울', '서울특별시', NULL, '중랑구', '닥터멍동물병원', '02202', '서울특별시 중랑구 상봉로 17, 1층 (면목동)', '서울특별시 중랑구 면목동 71-41', '02-439-7582', '306000001020210002', '2021-04-27', '641-78-00310', 'https://naver.me/GXAanHRn', NULL, '영업시간: 월,화,수,목,금 10:00-20:00(접수마감 19:00)
토,일 10:00-18:00(접수마감 17:00)
휴게시간 13:00-14:00
비고: https://blog.naver.com/dm5547505
https://www.instagram.com/dr.mungah/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(175, '33ec78fb-fbd2-5aed-af77-9a8f27798e80', '서울', '서울특별시', NULL, '중랑구', '로얄동물메디컬센터 본원', '02140', '서울특별시 중랑구 동일로 640, 2층, 3층 (면목동)', '서울특별시 중랑구 면목동 146-75', '0507-1404-7585', '306000001020230001', '2023-04-09', NULL, 'https://naver.me/GSD1OI9G', NULL, '영업시간: 월,화,수,목,금,토,일 00:00-24:00
추가 전화번호: 02-494-7582
비고: https://royalamc.com/
https://pf.kakao.com/_PEwRG
https://blog.naver.com/royalamc7582
https://www.instagram.com/royal_amc
https://youtube.com/@royalamg?si=mRzyQ6hUE9G-ZeBv
https://royalamc.com/ebook/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(176, '59945a09-31cf-5823-bf4c-493a7b4120b3', '서울', '서울특별시', NULL, '중랑구', '로얄동물외과수술센터', '02140', '서울특별시 중랑구 동일로 640, 지하1, 지상4층 (면목동)', '서울특별시 중랑구 면목동 146-75', '070-8660-0937', '306000001020230002', '2023-07-21', NULL, 'https://naver.me/x8kOfYfN', NULL, '영업시간: 화,수,목,금,토 11:00-19:00(접수마감 18:30)
매주 월,일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(177, 'cefe6297-0ab4-51b6-947b-d3dc09462c5f', '서울', '서울특별시', NULL, '중랑구', '혜원동물병원', '02228', '서울특별시 중랑구 면목로 341, 1층 (면목동)', '서울특별시 중랑구 면목동 497-7', '0503-7749-6043', '306000001020230003', '2023-11-06', NULL, 'https://naver.me/GUwqJZvF', NULL, '영업시간: 월,화,수,금 09:00-19:00
토,일 09:00-16:00
매주 목요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(178, 'c231b5ca-5bed-5d48-b49a-7d40187f8595', '서울', '서울특별시', NULL, '중랑구', '중랑차동물병원', '02118', '서울특별시 중랑구 중랑천로 81, 101호 (상봉동)', '서울특별시 중랑구 상봉동 137-16', '02-433-0787', '306000001020240001', '2024-01-02', NULL, 'https://naver.me/xTTPU48Q', NULL, '영업시간: 월,화,수,목,금 10:00-18:00
휴게시간 13:00-14:00
토 10:00-13:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(179, '90330a0e-93bc-5a50-bcf0-4ececc820b7f', '서울', '서울특별시', NULL, '중랑구', '산들동물병원', '02057', '서울특별시 중랑구 용마산로 670, C동 129,130호 (망우동, 신내역 프라디움 더 테라스)', '서울특별시 중랑구 망우동 584 신내역 프라디움 더 테라스', '02-435-7582', '306000001020240002', '2024-04-05', NULL, 'https://naver.me/xBwWZwD5', NULL, '영업시간: 월,화,목,금 10:00-20:00(접수마감 19:30)
토,일 10:00-18:00(접수마감 17:30)
휴게시간 13:00-14:00
매주 수요일 정기휴무
비고: https://pf.kakao.com/_xgDxexmG', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(180, 'a23c8e33-9cf2-58f1-ac88-46368f3806a4', '서울', '서울특별시', NULL, '성북구', '넬동물병원', '02737', '서울특별시 성북구 오패산로 75-1 (하월곡동)', '서울특별시 성북구 하월곡동 76-16', '02-6925-4347', '307000001020150001', '2015-08-04', NULL, 'https://naver.me/xucRLteJ', NULL, '영업시간: 월,화,수,금 10:00-20:00(접수마감 19:00)
토,일 10:00-19:00(접수마감 18:00)
휴게시간 13:00-14:00
매주 목요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(181, '7f8408c9-f657-5a5c-b330-5c0da077220d', '서울', '서울특별시', NULL, '성북구', '앙리 동물병원', '02835', '서울특별시 성북구 성북로 66, 1층 (성북동)', '서울특별시 성북구 성북동 155-15 1층', '0507-1457-7581', '307000001020160001', '2016-02-24', NULL, 'https://naver.me/IGJIY953', NULL, '영업시간: 월,화,수,목,금 10:00-19:20(접수마감 19:00)
휴게시간 13:00-14:00
토 10:00-17:00(접수마감 16:40)
매주 일요일 정기휴무
비고: https://blog.naver.com/henryamc
https://www.instagram.com/henry_vetclinic/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(182, '098542d0-8554-552b-90ef-8a8bde3c30d3', '서울', '서울특별시', NULL, '성북구', '스마트동물병원 길음점', '02715', '서울특별시 성북구 길음로13길 22, 103호, 104호 (길음동, 길음7구역두산위브아파트)', '서울특별시 성북구 길음동 1285 길음뉴타운7단지 두산위브상가 103호, 104호', '02-941-5575', '307000001020160002', '2016-10-06', NULL, 'https://naver.me/GXAe5jCY', NULL, '영업시간: 월,화,수,목,금 10:00-19:00(접수마감 18:30)
토 10:00-17:00(접수마감 16:30)
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://blog.naver.com/smart7582', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(183, '0644d251-3a4c-5805-9265-52370ce43036', '서울', '서울특별시', NULL, '성북구', '포유동물병원', '02751', '서울특별시 성북구 오패산로 22 (하월곡동)', '서울특별시 성북구 하월곡동 62-4', '02-912-6555', '307000001020160003', '2016-12-12', NULL, 'https://naver.me/xFLigNDO', NULL, '영업시간: 월,화,수,목,금 10:00-19:00
토 10:00-15:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(184, 'b28c09ae-4f94-5dd2-bb80-6574e875a2e6', '서울', '서울특별시', NULL, '성북구', '로이동물병원', '02830', '서울특별시 성북구 아리랑로 27 (동소문동6가)', '서울특별시 성북구 동소문동6가 237', '02-927-7878', '307000001020170001', '2017-09-19', NULL, 'https://naver.me/G6RCjUHH', NULL, '영업시간: 월,화,목,금 10:00-19:30
수 13:00-19:30
토,일 10:00-17:00
휴게시간 13:00-14:00', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(185, '679dd7c0-fcc0-5d7f-9401-c7b442204965', '서울', '서울특별시', NULL, '성북구', '성신동물병원', '02829', '서울특별시 성북구 아리랑로 18, 1층 101호 (동선동5가)', '서울특별시 성북구 동선동5가 1', '0507-1317-7517', '307000001020190001', '2019-09-27', NULL, 'https://naver.me/FsRXpiqk', NULL, '영업시간: 화,수,목,금 10:00-19:00
휴게시간 13:00-14:00
토 10:00-16:00
매주 월,일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(186, '44100601-9926-5b9c-8892-8fa6dddf3bf3', '서울', '서울특별시', NULL, '성북구', '더편한동물병원', '02727', '서울특별시 성북구 숭인로 50, 108동 상가 2층 2203호 (길음동, 더편한동물병원)', '서울 성북구 길음동 1288', '02-982-7975', '307000001020190002', '2019-11-04', NULL, 'https://naver.me/GUwqPi6O', NULL, '영업시간: 월,화,수,목,금 10:00-19:30(접수마감 19:00)
토 10:00-19:00(접수마감 18:30)
휴게시간 13:30-14:30
매주 일요일 정기휴무
비고: https://blog.naver.com/tphah
https://www.instagram.com/tph7975', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(187, '0285ab5f-dc74-5095-bc77-fe3f307fee2d', '서울', '서울특별시', NULL, '성북구', '퍼스트동물병원', '02760', '서울특별시 성북구 한천로 713, 515동 상가 206,207호 (장위동, 래미안장위퍼스트하이)', '서울 성북구 장위동 320', '02-911-7582', '307000001020200001', '2020-05-07', NULL, 'https://naver.me/GsjrvYgr', NULL, '영업시간: 월,화,수,목,금 10:00-20:00(접수마감 19:30)
토 10:00-16:00(접수마감 15:30)
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://blog.naver.com/jwfirstah
https://www.instagram.com/firstanimalhospital_grooming/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(188, 'ce10ca70-339f-591c-aee1-a6b8eb7abaad', '서울', '서울특별시', NULL, '성북구', '원러브동물의료센터', '02826', '서울특별시 성북구 아리랑로 75, 상가3동 1층 110호 (돈암동, 돈암코오롱하늘채)', '서울특별시 성북구 돈암동 644 돈암코오롱하늘채', '02-6956-0040', '307000001020200002', '2020-12-03', NULL, 'https://naver.me/GvcIDF9l', NULL, '영업시간: 월,화,금,토,일 10:00-19:00(접수마감 12:30)
휴게시간 13:00-14:00
수 10:00-13:00
매주 목요일 정기휴무
비고: https://blog.naver.com/prologue/PrologueList.naver?blogId=onelovevet
https://www.instagram.com/onelove_vet', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(189, '4ece34c2-fd34-5197-8e0c-78619128e748', '서울', '서울특별시', NULL, '성북구', '포포동물병원', '02873', '서울특별시 성북구 보문로 51, (주)참존글로벌워크 1층 (보문동7가)', '서울특별시 성북구 보문동7가 102 (주)참존글로벌워크', '02-922-7555', '307000001020220001', '2022-10-24', NULL, 'https://naver.me/FhUetPNp', NULL, '영업시간: 월,화,수,목,금 10:00-19:30(접수마감 19:00)
토 10:00-18:00(접수마감 17:30)
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://blog.naver.com/pawpaw_amc
https://www.instagram.com/pawpaw_amc
https://www.threads.com/@pawpaw_amc?xmt=AQG0T8ni0YOUq6Isn_0fw4aah9D4x-Y5Yxa6fHY3EAKjVI8', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(190, '9003557f-6e00-53ea-a52f-dd74daf794d8', '서울', '서울특별시', NULL, '성북구', '아이튼튼동물병원', '02722', '서울특별시 성북구 길음로 11, 2층 241호 (길음동, 길음역롯데캐슬트윈골드아파트)', '서울특별시 성북구 길음동 542-1 길음역롯데캐슬트윈골드아파트 241호', '0507-1464-5666', '307000001020240001', '2024-06-24', NULL, 'https://naver.me/5T485E6f', NULL, '영업시간: 월,화,목,금 09:30-20:00(접수마감 19:30)
휴게시간 13:00-14:00
토,일 09:30-15:00
매주 수요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(191, 'e8dec565-c9cb-559c-8057-cae4231a6d85', '서울', '서울특별시', NULL, '성북구', '큐동물병원', '02756', '서울특별시 성북구 장위로 81 (장위동)', '서울특별시 성북구 장위동 225-61', '02-913-8275', '307000001019980001', '1998-07-28', NULL, 'https://naver.me/5wWIGFco', NULL, '영업시간: 월,수,목,금 10:00-19:30
화 15:00-19:30
토 10:00-16:30
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(192, '97e2dea4-62d9-5f60-992f-70fa0aa78c75', '서울', '서울특별시', NULL, '성북구', '한사랑동물병원', '02880', '서울특별시 성북구 성북로 27 (성북동1가)', '서울특별시 성북구 성북동1가 115-23', '02-743-7582', '307000001019990001', '1999-01-06', NULL, 'https://naver.me/GBFzUxrp', NULL, NULL, NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(193, 'f6a11473-4f9c-5094-8228-3d177dc44de3', '서울', '서울특별시', NULL, '성북구', '나래동물병원', '02860', '서울특별시 성북구 동소문로 66 (동소문동3가)', '서울특별시 성북구 동소문동3가 79', '02-929-5496', '307000001020000001', '2000-03-14', NULL, 'https://naver.me/F2ZAkzxh', NULL, '영업시간: 월,화,수,목,금 10:00-18:00
휴게시간 11:30-14:00
토 09:00-11:30
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(194, 'b8dddcd3-b2cc-5f7c-ab4c-5b4ec6105054', '서울', '서울특별시', NULL, '성북구', '서울종합동물병원', '02871', '서울특별시 성북구 보문로 137 (보문동2가)', '서울특별시 성북구 보문동2가 49', '02-928-5599', '307000001020000004', '2000-08-01', NULL, 'https://naver.me/F2ZdbFAC', NULL, '영업시간: 월,화,수,목,금,토 09:30-20:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(195, '623e198e-9499-5ca9-a277-6da9e49fa015', '서울', '서울특별시', NULL, '성북구', '대학동물병원', '02778', '서울특별시 성북구 화랑로 299, 2층 210호 (장위동, 석계역 한일노벨리아시티)', '서울특별시 성북구 장위동 8-2 석계역 한일노벨리아시티 210호', '02-918-3344', '307000001020010002', '2001-05-07', NULL, 'https://naver.me/FW6nEreQ', NULL, '영업시간: 월,화,수,목,금 09:00-18:00(접수마감 17:30)
휴게시간 12:20-13:20
토 09:00-15:00(접수마감 14:30)
휴게시간 12:00-12:20
매주 일요일, 매달 1,3번째 월요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(196, 'b2ee7018-ab74-5657-81f1-5e6c521ac1fc', '서울', '서울특별시', NULL, '성북구', '강북동물병원', '02810', '서울특별시 성북구 종암로 65 (종암동)', '서울특별시 성북구 종암동 19-1', '02-924-4555', '307000001020010004', '2001-04-12', NULL, 'https://naver.me/xLWAAhQ7', NULL, NULL, NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(197, '5dbc57cc-c925-5c6e-8e8a-9b4d16590b43', '서울', '서울특별시', NULL, '성북구', '드림동물병원', '02846', '서울특별시 성북구 동소문로 74 (동소문동5가)', '서울특별시 성북구 동소문동5가 8-1', '02-928-7581', '307000001020030001', '2003-01-30', NULL, 'https://naver.me/FionklEX', NULL, NULL, NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(198, '75229a6f-7e44-54b6-8ed3-3636ef9f1bcd', '서울', '서울특별시', NULL, '성북구', '길음동물병원', '02735', '서울특별시 성북구 동소문로 248 (길음동, 삼부상가 102동 106호)', '서울특별시 성북구 길음동 1276', '02-913-1874', '307000001020030004', '2003-05-12', NULL, 'https://naver.me/GlJblIBr', NULL, '영업시간: 월,화,수,목,금 10:00-19:00
토 10:00-15:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(199, '32b5fcb3-f6d8-5eba-b26a-a743a564e7f1', '서울', '서울특별시', NULL, '성북구', '행복한동물병원', '02772', '서울특별시 성북구 돌곶이로 91 (장위동)', '서울특별시 성북구 장위동 64-123', '02-915-7582', '307000001020050003', '2005-08-30', NULL, 'https://naver.me/GQ1CIcZk', NULL, '영업시간: 월,화,수,목,금 10:00-19:30
휴게시간 12:30-13:30
토 10:00-15:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(200, '72b77f7e-8790-51d9-b9b5-319b24d978d7', '서울', '서울특별시', NULL, '성북구', '미소동물병원', '02810', '서울특별시 성북구 종암로 89(종암동)', '서울특별시 성북구 종암동 68-1', '02-929-1212', '307000001020060001', '2006-07-28', NULL, 'https://naver.me/x3j47CEX', NULL, NULL, NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now);

INSERT INTO `_hospital_seoul_seed_1113` (`id`, `uuid`, `region`, `si`, `gun`, `gu`, `name`, `zip_code`, `road_address`, `lot_address`, `tel`, `mgmt_no`, `licensed_at`, `business_no`, `homepage_url`, `logo_url`, `remark`, `latitude`, `longitude`, `geohash`, `created_at`, `updated_at`) VALUES
(201, 'fc13f27f-0e6c-5960-8f1d-b5eebdd6aed2', '서울', '서울특별시', NULL, '성북구', '중앙동물병원', '02784', '서울특별시 성북구 돌곶이로 56 (석관동)', '서울특별시 성북구 석관동 268-11', '02-967-0300', '307000001020070001', '2007-03-29', NULL, 'https://naver.me/FnmhSwvd', NULL, '영업시간: 월,화,수,목,금,토,일 10:00-20:00', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(202, '959a7871-66a7-5540-9418-e9c159044424', '서울', '서울특별시', NULL, '성북구', '비비펫동물병원', '02751', '서울특별시 성북구 화랑로 91 (하월곡동)', '서울특별시 성북구 하월곡동 16-7', '02-912-0028', '307000001020070003', '2007-06-28', NULL, 'https://naver.me/GG7vA3Zi', NULL, NULL, NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(203, 'f9b8e0ec-3a5a-59f1-b2ea-1042eeb29e48', '서울', '서울특별시', NULL, '성북구', '보성통증동물병원', '02711', '서울특별시 성북구 보국문로 68-1, 정호빌딩 1층 (정릉동)', '서울특별시 성북구 정릉동 285-4 정호빌딩', '0507-1320-8376', '307000001020070004', '2007-08-13', NULL, 'https://naver.me/5pwoX5Q8', NULL, '영업시간: 월,화,목,금,토 10:30-18:00(접수마감 17:30)
휴게시간 13:00-14:00
매주 수,일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(204, '252c1d4a-8ab6-5a5e-8c38-aa6907baed01', '서울', '서울특별시', NULL, '성북구', 'ZOO동물병원', '02816', '서울특별시 성북구 정릉로 328, 1층 (정릉동)', '서울특별시 성북구 정릉동 16-162', '02-914-5545', '307000001020070005', '2007-08-20', NULL, 'https://naver.me/FsRYbykr', NULL, '영업시간: 월,화,수,금 10:00-18:30(접수마감 18:00)
휴게시간 13:00-14:00
토 10:00-16:00(접수마감 15:30)
매주 목,일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(205, 'e04467df-a053-511f-b1e7-73d55ae5be65', '서울', '서울특별시', NULL, '성북구', '우리동물병원', '02726', '서울특별시 성북구 삼양로 84 (길음동)', '서울특별시 성북구 길음동 1125-8', '02-989-8575', '307000001020080003', '2008-05-13', NULL, 'https://naver.me/GFC0GzXT', NULL, '영업시간: 월,화,수,목,금 09:30-18:00(접수마감 17:30)
휴게시간 13:00-14:00
매주 토,일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(206, '0abe1575-63c8-5462-bd0a-5096a738565a', '서울', '서울특별시', NULL, '성북구', '24시애니동물병원', '02872', '서울특별시 성북구 보문로 99 (보문동5가)', '서울특별시 성북구 보문동5가 3-1', '02-926-8275', '307000001020080004', '2008-10-16', NULL, 'https://naver.me/FioxDOPU', NULL, '영업시간: 월,화,수,목,금,토,일 00:00-24:00', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(207, '036bbfd3-a11b-5e9f-8d37-8276e309c422', '서울', '서울특별시', NULL, '성북구', 'VIP동물의료센터 성북점', '02830', '서울특별시 성북구 동소문로 73, 시티플레이스 1층 101호, 비101호, 비201호, 비202호 (동소문동6가)', '서울특별시 성북구 동소문동6가 3-1 시티플레이스', '02-953-0075', '307000001020090001', '2009-04-14', NULL, 'https://naver.me/xiqJ2jjQ', NULL, '영업시간: 월,화,수,목,금,토 00:00-24:00
일 00:00-22:00
휴게시간 13:00-14:00
비고: https://www.vipah.co.kr/kr/medical/branches/seongbuk
https://pf.kakao.com/_cjixjj
https://blog.naver.com/vipah2
https://www.instagram.com/vip_amc
https://youtube.com/@vip0024?si=_TgVJcS4s4ziN1d-', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(208, '09803aeb-7d06-586a-b6b5-1aff07b3cba5', '서울', '서울특별시', NULL, '성북구', '태양동물병원', '02788', '서울특별시 성북구 돌곶이로 31 (석관동)', '서울특별시 성북구 석관동 332-23', '02-969-0075', '307000001020100001', '2010-02-11', NULL, 'https://naver.me/xUwx6KH1', NULL, '영업시간: 월,화,목,금 10:00-18:30(접수마감 18:25)
토 10:00-16:00(접수마감 15:55)
휴게시간 13:00-14:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(209, '81d92d18-b012-555f-9ba6-9f92e5b3c08d', '서울', '서울특별시', NULL, '성북구', '쓰담쓰담동물병원', '02803', '서울특별시 성북구 종암로 113 (종암동)', '서울특별시 성북구 종암동 86-1', '02-927-7585', '307000001020100002', '2010-04-14', NULL, 'https://naver.me/GYC6QWfA', NULL, '영업시간: 월,화,목,금 10:30-19:00(접수마감 18:40)
휴게시간 13:00-14:00
수 14:00-21:00(접수마감 20:40)
토 09:00-14:00
매주 일요일 정기휴무
비고: https://blog.naver.com/ss_dam', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(210, '950e70cc-bb9f-531b-b16b-8faa53771b0f', '서울', '서울특별시', NULL, '성북구', '호담동물병원', '02733', '서울특별시 성북구 동소문로 302 (하월곡동)', '서울특별시 성북구 하월곡동 88-677', '02-915-5301', '307000001020130001', '2013-05-07', NULL, 'https://naver.me/5S9lN8Wo', NULL, '영업시간: 월,화,수,목,금 10:00-19:30(접수마감 19:00)
토 10:00-17:30(접수마감 17:00)
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(211, 'cc7acc0b-bbc3-5ce5-82c0-1e073d6ab7a4', '서울', '서울특별시', NULL, '성북구', '꿈의숲동물병원', '02757', '서울특별시 성북구 돌곶이로 220, 105동 112호 (장위동, 꿈의숲코오롱하늘채아파트)', '서울특별시 성북구 장위동 319 꿈의숲코오롱하늘채아파트 105동 112호', '02-915-5485', '307000001020140001', '2014-01-07', NULL, 'https://naver.me/FV75DPOK', NULL, '영업시간: 월,화,수,목,금 10:00-18:30
토 10:00-15:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(212, '49d9518f-4789-546c-8dea-2c2474913f15', '서울', '서울특별시', NULL, '성북구', '도담도담동물병원', '02751', '서울특별시 성북구 화랑로 76 (하월곡동, 코업스타클래스 1층)', '서울특별시 성북구 하월곡동 46-73 코업스타클래스 1층', '02-943-7582', '307000001020140002', '2014-04-02', NULL, 'https://naver.me/5Jp2Nypi', NULL, '영업시간: 월,화,수,목,금 09:30-21:00(접수마감 20:00)
토,일 10:00-18:00(접수마감 17:00)
휴게시간 13:00-14:00', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(213, '315d5c00-5295-5ed3-8d55-2b5ad1900beb', '서울', '서울특별시', NULL, '성북구', '카카오N동물병원', '02720', '서울특별시 성북구 길음로 33 (길음동, 길음뉴타운 제상가비동 제지2층 25호)', '서울특별시 성북구 길음동 1284 길음뉴타운 제상가비동 제지2층 25호', '02-942-4883', '307000001020140003', '2014-05-01', NULL, 'https://naver.me/5A3NHpcO', NULL, '영업시간: 월,화,수,목,금,토 10:00-19:30
휴게시간 13:00-14:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(214, '2f071308-13f2-5c88-91cf-444c81dd59df', '서울', '서울특별시', NULL, '강북구', 'N동물의료센터 강북점', '01165', '서울특별시 강북구 도봉로 104, 1, B1, B2층 (미아동)', '서울특별시 강북구 미아동 138-19', '02-984-0075', '308000001020250001', '2025-04-03', NULL, 'https://naver.me/Fio7gvv0', NULL, '영업시간: 월,화,수,목,금,토,일 00:00-24:00
휴게시간 12:30-14:00
비고: https://www.namc.co.kr/
https://blog.naver.com/gangbuknamc
https://www.instagram.com/gangbuk.namc
https://www.facebook.com/gangbuknamc', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(215, '758110d3-144c-5e86-9ecb-94e6c9782fb2', '서울', '서울특별시', NULL, '강북구', '봄날에동물병원', '01193', '서울특별시 강북구 삼양로19길 214, 금강빌딩 지1층 (미아동)', '서울특별시 강북구 미아동 1353-7 금강빌딩 지1층', '02-6949-1579', '308000001020260001', '2026-05-28', NULL, 'https://naver.me/FjmCkrep', NULL, '영업시간: 월,화,수,목,금,토 10:00-20:00(접수마감 19:30)
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://pf.kakao.com/_xkxmhGX
https://blog.naver.com/bomnaleah
https://www.instagram.com/bomnaleah', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(216, 'dfc22a1b-3a28-5435-b860-376a40cc1e68', '서울', '서울특별시', NULL, '강북구', '삼양동물병원', '01174', '서울특별시 강북구 삼양로 190, 백운M빌딩 1층 (미아동)', '서울특별시 강북구 미아동 734-258 백운M빌딩', '02-989-9552', '308000001019920001', '1992-08-18', NULL, 'https://naver.me/FxFp7nB4', NULL, NULL, NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(217, 'c5b54d68-d745-5fe9-b8e5-342dce516fad', '서울', '서울특별시', NULL, '강북구', '중앙동물병원', '01165', '서울특별시 강북구 도봉로 88 (미아동)', '서울특별시 강북구 미아동 98-39', '02-982-8698', '308000001019950001', '1995-09-06', NULL, 'https://naver.me/FbOTRd2B', NULL, '영업시간: 월,화,수,목,금,토 10:00-20:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(218, 'd0531dda-d98b-5d2c-b4b6-6ef68812a239', '서울', '서울특별시', NULL, '강북구', '동물병원 위드', '01081', '서울특별시 강북구 덕릉로 79 (수유동)', '서울특별시 강북구 수유동 47-69', '02-904-0075', '308000001019970001', '1997-08-18', NULL, 'https://naver.me/IFg0Vzgl', NULL, '영업시간: 월,화,수,금 09:30-18:30
토 09:30-15:00
휴게시간 12:00-13:00
매주 목,일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(219, '680b0cf8-d3ac-501a-95ff-6873b83c5d6b', '서울', '서울특별시', NULL, '강북구', '사랑동물병원', '01029', '서울특별시 강북구 삼양로123길 6-12 (수유동)', '서울특별시 강북구 수유동 319-12 삼흥연립', '0507-1304-4304', '308000001019990001', '1999-01-07', NULL, 'https://naver.me/GipXoK4j', NULL, '영업시간: 월,화,수,목,금,토 10:00-19:00
일 14:00-17:00', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(220, '88c25104-abfa-5b9b-bdfa-a4541f0cfdf5', '서울', '서울특별시', NULL, '강북구', '현대종합동물병원', '01051', '서울특별시 강북구 노해로 94 (수유동)', '서울특별시 강북구 수유동 252-199', '02-999-9110', '308000001020020001', '2002-04-11', NULL, 'https://naver.me/xX7jVRF2', NULL, '영업시간: 월,화,수,목,금 09:00-21:00
토 09:00-19:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(221, 'dbdcd688-8c15-5077-894a-a14cd1253208', '서울', '서울특별시', NULL, '강북구', '솔샘동물병원', '01195', '서울특별시 강북구 삼양로27길 19, 상가 204동 108호 (미아동, 삼성래미안트리베라아파트)', '서울특별시 강북구 미아동 812 삼성래미안트리베라아파트', '02-988-7582', '308000001020020002', '2002-10-15', NULL, 'https://naver.me/FoEGV41b', NULL, '영업시간: 월,화,수,목,금 09:50-18:50
토 09:30-15:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(222, '2ef7ccbc-a046-5fa1-9a64-69a7f45e59f3', '서울', '서울특별시', NULL, '강북구', '애니케어동물병원', '01026', '서울특별시 강북구 삼양로 499 (수유동)', '서울특별시 강북구 수유동 279-290', '0507-1484-1033', '308000001020020003', '2002-06-19', NULL, 'https://naver.me/xMjD0mmR', NULL, '영업시간: 월,화,수,목,금 10:00-19:00
토 10:00-18:00
휴게시간 13:00-14:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(223, '3e42b417-0e51-5188-bac4-033c52726978', '서울', '서울특별시', NULL, '강북구', '대형동물병원', '01039', '서울특별시 강북구 한천로 1135(수유동)', '서울특별시 강북구 수유동 266-20', '02-998-1785', '308000001020030003', '2003-04-07', NULL, 'https://naver.me/I55qMgem', NULL, '영업시간: 월,화,수,목,금 09:30-18:30(접수마감 18:00)
휴게시간 12:30-14:00
토 09:30-12:30(접수마감 12:00)
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(224, '90626591-44f7-5eee-811a-6a79e0f392cd', '서울', '서울특별시', NULL, '강북구', '창문동물병원', '01222', '서울특별시 강북구 월계로 35 (미아동)', '서울특별시 강북구 미아동 48-24', '02-988-0251', '308000001020030004', '2003-06-26', NULL, 'https://naver.me/GV2rZcp0', NULL, '영업시간: 월,화,수,목,금 09:30-18:30
휴게시간 13:00-14:00
토 09:30-15:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(225, '59c4372f-5ae5-55b4-aa37-27722afdc07a', '서울', '서울특별시', NULL, '강북구', '위즈동물병원', '01133', '서울특별시 강북구 도봉로 202 (미아동)', '서울특별시 강북구 미아동 197-9', '02-987-7959', '308000001020030005', '2003-07-18', NULL, 'https://naver.me/GZZuJjx2', NULL, '영업시간: 월,화,수,금 10:00-20:00
토 10:00-19:00
매주 목,일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(226, '154aa747-f470-5278-92e9-9e7ceee7da39', '서울', '서울특별시', NULL, '강북구', '동물을사랑하는사람들', '01060', '서울특별시 강북구 도봉로98길 56 (번동)', '서울특별시 강북구 번동 471-1', '02-990-7588', '308000001020040004', '2004-11-01', NULL, 'https://naver.me/x7nXx2oE', NULL, '영업시간: 월,화,수,목,금 10:00-19:30(접수마감 19:20)
토 10:00-17:00(접수마감 16:50)
휴게시간 14:00-15:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(227, 'ef9a9234-a9d9-5601-b886-0e7576e223ef', '서울', '서울특별시', NULL, '강북구', '강북동물병원', '01224', '서울특별시 강북구 오현로 194 (번동, 덕수빌딩 1층)', '서울특별시 강북구 번동 309 덕수빌딩 1층', '02-985-7525', '308000001020040005', '2004-12-08', NULL, 'https://naver.me/GO6ZLzil', NULL, '영업시간: 월,화,수,목,금 09:30-19:00
토 09:30-18:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(228, 'ce04fe9d-c421-50af-b66f-fac93f1257a9', '서울', '서울특별시', NULL, '강북구', '삼성동물병원', '01200', '서울특별시 강북구 삼양로19길 25, 110동 지층 1-2,1-3호 (미아동, 삼성래미안트리베라1차아파트)', '서울특별시 강북구 미아동 813 지층 1-2, 1-3호 110동', '02-980-2340', '308000001020070001', '2007-10-23', NULL, 'https://naver.me/FUhodVG4', NULL, '영업시간: 월,화,수,목,금 10:00-19:00
토 10:00-17:00
매주 일요일 정기휴무
비고: https://blog.naver.com/samsung_vet', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(229, 'ff6ee274-8a52-5491-ac67-c0e48080c4b9', '서울', '서울특별시', NULL, '강북구', '보노보노 동물병원', '01111', '서울특별시 강북구 삼양로 336, 예향교회 1층 (수유동)', '서울특별시 강북구 수유동 472-268 예향교회 1층', '0507-1412-5525', '308000001020090001', '2009-07-07', NULL, 'https://naver.me/5chRUbes', NULL, '영업시간: 월,화,목,금,토 10:00-18:30(접수마감 18:00)
휴게시간 13:00-14:00
매주 수,일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(230, '7952c913-6863-5c9d-9715-e51868b8bf1d', '서울', '서울특별시', NULL, '강북구', '호동물병원', '01237', '서울특별시 강북구 월계로 57, 2층 (미아동)', '서울특별시 강북구 미아동 8-8 2층', '02-988-6543', '308000001020090002', '2009-09-25', NULL, 'https://naver.me/Fio7kOZd', NULL, '영업시간: 월,화,수,목,금 10:00-19:00(접수마감 18:30)
토 10:00-18:00(접수마감 17:30)
휴게시간 13:00-14:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(231, 'd3828aa4-56e7-515d-a690-803bb053f712', '서울', '서울특별시', NULL, '강북구', '쿠키동물병원', '01195', '서울특별시 강북구 삼양로27길 19 (미아동, 래미안트리베라 201동 116호)', '서울특별시 강북구 미아동 812 래미안트리베라 201동 116호', '02-986-9875', '308000001020100001', '2010-09-17', NULL, 'https://naver.me/xa5AWKI1', NULL, '영업시간: 월,화,수,목,금,토 09:30-18:30
일 11:00-16:00', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(232, 'da7adfca-a0b2-54cc-9de2-8bd92ee86d75', '서울', '서울특별시', NULL, '강북구', '봉식동물병원', '01122', '서울특별시 강북구 삼양로 252 (미아동)', '서울특별시 강북구 미아동 777-3', '02-983-7000', '308000001020130001', '2013-02-22', NULL, 'https://naver.me/FgHPId0C', NULL, NULL, NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(233, '1fea50f0-98be-5d42-9f4c-e54e77005e16', '서울', '서울특별시', NULL, '강북구', '스마트동물병원', '01187', '서울특별시 강북구 솔샘로 203-2, 1층 (미아동)', '서울특별시 강북구 미아동 839-223 1층', '02-987-7588', '308000001020140001', '2014-02-06', NULL, 'https://naver.me/5KbXbzpH', NULL, '영업시간: 월,화,수,목,금 10:00-19:00
토,일 10:00-17:00
매달 2,4번째 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(234, 'f2501f14-8e8a-5202-878b-4c2b4373c91f', '서울', '서울특별시', NULL, '강북구', 'H동물병원', '01196', '서울특별시 강북구 삼양로27길 35-21, 미아프라자 106호 (미아동)', '서울특별시 강북구 미아동 1357-6 미아프라자 106호', '02-984-7588', '308000001020150001', '2015-06-05', NULL, 'https://naver.me/xQe2UNGn', NULL, '비고: https://blog.naver.com/hpetdoc', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(235, 'dd534872-a9ac-5971-901e-72074130e0c0', '서울', '서울특별시', NULL, '강북구', '꼬마동물병원', '01033', '서울특별시 강북구 삼양로117길 5, 1층 (수유동)', '서울특별시 강북구 수유동 340-2', '02-993-8266', '308000001020150002', '2015-08-18', NULL, 'https://naver.me/xf5IMQTV', NULL, '영업시간: 월,화,수,목,금 10:00-19:00
토 10:00-17:00
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://blog.naver.com/ggomaah', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(236, 'a774f518-f595-56fa-96c5-d7ec9193eb3b', '서울', '서울특별시', NULL, '강북구', '24시 바른펫 동물의료센터', '01077', '서울특별시 강북구 노해로 65, 1, 2층 (수유동, 리안스페이스)', '서울특별시 강북구 수유동 39-10 1, 2층', '02-903-7582', '308000001020170001', '2017-06-05', NULL, 'https://naver.me/5eUciHJu', NULL, '영업시간: 월,화,수,목,금,토,일 00:00-24:00', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(237, '1e79dbc2-7baf-51da-b704-029c405eb590', '서울', '서울특별시', NULL, '강북구', '24시 루시드동물메디컬센터 미아 본점', '01220', '서울특별시 강북구 월계로 3, 덕신빌딩 4층 (미아동)', '서울특별시 강북구 미아동 42-11 덕신빌딩 4층', '0507-1442-7916', '308000001020190001', '2019-01-30', NULL, 'https://naver.me/5GpYX5fB', NULL, '영업시간: 월,화,수,목,금,토,일 00:00-24:00
비고: https://www.lucidamc.co.kr/
https://linktr.ee/lucidamc_
https://blog.naver.com/lucidamc
https://www.instagram.com/lucidamc
https://youtube.com/@lucidamc?si=wci8D9N-CmpbYJtr', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(238, '782d0ed0-b683-5d69-bfe5-46531f4fa72d', '서울', '서울특별시', NULL, '강북구', '아이사랑동물병원', '01201', '서울특별시 강북구 삼양로24길 19, 102동 110호 (미아동, 현대성우아파트)', '서울특별시 강북구 미아동 561-2 현대성우아파트 102동 110호', '0507-1330-7583', '308000001020190002', '2019-04-24', NULL, 'https://naver.me/G65wKe2g', NULL, '영업시간: 월,화,수,목,금 10:00-19:30(접수마감 18:30)
토,일 10:00-18:00(접수마감 17:00)
휴게시간 13:00-14:00
매달 5번째 일요일 정기휴무
비고: https://blog.naver.com/365isarang
https://www.instagram.com/365isarang/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(239, 'ad7b4395-91eb-5d0e-afc7-b9eb9af63f43', '서울', '서울특별시', NULL, '강북구', '모네동물피부과', '01164', '서울특별시 강북구 도봉로 110-1, 4층 (미아동)', '서울특별시 강북구 미아동 137-24', '0507-1324-3121', '308000001020210001', '2021-09-28', NULL, 'https://naver.me/FiocZfc6', NULL, '영업시간: 월,화,수,목,금,토 09:30-18:30
매주 일요일 정기휴무
비고: https://m.blog.naver.com/ossvet6513?tab=1
https://www.instagram.com/monetdvm_', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(240, '209bdf41-b45c-53fd-b907-e86d3db911e3', '서울', '서울특별시', NULL, '강북구', '마인동물의료센터', '01068', '서울특별시 강북구 덕릉로 133, 해솔빌딩 1층 102호, B1층 102호 (번동)', '서울특별시 강북구 번동 411-8 해솔빌딩 1층 102호, B1층 102호', '02-2039-8900', '308000001020220001', '2022-06-29', NULL, 'https://naver.me/5dupgZS8', NULL, '영업시간: 월,화,수,목,금,토,일 10:00-19:00(접수마감 18:30)
휴게시간 13:00-14:00
목요일(왕원장님), 일요일(조원장님) 휴무
비고: https://blog.naver.com/mineamc
https://www.instagram.com/mine_animal_hospital', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(241, '9585f6ae-808f-5348-8076-a2cbfb3126e4', '서울', '서울특별시', NULL, '도봉구', '퓨리나 동물병원', '01447', '서울특별시 도봉구 도봉로 469 (쌍문동)', '서울특별시 도봉구 쌍문동 96-25', '02-900-9929', '309000001019900001', '1990-09-19', NULL, 'https://naver.me/x0UghB9D', NULL, '영업시간: 월,화,수,목,금 10:00-18:00
휴게시간 13:00-14:00
토 10:00-16:00
매주 일요일 정기휴무
비고: https://blog.naver.com/purinaclinic', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(242, 'e0337607-3c96-5c56-82bb-9d62da9a32d1', '서울', '서울특별시', NULL, '도봉구', '신창동물병원', '01473', '서울특별시 도봉구 덕릉로 230 (창동)', '서울특별시 도봉구 창3동 557-100', '02-992-9414', '309000001019940001', '1994-12-23', NULL, 'https://naver.me/xrSOkFNm', NULL, '영업시간: 월,화,수,목,금,토 10:00-19:00
휴게시간 12:30-13:10
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(243, 'e5e1257e-fd3f-563c-a9d0-cf146356f0ca', '서울', '서울특별시', NULL, '도봉구', '화신종합동물병원', '01356', '서울특별시 도봉구 도당로 63 (방학동)', '서울특별시 도봉구 방학동 664-11 15통5반 101호', '0507-1409-6101', '309000001019950002', '1995-07-07', NULL, 'https://naver.me/xCt1gEpb', NULL, '영업시간: 월,화,수,목,금 09:00-19:00
토,일 09:00-17:00
휴게시간 11:00-12:00', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(244, '56426728-6d7c-558f-b9e6-da6f3c8fd1f7', '서울', '서울특별시', NULL, '도봉구', '한빛동물병원', '01474', '서울특별시 도봉구 덕릉로 256 (창동)', '서울특별시 도봉구 창동 568-5', '02-992-0074', '309000001019990001', '1999-05-26', NULL, 'https://naver.me/xhzSnUiD', NULL, '영업시간: 월,화,수,목,금 10:00-19:00
토 10:00-18:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(245, '94478069-1cf4-56b8-b844-e0fe7dbd67d4', '서울', '서울특별시', NULL, '도봉구', '방학동물병원', '01350', '서울특별시 도봉구 도봉로 723 (방학동)', '서울특별시 도봉구 방학동 653-17', '02-3494-0075', '309000001019990002', '1999-12-02', NULL, 'https://naver.me/xLW8FqKg', NULL, '영업시간: 월,화,수,목,금 09:30-19:00
토,일 09:30-18:00
휴게시간 12:00-14:00', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(246, '9220645b-427b-576f-954d-92d964dcdff7', '서울', '서울특별시', NULL, '도봉구', '가나동물병원', '01356', '서울특별시 도봉구 방학로 162 (방학동)', '서울특별시 도봉구 방학동 665-11 2통6반 삼익세라믹아파트 105동 503호', '02-3491-4748', '309000001020020001', '2002-11-26', NULL, 'https://naver.me/G38uNGhp', NULL, '영업시간: 월,화,수,목,금 09:30-19:00
토 09:30-14:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(247, '14b7b393-2f32-56b7-bf3f-eb4950c69c6a', '서울', '서울특별시', NULL, '도봉구', '삼성동물병원', '01442', '서울특별시 도봉구 도봉로 499, 1층 (쌍문동)', '서울특별시 도봉구 쌍문동 88-115 1층', '0507-1417-7594', '309000001020050002', '2005-01-13', NULL, 'https://naver.me/5vcpz2HB', NULL, '영업시간: 월,화,수,목,금,토 09:30-19:00(접수마감 18:30)
휴게시간 12:30-13:30
일 15:00-18:00', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(248, '3e98c28e-7238-588a-b2d4-8254b62ecc97', '서울', '서울특별시', NULL, '도봉구', '유현동물병원', '01383', '서울특별시 도봉구 방학로 11길 10 (방학동, 한화아파트 상가)', '서울특별시 도봉구 방학동 731 한화아파트 상가 105호', '02-955-2882', '309000001020050006', '2005-10-21', NULL, 'https://naver.me/FMc8awct', NULL, '영업시간: 월,화,수,목,금 09:30-20:00
토 09:30-18:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(249, '727ed66f-a161-503f-a222-1218243a446d', '서울', '서울특별시', NULL, '도봉구', '365동물병원', '01335', '서울특별시 도봉구 방학로 54 (방학동)', '서울특별시 도봉구 방학동 713-35', '02-6402-0365', '309000001020130001', '2013-03-13', NULL, 'https://naver.me/xtg3tOit', NULL, '영업시간: 월,화,수,목,금 10:00-19:00(접수마감 18:30)
토 10:00-17:00(접수마감 16:30)
매주 일요일 정기휴무
비고: https://blog.naver.com/365ah
https://www.instagram.com/365_vet', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(250, 'b1e6d204-54e8-5866-bf7f-2674bd3dc134', '서울', '서울특별시', NULL, '도봉구', '하비동물병원', '01405', '서울특별시 도봉구 노해로65길 14, 1층, 지층 (창동, 영일빌딩)', '서울특별시 도봉구 창동 75-4', '0507-1448-9981', '309000001020130002', '2013-09-04', NULL, 'https://naver.me/56Rsb57B', NULL, '영업시간: 월,화,수,목,금 10:00-19:00
토 09:00-18:00
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://blog.naver.com/habianimal', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(251, 'ab4062db-0f06-594e-8bfc-d22bc458c373', '서울', '서울특별시', NULL, '도봉구', '별난동물병원', '01392', '서울특별시 도봉구 도봉로 603, 1층, 지층 (쌍문동)', '서울특별시 도봉구 쌍문동 716-31', '02-905-9119', '309000001020140001', '2014-03-10', NULL, 'https://naver.me/5xj2cSi7', NULL, '영업시간: 월,화,수,목,금,토 10:00-21:00
매주 일요일 정기휴무
비고: https://blog.naver.com/jinsan1', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(252, 'cbc11d18-d6b3-5f6f-bd93-f485e7d7193b', '서울', '서울특별시', NULL, '도봉구', '트윈스동물병원', '01459', '서울특별시 도봉구 도봉로110다길 20 (창동)', '서울특별시 도봉구 창동 650-11', '02-906-7575', '309000001020170002', '2017-07-20', NULL, 'https://naver.me/FHlkmxqj', NULL, '영업시간: 월,수,목,금 10:00-19:00
토 10:00-17:00
휴게시간 13:00-14:00
매주 화,일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(253, 'baa2e931-dff4-567a-ae4c-f3838fc0cd4b', '서울', '서울특별시', NULL, '도봉구', '해봄동물병원', '01320', '서울특별시 도봉구 도봉로180길 28, 도봉투웨니퍼스트2단지 (도봉동)', '서울특별시 도봉구 도봉동 62-43 도봉투웨니퍼스트2단지', '02-954-6990', '309000001020170004', '2017-10-24', NULL, 'https://naver.me/5ZJMKKhu', NULL, '영업시간: 월,화,수,목,금 10:00-20:00
토 10:00-18:00
휴게시간 12:30-13:00
매주 일요일 정기휴무
비고: https://blog.naver.com/bowwows', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(254, 'b37c6a5e-0212-504e-a3f2-e445e7f4c842', '서울', '서울특별시', NULL, '도봉구', '태일동물치과병원', '01394', '서울특별시 도봉구 해등로 184 (쌍문동)', '서울특별시 도봉구 쌍문동 45-8', '0507-1388-0095', '309000001020180001', '2018-01-04', NULL, 'https://naver.me/Fcmc3VlU', NULL, '영업시간: 월,화,수,금 08:00-18:00(접수마감 17:30)
토 07:00-16:00(접수마감 13:30)
휴게시간 13:00-14:00
매주 목,일요일 정기휴무, 마지막주 토요일 13:00까지 진료
비고: http://taeilanimaldentistry.com/
http://taeilanimaldentistry.com/
https://youtube.com/@animalhospitaltaeil?si=MSy62zHypv7pg73b', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(255, '31289600-9242-551f-9e38-715b38cad874', '서울', '서울특별시', NULL, '도봉구', '둘리동물병원', '01453', '서울특별시 도봉구 도봉로 502, 1층 (창동)', '서울특별시 도봉구 창동 661-64', '0507-1352-0085', '309000001020180004', '2018-10-18', NULL, 'https://naver.me/5uIrb2cV', NULL, '영업시간: 월,화,수,목,금,토 10:00-18:10(접수마감 12:10, 17:50)
일 10:00-17:10(접수마감 12:10, 16:50)
휴게시간 12:30-13:30', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(256, 'fb5601ad-0042-5309-bb83-f07f56142787', '서울', '서울특별시', NULL, '도봉구', '도담동물병원', '01304', '서울특별시 도봉구 도봉로 875 (도봉동)', '서울특별시 도봉구 도봉동 562-26', '02-955-8400', '309000001020180006', '2018-11-15', NULL, 'https://naver.me/5FmStZh6', NULL, '영업시간: 월,화,수,목,금 09:00-19:00
토 10:00-17:00
휴게시간 13:00-14:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(257, '0d80344e-1452-53fe-aee6-2acd79f7ea2b', '서울', '서울특별시', NULL, '도봉구', '현대종합동물병원', '01346', '서울특별시 도봉구 도봉로 669, 1층 (방학동)', '서울특별시 도봉구 방학동 680-1 1층', '02-3491-8000', '309000001020190002', '2019-04-10', NULL, 'https://naver.me/x0Us59KD', NULL, '영업시간: 월,화,수,목,금,토 09:00-21:00
일 09:00-20:00', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(258, '87d97ac4-45de-56a3-8ad2-5fbb272946fd', '서울', '서울특별시', NULL, '도봉구', '빛가온동물병원', '01328', '서울특별시 도봉구 마들로 695, 1층 (도봉동)', '서울특별시 도봉구 도봉동 623-103 1층', '02-6369-0075', '309000001020190003', '2026-08-03', NULL, 'https://naver.me/GfCSGLdB', NULL, '영업시간: 월,화,수,목,금 10:00-18:30
토 10:00-16:00
휴게시간 13:00-14:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(259, '704af7c6-6c69-59dd-bad0-445d5a382e5d', '서울', '서울특별시', NULL, '도봉구', '김미경동물병원', '01330', '서울특별시 도봉구 마들로 664, 킴스타워 2층 (도봉동)', '서울특별시 도봉구 도봉동 636-12 킴스타워', '0507-1309-6530', '309000001020190004', '2019-09-05', NULL, 'https://naver.me/GpCAg6Br', NULL, '영업시간: 월,화,수,목,금,토 09:30-19:00(접수마감 18:30)
일 09:30-18:00(접수마감 17:30)
휴게시간 12:30-13:30
추가 전화번호: 02-955-6530
비고: https://pf.kakao.com/_bmXYn
https://blog.naver.com/mkjh5747
https://www.instagram.com/kimmikung_vet/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(260, '1d52bd89-7989-54f7-aff3-1522c4033d1e', '서울', '서울특별시', NULL, '도봉구', '보듬동물병원', '01429', '서울특별시 도봉구 해등로 255, 101동 1층 121~123호 (쌍문동, 에벤에셀아파트)', '서울특별시 도봉구 쌍문동 256 에벤에셀아파트', '0507-1335-7544', '309000001020210001', '2021-04-21', NULL, 'https://naver.me/GV2R3Z4i', NULL, '영업시간: 월,화,수,목,금 09:30-19:30(접수마감 19:00)
토 09:30-18:00(접수마감 17:30)
휴게시간 13:00-14:00
매주 일요일 정기휴무
추가 전화번호: 02-6954-7544
비고: https://blog.naver.com/bodeumah_
https://www.instagram.com/bodeumah', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(261, '2986faca-4f70-5191-b052-8e24e435be06', '서울', '서울특별시', NULL, '도봉구', '사랑해요동물병원', '01375', '서울특별시 도봉구 시루봉로 59, 104호 (쌍문동)', '서울특별시 도봉구 쌍문동 262-10 104호', '02-907-7512', '309000001020220001', '2022-04-27', NULL, 'https://naver.me/GXA3Ky2v', NULL, '영업시간: 월,화,수,목,금 09:30-19:00
토 09:30-18:00
휴게시간 13:00-14:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(262, 'cfbcc8a3-6419-57d7-9f2e-064dad2f4f1d', '서울', '서울특별시', NULL, '도봉구', '아이조은동물병원', '01387', '서울특별시 도봉구 해등로26길 7, 111, 112호 (쌍문동)', '서울특별시 도봉구 쌍문동 215-1', '02-900-7555', '309000001020220002', '2022-05-24', NULL, 'https://naver.me/xMjyuFow', NULL, '영업시간: 월,화,수,목,금,토 10:00-20:00(접수마감 19:30)
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://pf.kakao.com/_xdpexcb
https://blog.naver.com/ijoeunah
https://www.instagram.com/ijoeunah', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(263, 'c39f0c11-7923-56bb-bb45-c23ad5fe8976', '서울', '서울특별시', NULL, '도봉구', '24시 딜라이트 동물의료센터', '01426', '서울특별시 도봉구 도봉로 578, 2층 2호 (창동)', '서울특별시 도봉구 창동 715-1', '02-904-1004', '309000001020230001', '2023-06-01', NULL, 'https://naver.me/GYCbHQsH', NULL, '영업시간: 월,화,수,목,금,토,일 00:00-24:00
비고: http://delightamc.com/
https://blog.naver.com/delightamc
https://www.instagram.com/delight_animal_hospital/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(264, '12ee0ea1-d2b8-56d8-9749-9f555583f7fc', '서울', '서울특별시', NULL, '도봉구', '동물병원비아츠', '01372', '서울특별시 도봉구 우이천로 446-3 (쌍문동)', '서울특별시 도봉구 쌍문동 474-4', '02-999-7582', '309000001020230002', '2023-06-14', NULL, 'https://naver.me/GwpcP5y4', NULL, '영업시간: 월,화,수,목,금,토 10:00-19:00(접수마감 18:30)
휴게시간 12:30-13:30
매주 일요일 정기휴무
비고: https://vee-arts.com/
https://blog.naver.com/veeart
https://cafe.naver.com/veearts', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(265, '17382ab5-b822-57d4-bf07-c221b13abc79', '서울', '서울특별시', NULL, '노원구', '키움동물병원', '01827', '서울특별시 노원구 노원로1길 9 (공릉동, 해중빌딩)', '서울특별시 노원구 공릉동 90-1 해중빌딩 105호', '02-949-7582', '310000001020160003', '2016-05-30', NULL, 'https://naver.me/xmx6d8LL', NULL, '영업시간: 월,화,수,목,금 10:00-19:00
토 10:00-18:00
휴게시간 13:00-14:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(266, '0f2f0ec4-e857-5aca-b1af-83356a917926', '서울', '서울특별시', NULL, '노원구', '웰니스 동물병원', '01906', '서울특별시 노원구 마들로3길 15, 월계이마트 2층 (월계동)', '서울특별시 노원구 월계동 333-1 월계이마트', '02-949-0975', '310000001020180002', '2018-04-03', NULL, 'https://naver.me/xWTYqRgF', NULL, '영업시간: 월,수,목,금,토,일 10:00-19:30
매주 화요일 정기휴무
추가 전화번호: 010-9897-4775
비고: https://pf.kakao.com/_sxkHxlb
https://blog.naver.com/lkhaha3
https://www.instagram.com/wellis_kinder', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(267, '054919a5-390a-52d5-b958-7406739566fd', '서울', '서울특별시', NULL, '노원구', '닥터스종합동물병원', '01885', '서울특별시 노원구 월계로 336, 상천빌딩 1층 (월계동)', '서울특별시 노원구 월계동 292-59 상천빌딩1층', '02-905-7588', '310000001020180003', '2018-05-09', NULL, 'https://naver.me/5wWet5CY', NULL, '영업시간: 월,화,수,목,금,토,일 10:00-21:00(접수마감 20:30)
휴게시간 12:30-13:30. 17:30-18:30', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(268, '24b60ed6-773e-57bf-820d-404180611b79', '서울', '서울특별시', NULL, '노원구', 'VIP동물의료센터 노원점', '01767', '서울특별시 노원구 동일로 1333 (상계동)', '서울특별시 노원구 상계동 763-5', '02-931-1333', '310000001020190001', '2019-08-21', NULL, 'https://naver.me/x5Gz79S2', NULL, '영업시간: 월,화,수,목,금,토,일 00:00-24:00
휴게시간 13:00-14:00
비고: https://www.vipah.co.kr/kr/medical/branches/nowon
https://blog.naver.com/dbswhdaud69288
https://www.instagram.com/vip_amc
https://youtube.com/@vip0024?si=y_koK9XZ85oXRWw5', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(269, '98f803eb-3a4b-521d-aa03-c82e195d5599', '서울', '서울특별시', NULL, '노원구', '골드퍼피동물병원 공릉점', '01848', '서울특별시 노원구 동일로 1014, 1층, 2층 (공릉동)', '서울특별시 노원구 공릉동 596-5', '0507-1360-5956', '310000001020200001', '2020-02-04', NULL, 'https://naver.me/FsRYi3Ju', NULL, '영업시간: 월,화,수,목,금,토,일 11:00-19:15
휴게시간 12:00-14:00
비고: https://goldpuppy.imweb.me/
https://register.vetflux.com/?hospitalKey=xhSgRZEFaiCt3Wq5itoc
https://blog.naver.com/luvpet_jg
https://www.instagram.com/goldpuppy_ah
https://smartstore.naver.com/gold_puppy', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(270, '6f5f2d6f-1d7f-5d7e-a74b-2b6e70ab16f4', '서울', '서울특별시', NULL, '노원구', 'N동물의료센터 노원점', '01704', '서울특별시 노원구 노원로 408, (주)노원24시동물의료센터 1,2,4층 (상계동)', '서울특별시 노원구 상계동 318-2 (주)노원24시동물의료센터', '02-919-0075', '310000001020130003', '2013-07-16', NULL, 'https://naver.me/GhbuhVM8', NULL, '영업시간: 월,화,수,목,금,토,일 00:00-24:00
비고: https://www.namc.co.kr/
https://blog.naver.com/nowonnamc
https://www.instagram.com/namc_nowon/
https://www.instagram.com/namc_nowon/
https://youtube.com/@namc0075?si=CGjjn8Qe7073wHIZ', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(271, '7c0978dd-81ed-5dba-86f0-0bfb2800c356', '서울', '서울특별시', NULL, '노원구', '나우동물의료센터', '01630', '서울특별시 노원구 동일로 1636, 1층 (상계동)', '서울특별시 노원구 상계동 1025-31 1층', '02-952-9111', '310000001020210001', '2021-10-01', NULL, 'https://naver.me/FBeXlywg', NULL, '영업시간: 월,화,수,목,금,토 10:00-20:00(접수마감 19:30)
일 10:00-17:30(접수마감 17:00)
휴게시간 12:30-14:00
비고: https://blog.naver.com/amc_now
https://www.instagram.com/nowamc', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(272, 'd7bc543d-c323-5dee-886a-cdf51e4f17de', '서울', '서울특별시', NULL, '노원구', '노원 바른동물의료센터', '01631', '서울특별시 노원구 동일로 1598, 부흥빌딩 1, 2층 (상계동)', '서울특별시 노원구 상계동 964-5 부흥빌딩', '02-936-5500', '310000001020220001', '2022-03-14', NULL, 'https://naver.me/FG7c5UFe', NULL, '영업시간: 월,화,목,금,토 10:00-20:00(접수마감(12:30, 19:30)
일 10:00-17:00(접수마감 12:30.16:30)
휴게시간 13:00-14:00
매주 수요일 정기휴무
비고: https://blog.naver.com/nowon_barunamc
https://www.instagram.com/nowon_barunamc', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(273, 'dd0c6377-6c0a-51e8-bbc1-bf9e13759300', '서울', '서울특별시', NULL, '노원구', '베리굿동물병원', '01779', '서울특별시 노원구 동일로203가길 29, 263,264,265호 (중계동, 브라운스톤중계)', '서울특별시 노원구 중계동 506 브라운스톤중계', '02-6959-7988', '310000001020230001', '2023-05-12', NULL, 'https://naver.me/xDJ1Zhiu', NULL, '영업시간: 월,화,목,금,토 10:00-20:00
일 10:00-18:00
매주 수요일 정기휴무
비고: https://pf.kakao.com/_EjExgxj
https://blog.naver.com/niceveterinarian
https://www.instagram.com/verygood.ah', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(274, '8ed41ac6-0dc6-5868-871a-87ecfbba8980', '서울', '서울특별시', NULL, '노원구', '내곁에동물병원', '01640', '서울특별시 노원구 덕릉로 753, 노원 롯데캐슬 시그니처 상가 101동 1-1호 (상계동, 노원 롯데캐슬 시그니처)', '서울특별시 노원구 상계동 1410 노원 롯데캐슬 시그니처', '0507-1376-7599', '310000001020240001', '2024-05-03', NULL, 'https://naver.me/Gwp1dPIu', NULL, '영업시간: 월,화,수,목,금,토 10:00-20:00(접수마감 19:00)
휴게시간 13:00-14:00
매주 일요일 정기휴무
추가 전화번호: 02-952-7599
비고: https://blog.naver.com/withmeah
https://www.instagram.com/withmeah_n', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(275, '8c5ab156-e562-567d-a706-f2a1deb2b154', '서울', '서울특별시', NULL, '노원구', '서정동물병원', '01630', '서울특별시 노원구 동일로 1640, 오아시스빌딩 1,2층 (상계동)', '서울특별시 노원구 상계동 1025-20 오아시스빌딩', '0507-1341-7161', '310000001020250001', '2025-04-08', NULL, 'https://naver.me/Gdywd1NY', NULL, '영업시간: 월,화,수,목,금 10:00-20:00
토 10:00-19:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(276, 'c75b93fc-8056-50c8-9634-c0768a34d5a8', '서울', '서울특별시', NULL, '노원구', '노원온동물병원', '01684', '서울특별시 노원구 노원로 456, 백암빌딩 1층 (상계동)', '서울특별시 노원구 상계동 371-2 백암빌딩', '0507-1387-1653', '310000001020250003', '2025-10-23', NULL, 'https://naver.me/xVG09Vgb', NULL, '영업시간: 월,화,수,목,금,토,일 09:30-22:00(접수마감 21:30)
비고: https://nowonon.imweb.me/
https://blog.naver.com/nowonon
https://www.instagram.com/nowonon.ah', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(277, 'dd2bdbef-b563-51c7-93b8-5fc4df0ba453', '서울', '서울특별시', NULL, '노원구', '롯데동물병원', '01778', '서울특별시 노원구 동일로 1279 (중계동, 시영1단지B상가 )', '서울특별시 노원구 중계동 503 시영1단지B상가 118호', '02-973-5959', '310000001019940001', '1994-10-10', NULL, 'https://naver.me/xl0fyCSt', NULL, '영업시간: 월,화,수,목,금,토 10:00-21:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(278, '43c2db13-5ff6-582b-a074-27055cf4d5d7', '서울', '서울특별시', NULL, '노원구', '25시동물병원', '01738', '서울특별시 노원구 한글비석로8길 16, 102호 (중계동, 대림벽산상가)', '서울특별시 노원구 중계동 363 대림벽산상가 102호', '02-935-0075', '310000001019980001', '1998-07-11', NULL, 'https://naver.me/Gq8qc1mz', NULL, '영업시간: 월,화,수,목,금 09:00-19:30(접수마감 19:00)
토 10:00-17:00(접수마감 16:30)
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(279, '6a4ed827-c6e6-59f2-8a82-36bae3da3448', '서울', '서울특별시', NULL, '노원구', '은빛동물병원', '01608', '서울특별시 노원구 동일로 1649 (상계동, 윤일빌딩)', '서울특별시 노원구 상계동 1118-53', '02-932-6658', '310000001019990001', '1999-05-21', NULL, 'https://naver.me/FK5QzKFO', NULL, '영업시간: 월,화,수,목,금 10:00-19:30
토 10:00-17:30
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(280, '80b41ded-ecae-510e-86db-e5eed61a4acc', '서울', '서울특별시', NULL, '노원구', '은마로동물병원', '01699', '서울특별시 노원구 한글비석로 363, 종로약국 (중계동)', '서울특별시 노원구 중계동 450', '02-931-1575', '310000001019990002', '1999-08-20', NULL, 'https://naver.me/FN7CkB6O', NULL, '영업시간: 월,화,수,목,금 10:00-19:30
토 10:00-16:00
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://blog.naver.com/emr1999', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(281, 'b6928c2f-6254-5024-b792-1333e1739e3e', '서울', '서울특별시', NULL, '노원구', '그린동물병원', '01676', '서울특별시 노원구 노원로 540 (상계동, 상계주공아파트 9단지상가)', '서울특별시 노원구 상계동 670-2', '02-936-0907', '310000001019990003', '1999-10-07', NULL, 'https://naver.me/xFLAKtsc', NULL, '영업시간: 월,화,수,목,금 10:00-20:00
토 10:00-17:00
휴게시간 13:00-14:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(282, 'a571fcfb-e004-53d8-9df6-7e50ea5eb695', '서울', '서울특별시', NULL, '노원구', '고려동물병원', '01648', '서울특별시 노원구 덕릉로 738 (상계동, 정진145빌딩)', '서울특별시 노원구 상계동 79-145 44통4반', '02-3391-0075', '310000001020000001', '2000-04-07', NULL, 'https://naver.me/GeUuNoH7', NULL, '영업시간: 월,화,수,목,금 09:00-20:00
토 09:00-19:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(283, 'b65dad95-5839-5f58-9d9c-fc240519acb6', '서울', '서울특별시', NULL, '노원구', '미래동물병원', '01818', '서울특별시 노원구 공릉로 168 (공릉동)', '서울특별시 노원구 공릉동 411-26', '02-949-5975', '310000001020010001', '2001-05-23', NULL, 'https://naver.me/G2ENhqm3', NULL, '영업시간: 월,화,수,목 10:00-19:00
휴게시간 13:00-14:00
토 10:00-16:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(284, '44fd08a4-1422-5a6c-84bd-b1b7f507f151', '서울', '서울특별시', NULL, '노원구', '우리들동물종합병원', '01782', '서울특별시 노원구 동일로208길 34 (중계동, 무지개아파트상가 116호)', '서울특별시 노원구 중계동 512 무지개아파트상가 116호', '02-979-8275', '310000001020010002', '2001-06-13', NULL, 'https://naver.me/FeXAFhOI', NULL, '영업시간: 월,화,수,목,금 10:00-18:30
토,일 10:00-18:00
휴게시간 12:30-13:30', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(285, '55905eed-1de4-579e-8cb2-3fb1aff259cb', '서울', '서울특별시', NULL, '노원구', '당고개동물병원', '01646', '서울특별시 노원구 덕릉로 810-1 (상계동)', '서울특별시 노원구 상계동 76-4', '02-932-7582', '310000001020020003', '2002-08-06', NULL, 'https://naver.me/xZVbgEOq', NULL, NULL, NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(286, 'bd83b880-5940-5486-a96a-c5c58651c58d', '서울', '서울특별시', NULL, '노원구', '참사랑동물병원', '01720', '서울특별시 노원구 한글비석로 272, 101호 (중계동, 중원코아빌딩)', '서울특별시 노원구 중계동 366-10 중원코아빌딩 101호', '02-938-1122', '310000001020020004', '2002-08-19', NULL, 'https://naver.me/55rSBphb', NULL, '영업시간: 월,화,목,금 11:30-18:30
토 11:30-18:00
휴게시간 14:00-15:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(287, 'c1d12bae-6d18-5638-8f87-63d7414f5624', '서울', '서울특별시', NULL, '노원구', '참동물병원', '01674', '서울특별시 노원구 동일로 1530 (상계동, 다모아빌딩)', '서울특별시 노원구 상계동 649-7', '02-952-0089', '310000001020020008', '2002-12-30', NULL, 'https://naver.me/5IStO45l', NULL, '영업시간: 월,화,목,금 10:00-19:00
수 14:00-19:00
토 10:00-17:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(288, 'd1f2beef-0e7f-5dd2-a863-10e378084693', '서울', '서울특별시', NULL, '노원구', '한강동물병원', '01679', '서울특별시 노원구 노원로34길 76 (상계동)', '서울특별시 노원구 상계동 430-13', '02-935-7588', '310000001020030001', '2003-01-30', NULL, 'https://naver.me/F5D3Kv9W', NULL, NULL, NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(289, '053a18f3-b1e0-57c6-b87f-8ac74dfae6e6', '서울', '서울특별시', NULL, '노원구', '수피아동물병원', '01833', '서울특별시 노원구 동일로192길 87, 1층 (공릉동)', '서울특별시 노원구 공릉동 441-152 1층', '0507-1402-7513', '310000001020040002', '2004-04-01', NULL, 'https://naver.me/GkRTc1p7', NULL, '영업시간: 월,화,수,목,금 10:00-19:00(접수마감 13:30, 18:30)
휴게시간 14:00-15:00
토 10:00-14:00(접수마감 13:30)
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(290, '7bdc4279-8809-51ca-becd-edf7e94d3d5b', '서울', '서울특별시', NULL, '노원구', '시마동물병원', '01756', '서울특별시 노원구 동일로 1356, 상가동 2층 201호 (상계동, 상계주공4단지아파트)', '서울특별시 노원구 상계동 749-5 상계주공4단지아파트', '02-908-7585', '310000001020050001', '2005-02-17', NULL, 'https://naver.me/Fpx2SmKK', NULL, '영업시간: 월,화,수,목,금 10:00-19:30
토 10:00-18:00
휴게시간 12:00-13:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(291, '30c053cd-9603-57d9-914f-9f0b45dce7a4', '서울', '서울특별시', NULL, '노원구', '수동물병원', '01604', '서울특별시 노원구 동일로 1689 (상계동, 하이베라스)', '서울특별시 노원구 상계동 1262 동방미주(아)109-1001', '02-930-7975', '310000001020050003', '2005-07-29', NULL, 'https://naver.me/xq3KgIip', NULL, '영업시간: 월,화,수,목,금 10:00-20:00
토 10:00-19:00
매주 일요일 정기휴무
비고: https://www.instagram.com/soo__grooming/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(292, '3cdcae49-4ea3-52f8-bba9-ba8bac4a12f8', '서울', '서울특별시', NULL, '노원구', '엘케이동물병원', '01708', '서울특별시 노원구 덕릉로 589, 두림빌딩 102호 (중계동)', '서울특별시 노원구 중계동 413-9 두림빌딩 102호', '02-952-6426', '310000001020060001', '2006-01-27', NULL, 'https://naver.me/5iToH7nk', NULL, '영업시간: 월,화,수,목,금 11:00-18:00
토 11:00-15:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(293, '3cd468ae-45ec-5e89-9b36-1307401b16f6', '서울', '서울특별시', NULL, '노원구', '브라운동물병원', '01779', '서울특별시 노원구 동일로203가길 29 (중계동, 브라운스톤중계)', '서울특별시 노원구 중계동 506', '02-6224-3858', '310000001020060002', '2006-02-01', NULL, 'https://naver.me/xbAUYwjd', NULL, '영업시간: 월,화,수,목,금 09:30-20:00
토 09:30-19:30
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(294, 'c770dfc8-81d8-546a-b1bd-ae959c8d19a2', '서울', '서울특별시', NULL, '노원구', '수락동물병원', '01630', '서울특별시 노원구 동일로 1622 (상계동, 유성상가)', '서울특별시 노원구 상계동 1023-1', '0507-1431-8575', '310000001020060003', '2006-04-07', NULL, 'https://naver.me/xoH0Nal8', NULL, '영업시간: 월,화,목,금 10:00-19:00
수 10:00-14:00
토 10:00-18:00
매주 일요일 정기휴무
비고: https://blog.naver.com/surakah', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(295, 'e297a308-d72a-56fb-aefe-31bf0e51f6b3', '서울', '서울특별시', NULL, '노원구', '화랑동물병원', '01803', '서울특별시 노원구 화랑로 473 (공릉동)', '서울특별시 노원구 공릉동 653-10', '02-979-7411', '310000001020060004', '2006-06-28', NULL, 'https://naver.me/GXAZPYMA', NULL, '영업시간: 월,화,수,목,금,토,일 09:00-18:00', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(296, '5bc0ab65-a8ed-5c9d-9db4-fbee16bb3e54', '서울', '서울특별시', NULL, '노원구', '유림동물병원', '01882', '서울특별시 노원구 월계로45길 28 (월계동, 월계아파트형공장)', '서울특별시 노원구 월계동 562', '02-900-7710', '310000001020070002', '2007-04-26', NULL, 'https://naver.me/GCgDnIQ6', NULL, '영업시간: 월,화,수,목,금,토 10:00-18:30
휴게시간 12:30-13:30
매주 일요일 정기휴무
비고: https://www.instagram.com/yurim_wolgye', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(297, 'ba0a427d-3bd7-574c-9fe1-aa2296ccca39', '서울', '서울특별시', NULL, '노원구', '우솔종합동물병원', '01914', '서울특별시 노원구 화랑로 349, 석계문고 2층 (월계동)', '서울특별시 노원구 월계동 26-13 석계문고', '0507-1421-7595', '310000001020080001', '2008-04-11', NULL, 'https://naver.me/GPdWa2Vb', NULL, '영업시간: 월,화,수,목,금 09:30-19:00(접수마감 12:00, 18:30)
토 09:30-18:30(접수마감 12:00, 18:00)
휴게시간 12:30-13:30
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(298, 'c74928cc-b094-58bb-a7a1-a676e6164457', '서울', '서울특별시', NULL, '노원구', '한빛종합동물병원', '01756', '서울특별시 노원구 동일로 1370 (상계동)', '서울특별시 노원구 상계동 749-10', '02-951-7582', '310000001020080002', '2008-04-22', NULL, 'https://naver.me/xk1vRY1J', NULL, '영업시간: 월 09:30-15:00
화,수,목,금 09:30-19:00
토 09:30-17:00
휴게시간 13:00-14:00
매주 일요일, 매달 1,3번쨰 월요일 정기휴무
비고: http://hanvitah.co.kr/
https://blog.naver.com/hanvitac', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(299, 'e0c08693-5bd2-5337-bff8-8aa2e4870e8d', '서울', '서울특별시', NULL, '노원구', '웰리스 동물병원', '01779', '서울특별시 노원구 섬밭로 258, 건영옴니백화점 520호 (중계동)', '서울특별시 노원구 중계동 506-1 건영옴니백화점', '02-978-4775', '310000001020080003', '2008-10-10', NULL, 'https://naver.me/xMjTCVSr', NULL, '영업시간: 월,화,수,목,금,토,일 09:30-19:30
추가 전화번호: 010-9897-4775
비고: https://pf.kakao.com/_sxkHxlb
https://blog.naver.com/lkhaha3
https://www.instagram.com/wellis_kinder', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(300, 'f4e90378-c85b-5ae1-af0f-a4b9618131ca', '서울', '서울특별시', NULL, '노원구', '이앤박동물병원', '01655', '서울특별시 노원구 한글비석로52길 18 (상계동)', '서울특별시 노원구 상계동 456-128', '0507-1401-6898', '310000001020100001', '2010-04-20', NULL, 'https://naver.me/F88grkjd', NULL, '영업시간: 월,화,수,목,금 10:00-18:30
토,일 10:00-17:00
휴게시간 13:00-14:00', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now);

INSERT INTO `_hospital_seoul_seed_1113` (`id`, `uuid`, `region`, `si`, `gun`, `gu`, `name`, `zip_code`, `road_address`, `lot_address`, `tel`, `mgmt_no`, `licensed_at`, `business_no`, `homepage_url`, `logo_url`, `remark`, `latitude`, `longitude`, `geohash`, `created_at`, `updated_at`) VALUES
(301, 'fe31cf61-c301-52eb-a840-f5b971eff941', '서울', '서울특별시', NULL, '노원구', '스마일플러스동물병원', '01857', '서울특별시 노원구 동일로 1051 (공릉동, CNT빌딩 1층)', '서울특별시 노원구 공릉동 494-17 CNT빌딩 1층', '02-976-7582', '310000001020110001', '2011-10-31', NULL, 'https://naver.me/G7V1ZIrf', NULL, '영업시간: 월,화,수,목,금,토 10:00-19:00
일 12:00-20:00', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(302, '3c3d08c4-e8a4-574d-aff1-ae81f8c421ad', '서울', '서울특별시', NULL, '노원구', '중계이오동물병원', '01743', '서울특별시 노원구 한글비석로 245 (중계동, 두타빌 A동 111,112호)', '서울특별시 노원구 중계동 360-9 두타빌 A동 111,112호', '02-939-7579', '310000001020120002', '2012-06-01', NULL, 'https://naver.me/Faf9oSB6', NULL, '영업시간: 월,화,수,목,금 10:00-19:00
토 10:00-18:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(303, 'c4ab4f63-923b-5765-877f-f2a5eae9a138', '서울', '서울특별시', NULL, '노원구', '펫가든', '01746', '서울특별시 노원구 노원로 330 (중계동)', '서울특별시 노원구 중계동 361', '02-951-7707', '310000001020120003', '2012-08-27', NULL, 'https://naver.me/5HyLtrl4', NULL, '영업시간: 월,화,수,목,금 10:00-20:00
토 10:00-19:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(304, '4da87559-efbc-5749-bf8f-cd572b3e4014', '서울', '서울특별시', NULL, '노원구', '엔젤동물병원', '01839', '서울특별시 노원구 동일로 1104 (공릉동)', '서울특별시 노원구 공릉동 362-3', '02-977-0275', '310000001020130001', '2013-01-15', NULL, 'https://naver.me/5Jp9FPRZ', NULL, '영업시간: 월,화,수,목,금,일 09:00-19:00
휴게시간 12:00-13:00
매주 토요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(305, 'ce3e9b98-203d-5a97-b08c-5d8af4466f17', '서울', '서울특별시', NULL, '노원구', '메인동물병원', '01858', '서울특별시 노원구 동일로 1025, 1층 (공릉동)', '서울특별시 노원구 공릉동 576-22', '02-979-8575', '310000001020150001', '2015-05-22', NULL, 'https://naver.me/GUwPxGHM', NULL, '영업시간: 월,화,수,목,금,토 10:00-20:00(접수마감 19:30)
일 10:00-19:00(접수마감 18:30)
휴게시간 13:00-14:00
비고: https://blog.naver.com/mainanimal', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(306, '0c173d5b-676f-5fc7-be17-24db9c22b010', '서울', '서울특별시', NULL, '노원구', '스마트동물병원', '01685', '서울특별시 노원구 노원로 470, 1층 (상계동, 금녕빌딩)', '서울특별시 노원구 상계동 397-5', '02-952-7582', '310000001020160002', '2016-04-18', NULL, 'https://naver.me/xDJuDj9a', NULL, '영업시간: 월,화,수,목,금,토,일 10:00-19:00(접수마감 18:00)
비고: https://blog.naver.com/nwsmart', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(307, 'd842f253-6a6e-56f3-acee-9c6ad6906d50', '서울', '서울특별시', NULL, '은평구', '다루동물병원', '03365', '서울특별시 은평구 불광로 60, 1층 (불광동)', '서울특별시 은평구 불광동 554-1 1층', '0507-1328-8353', '311000001020140002', '2014-09-01', NULL, 'https://naver.me/Gq8Sgs0S', NULL, '영업시간: 월,화,수,목,금 10:00-19:00
토 10:00-18:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(308, 'cc5aa7f6-5d36-5d50-97e2-d176777863ae', '서울', '서울특별시', NULL, '은평구', '서울햇빛동물병원', '03306', '서울특별시 은평구 진관2로 67, 202동 B층 01호 (진관동, 은평뉴타운우물골아파트)', '서울특별시 은평구 진관동 82 은평뉴타운우물골아파트 두산위브 202동 B01호', '02-387-8275', '311000001020160001', '2016-01-25', NULL, 'https://naver.me/xMjVvI8f', NULL, '영업시간: 월,수,목,금 10:00-19:30
화 10:00-21:30
토 10:00-17:30
휴게시간 13:00-14:00, 18:00-19:00
매주 일요일 정기휴무
비고: https://blog.naver.com/hvanimal', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(309, '305dca8d-e75b-54db-beac-90ff0e25bde2', '서울', '서울특별시', NULL, '은평구', '둘레길동물병원', '03343', '서울특별시 은평구 연서로 317 (불광동, 동윤빌딩)', '서울특별시 은평구 불광동 104-94', '02-354-7544', '311000001020160002', '2016-03-18', NULL, 'https://naver.me/5N1G6kdo', NULL, '영업시간: 월,화,수,목,금 10:00-18:30(접수마감 18:00)
토 10:00-16:30(접수마감 16:00)
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://blog.naver.com/norpia', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(310, '81935e2c-9229-5518-9ca2-85e52537cd0e', '서울', '서울특별시', NULL, '은평구', '개와냥이동물병원', '03397', '서울특별시 은평구 통일로 727-5, 2층 (대조동)', '서울특별시 은평구 대조동 14-27 2층', '0507-1429-7273', '311000001020160004', '2016-10-25', NULL, 'https://naver.me/FUhtfiaN', NULL, '영업시간: 금 10:00-17:00
매주 월,화,수,목,토,일 정기휴무
비고: https://blog.naver.com/kwangnyeon99', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(311, '35e497ec-03a8-57d8-a6f7-66efe6e3c354', '서울', '서울특별시', NULL, '은평구', '참좋은동물병원', '03470', '서울특별시 은평구 백련산로 29 (응암동)', '서울특별시 은평구 응암동 244-212', '02-3152-0075', '311000001020160005', '2016-12-27', NULL, 'https://naver.me/GyYnBzx8', NULL, '영업시간: 월,화,수,목,금 10:00-19:00
토 10:00-16:00
매주 일요일 정기휴무
비고: https://blog.naver.com/naraevc', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(312, '22ac23a6-5aae-546a-bfa7-f5299cb8c86d', '서울', '서울특별시', NULL, '은평구', '담은동물병원', '03357', '서울특별시 은평구 통일로 796, 상가동 128호, 228호 (불광동, 북한산 힐스테이트7차)', '서울특별시 은평구 불광동 643 북한산 힐스테이트7차 상가동 128호, 228호', '0507-1413-9475', '311000001020170001', '2017-03-08', NULL, 'https://naver.me/FTXZiJ5u', NULL, '영업시간: 월,화,목,금 10:00-19:00
휴게시간 13:00-14:00
토 10:00-14:00
매주 수,일요일 정기휴무
비고: https://blog.naver.com/dameunamc', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(313, 'd7043c5d-2f40-5b47-bd55-127e35a1b579', '서울', '서울특별시', NULL, '은평구', '우리덕구동물병원', '03306', '서울특별시 은평구 진관2로 77, 205동 지하1층 B104호 (진관동, 은평뉴타운우물골)', '서울특별시 은평구 진관동 83 은평뉴타운우물골 205동 B104호', '02-6953-8275', '311000001020170002', '2017-08-30', NULL, 'https://naver.me/FO9lxwGV', NULL, '영업시간: 화,수,목,금 10:00-19:00
휴게시간 13:00-14:00
토 09:00-12:00
매주 월,일요일 정기휴무
비고: https://blog.naver.com/woorideokgu
https://www.instagram.com/woorideokgu', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(314, '78d8f1ba-59c2-5b3c-81cd-33f2960b22e6', '서울', '서울특별시', NULL, '은평구', '가든펫동물병원', '03496', '서울특별시 은평구 증산로9길 26-23, 지하1층 (증산동)', '서울특별시 은평구 증산동 202-27 지하1층', '0507-1338-5555', '311000001020170003', '2017-09-07', NULL, 'https://naver.me/FtTPSlc4', NULL, '영업시간: 월,화,수,목,금 10:00-16:00
매주 토,일 정기휴무
비고: https://healthypet.kr/
https://blog.naver.com/healthy0427', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(315, 'c1a2854a-c2fd-516b-9872-2bde3dc25226', '서울', '서울특별시', NULL, '은평구', '연서동물종합병원', '03388', '서울특별시 은평구 연서로 162, 1층 (대조동)', '서울특별시 은평구 대조동 223-13 1층', '02-358-7582', '311000001020180002', '2018-10-29', NULL, 'https://naver.me/F0zCM0pL', NULL, '영업시간: 월,화,수,목,금,토,일 09:00-21:00', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(316, '01cd9026-c34b-5b6f-b495-4d55454da0fe', '서울', '서울특별시', NULL, '은평구', '피움동물병원', '03301', '서울특별시 은평구 진관3로 37, 은평구 뉴타운2지구 에코테라스 102호 (진관동)', '서울특별시 은평구 진관동 67-1 은평구 뉴타운2지구 에코테라스 102호', '0507-1460-3101', '311000001020200001', '2020-05-04', NULL, 'https://naver.me/GeUu2nxc', NULL, '영업시간: 월,화,수,목,금 10:00-20:00
토,일 10:00-17:30
비고: https://www.instagram.com/pium_ah', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(317, 'dcc0d36a-1408-5391-b7d8-047c71680d6c', '서울', '서울특별시', NULL, '은평구', '어울동물의료센터', '03382', '서울특별시 은평구 통일로 665 (녹번동)', '서울특별시 은평구 녹번동 28-1', '02-384-1110', '311000001020200002', '2020-08-26', NULL, 'https://naver.me/5vcjgvQt', NULL, '영업시간: 월,화,수,목,금,토 10:00-19:30(접수마감 13:30, 19:00)
휴게시간 14:00-15:00
매주 일요일 정기휴무
비고: https://blog.naver.com/urwoolamc
https://www.instagram.com/urwoolamc', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(318, 'f8c9edda-ad63-5f4f-848a-20e419a111e1', '서울', '서울특별시', NULL, '은평구', '동물병원 움', '03358', '서울특별시 은평구 불광로 59(불광동)', '서울특별시 은평구 불광동 276-32', '02-6956-7599', '311000001020200003', '2020-11-09', NULL, 'https://naver.me/F88IUXrW', NULL, '영업시간: 월,화,수,목,금,토,일 10:00-19:00(접수마감 18:00)
휴게시간 13:00-14:00
비고: https://blog.naver.com/um7599', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(319, '15d31be4-5571-5dc2-bb39-9654d0a4789f', '서울', '서울특별시', NULL, '은평구', '24시 예담동물의료센터', '03399', '서울특별시 은평구 연서로 122, 대광빌딩 1,2층 (역촌동)', '서울특별시 은평구 역촌동 7-15 대광빌딩', '0507-1354-7519', '311000001020210001', '2021-04-29', NULL, 'https://naver.me/5EU73EFQ', NULL, '영업시간: 월,화,수,목,금,토,일 00:00-24:00
비고: https://24yedamamc.com/
https://blog.naver.com/24yedamamc
https://youtube.com/@24yedam?si=ug5ZtHtCMyggUSpi', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(320, 'eb059596-a793-5bde-9f4e-89f6ea143fc2', '서울', '서울특별시', NULL, '은평구', '다솜동물병원', '03478', '서울특별시 은평구 응암로 152, 101호 (응암동)', '서울특별시 은평구 응암동 603-52', '02-3477-7667', '311000001020210002', '2021-08-12', NULL, 'https://naver.me/F5D39s3t', NULL, '영업시간: 월,화,수,목,금 09:30-19:00
토 10:00-17:00
매주 일요일 정기휴무
비고: https://open.kakao.com/o/gdOngFwd', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(321, 'da94fe84-f487-5d54-b2d2-549d4eeb1471', '서울', '서울특별시', NULL, '은평구', '서울은내과동물병원', '03465', '서울특별시 은평구 응암로 278, 3층 (응암동)', '서울특별시 은평구 응암동 107-19', '02-354-9990', '311000001020220001', '2022-08-18', NULL, 'https://naver.me/xq3toRnM', NULL, '영업시간: 월,목,금,토,일 10:00-19:00
매주 화,수요일 정기휴무
비고: https://euninternist.com/
https://pf.kakao.com/_xlKhExj
https://blog.naver.com/euninternist
https://www.instagram.com/euninternist1/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(322, '057736db-8073-5d89-b58c-588e8144b039', '서울', '서울특별시', NULL, '은평구', '수색동물병원', '03488', '서울특별시 은평구 수색로 322, DMC SK뷰 아이파크 포레 2동 1층 105호 (수색동)', '서울특별시 은평구 수색동 341-6', '02-304-7772', '311000001020230002', '2023-08-30', NULL, 'https://naver.me/5S9k78iI', NULL, '영업시간: 월,화,수,목,금,토 09:30-19:30
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://pf.kakao.com/_BZJIG
https://blog.naver.com/susaekah
https://www.instagram.com/susaekah/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(323, '604ee8ea-4b9d-594b-b260-5f8940f44999', '서울', '서울특별시', NULL, '은평구', '진솔동물병원', '03402', '서울특별시 은평구 연서로 72, 삼성프라임 101,102호 (역촌동)', '서울특별시 은평구 역촌동 22-48', '02-356-7547', '311000001020230004', '2023-10-06', NULL, 'https://naver.me/GoD4XHvG', NULL, '영업시간: 월,화,수,금 10:00-19:00
목 10:00-18:00
토 09:00-18:00
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://blog.naver.com/jinsolah
https://www.instagram.com/jinsolah', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(324, 'b68595a6-47dc-5c55-bb66-cc8199fa9222', '서울', '서울특별시', NULL, '은평구', '도그원 동물의료센터', '03330', '서울특별시 은평구 연서로29길 24, 2층 (갈현동)', '서울특별시 은평구 갈현동 431-5', '0507-1407-1591', '311000001020240001', '2024-09-05', NULL, 'https://naver.me/x9BSIOXh', NULL, '영업시간: 월,화,수,목,금,토 10:00-20:00(접수마감 19:30)
휴게시간 14:00-15:00
매주 일요일 정기휴무
비고: https://blog.naver.com/cafedog1
https://www.instagram.com/dog1amc?igsh=MThvZXAyeGI3Y2E2ag%3D%3D', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(325, '49e2140c-7818-5c07-91ed-0ac12faabd0b', '서울', '서울특별시', NULL, '은평구', '정든동물병원', '03505', '서울특별시 은평구 수색로 200, 1층 120, 130호 (증산동, DMC센트럴자이)', '서울특별시 은평구 증산동 258 DMC센트럴자이', '02-306-9990', '311000001020250001', '2025-11-12', NULL, 'https://naver.me/FeXij199', NULL, '영업시간: 월,수,목,금,토 10:00-21:00
일 10:00-18:00
휴게시간 13:00-14:00
매주 화요일 정기휴무
비고: https://pf.kakao.com/_CSdExj
https://blog.naver.com/jd_ah
https://www.instagram.com/jungdn.animalhospital', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(326, 'da0c9aa2-4a8a-5d6c-baac-eb22d0a01895', '서울', '서울특별시', NULL, '은평구', '동물병원산책 내과외과재활센터', '03460', '서울특별시 은평구 서오릉로 9, 서운빌딩 102, 103호 (응암동)', '서울특별시 은평구 응암동 84-1 서운빌딩 102, 103호', '0507-1304-4531', '311000001020260001', '2026-01-06', NULL, 'https://naver.me/GScqgLb7', NULL, '영업시간: 월,화,수,목,금,토,일 10:00-21:00(접수마감 20:30)
휴게시간 13:00-14:00
비고: https://pf.kakao.com/_xbwaAX
https://blog.naver.com/walkingamc', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(327, '52ba5c10-a31d-5d97-8598-c88096c8c8bf', '서울', '서울특별시', NULL, '은평구', '메디펫동물병원', '03329', '서울특별시 은평구 통일로 885 (갈현동)', '서울특별시 은평구 갈현동 394-27', '02-384-0075', '311000001020040004', '2004-06-08', NULL, 'https://naver.me/xs3KRaO5', NULL, '영업시간: 월,화,목,금 10:00-18:30(접수마감 18:00)
휴게시간 13:00-14:00
수 13:00-18:30(접수마감 18:00)
토 10:00-15:00(접수마감 14:30)
매주 일요일 정기휴무
비고: https://blog.naver.com/medipetclinic', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(328, '907580de-c225-5c81-b8c8-42611b41599c', '서울', '서울특별시', NULL, '은평구', '한수동물병원', '03500', '서울특별시 은평구 증산로 267, 103호 (증산동)', '서울특별시 은평구 증산동 174-6 103호', '02-306-8575', '311000001020050004', '2005-08-16', NULL, 'https://naver.me/G1wigGPW', NULL, '영업시간: 월,화,수,목,금 10:00-18:00
토 10:00-17:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(329, '608657a5-fafb-5227-8aad-692040f71a69', '서울', '서울특별시', NULL, '은평구', '로얄동물병원', '03412', '서울특별시 은평구 연서로 137 (구산동)', '서울특별시 은평구 구산동 1-1', '0507-1379-0975', '311000001020060001', '2006-01-26', NULL, 'https://naver.me/xprK1Uv7', NULL, '영업시간: 월,화,수,목,금 09:00-22:00
토 09:00-21:00
일 09:00-19:00
비고: https://blog.naver.com/royalpet1004', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(330, '79cda5aa-2314-5d29-81df-c6af32d20827', '서울', '서울특별시', NULL, '은평구', '새은평동물의료센터', '03395', '서울특별시 은평구 서오릉로 80(대조동, 북한산 포레스트)', '서울특별시 은평구 대조동 179-16 북한산 포레스트', '0507-1370-7566', '311000001020070004', '2007-06-15', NULL, 'https://naver.me/GFBaXTdQ', NULL, '영업시간: 월,화,수,목,금,토 09:30-20:00
매주 일요일 정기휴무
비고: https://blog.naver.com/wxyz543', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(331, '95eeba79-3258-5145-ae5b-884be772c7e9', '서울', '서울특별시', NULL, '은평구', '야옹동물병원', '03452', '서울특별시 은평구 증산로 413, 동현빌딩 1층 (신사동)', '서울특별시 은평구 신사동 35-20 동현빌딩', '02-354-0087', '311000001020090002', '2009-03-27', NULL, 'https://naver.me/GrmBrqRg', NULL, '영업시간: 월,화,수,목,금 09:00-17:00
휴게시간 10:00-14:00
토 08:00-11:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(332, 'a20e2fb3-6e18-51c6-8a26-a95b8fb27de6', '서울', '서울특별시', NULL, '은평구', '김정복동물병원', '03329', '서울특별시 은평구 통일로 879 (갈현동)', '서울특별시 은평구 갈현동 394-19', '02-357-8538', '311000001019880001', '1988-11-11', NULL, 'https://naver.me/Faf0Dv1j', NULL, '영업시간: 월,화,수,목,금 10:00-18:00
토 10:00-15:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(333, '0577381a-f2fb-5aad-87e1-bbf3f86e44f7', '서울', '서울특별시', NULL, '은평구', '불광동물병원', '03391', '서울특별시 은평구 통일로 767, 401동 B층 117호 (대조동, 베르디움STAY1)', '서울특별시 은평구 대조동 241 베르디움STAY1 401동 B117호', '02-356-1656', '311000001019900001', '1990-03-06', NULL, 'https://naver.me/FtTiphau', NULL, '영업시간: 월,화,수,목,금 09:30-18:30
휴게시간 13:00-14:00
토 09:30-14:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(334, '266f1dd2-f510-5b64-a047-2dc7cb3a9d95', '서울', '서울특별시', NULL, '은평구', '한얼동물병원', '03467', '서울특별시 은평구 응암로 226 (응암동)', '서울특별시 은평구 응암동 576-25', '02-304-5553', '311000001019950001', '1995-06-23', NULL, 'https://naver.me/5PVMmPO6', NULL, '영업시간: 월,화,수,목,금 10:00-19:00
토 10:00-18:00
휴게시간 13:00-14:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(335, 'd8847e68-cb51-5c3a-a60b-a8f42fdd4b6d', '서울', '서울특별시', NULL, '은평구', '늘푸른동물병원', '03423', '서울특별시 은평구 은평로 29 (신사동)', '서울특별시 은평구 신사동 20-24', '02-388-3008', '311000001019960001', '1996-04-18', NULL, 'https://naver.me/GxkeG8ct', NULL, '영업시간: 월,화,수,목,금 09:00-18:00(접수마감 17:00)
토 09:00-13:00시(접수마감 12시)
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(336, '0d04f6aa-c3c4-584a-a7cb-f814559ba265', '서울', '서울특별시', NULL, '은평구', '녹번동물병원', '03375', '서울특별시 은평구 통일로 697 (녹번동)', '서울특별시 은평구 녹번동 117-112', '02-354-4110', '311000001019960002', '1996-05-06', NULL, 'https://naver.me/xzxNW6df', NULL, NULL, NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(337, 'b4b1ab39-c0e4-5529-8f45-5758b4b91106', '서울', '서울특별시', NULL, '은평구', '오거리동물병원', '03484', '서울특별시 은평구 가좌로 239, 2층 (응암동, 스타이루)', '서울특별시 은평구 응암동 589-12 2층', '0507-1444-0274', '311000001019990002', '1999-05-08', NULL, 'https://naver.me/GMmUV9eM', NULL, '영업시간: 월,화,수,목,금 10:00-19:00
토 10:00-17:00
휴게시간 12:00-14:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(338, '72048223-e5d3-595b-a30b-cdd8b78fe5fe', '서울', '서울특별시', NULL, '은평구', '러브마이펫동물병원', '03472', '서울특별시 은평구 은평로 208 (응암동)', '서울특별시 은평구 응암동 74-14', '02-382-7582', '311000001020000001', '2000-03-21', NULL, 'https://naver.me/GNWL0Yru', NULL, '영업시간: 월,화,수,목,금 10:00-20:00
토 10:00-17:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(339, 'b6b10f64-6c53-5548-87e4-d14b79a7ed77', '서울', '서울특별시', NULL, '은평구', '미래동물병원', '03335', '서울특별시 은평구 서오릉로 192 (갈현동)', '서울특별시 은평구 갈현동 498-3', '02-386-6092', '311000001020000002', '2000-03-28', NULL, 'https://naver.me/5UEPKRQq', NULL, '영업시간: 월,화,수,목,금 09:30-19:00
휴게시간 13:00-14:00
토 10:00-15:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(340, '05b271b0-82b6-500b-99cb-f1f154a6dc9e', '서울', '서울특별시', NULL, '은평구', '더독동물병원', '03394', '서울특별시 은평구 서오릉로 140 (대조동)', '서울특별시 은평구 대조동 224-24', '02-383-7337', '311000001020010001', '2001-07-02', NULL, 'https://naver.me/xDJy7A40', NULL, '영업시간: 월,화,수,목,금,토 10:00-19:00
매주 일요일 정기휴무
비고: https://blog.naver.com/yeil9103836', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(341, 'f714e5a2-424d-54b4-b568-82f8953adfa8', '서울', '서울특별시', NULL, '은평구', '금쪽같은내새끼동물병원', '03334', '서울특별시 은평구 연서로 185 (갈현동)', '서울특별시 은평구 갈현동 462-25', '02-384-7743', '311000001020020003', '2002-12-03', NULL, 'https://naver.me/xNLcwO7T', NULL, '영업시간: 월,화,수,목,금,토,일 10:00-20:00(접수마감 19:30)', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(342, '86bbc6b3-3f7a-5309-9609-aa9facd80da1', '서울', '서울특별시', NULL, '은평구', '한마음동물병원', '03435', '서울특별시 은평구 갈현로 35 (신사동)', '서울특별시 은평구 신사동 9-34', '02-355-7931', '311000001020020004', '2002-12-24', NULL, 'https://naver.me/xDCTvT4E', NULL, NULL, NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(343, '74847372-0518-5d34-839e-d375d4c11ed2', '서울', '서울특별시', NULL, '은평구', '늘숨동물병원&심장영상센터', '03504', '서울특별시 은평구 수색로 217, 107호, 108호 (수색동, 디엠씨 자이1단지(DMC 자이1))', '서울특별시 은평구 수색동 75 디엠씨 자이1단지(DMC 자이1) 107호, 108호', '02-2135-4275', '311000001020260002', '2026-06-19', NULL, 'https://naver.me/GGG83cLr', NULL, '영업시간: 월,화,수,목,금 10:00-19:30
휴게시간 13:00-14:00
토 10:00-18:00
매주 일요일 정기휴무
비고: https://neulsoom.com/
https://pf.kakao.com/_zTCKX
https://blog.naver.com/neulsoom_
instagram.com/ns_amc?igsh=MTg3ZXZjd29zazV0ZA==', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(344, '4eb5d468-a9de-5d9f-9af4-22e1cfc74c66', '서울', '서울특별시', NULL, '은평구', '24시 코어동물의료센터', '03311', '서울특별시 은평구 진관2로 12, 메이플카운티2차 201호, 202호, 203호 (진관동)', '서울특별시 은평구 진관동 100-6 메이플카운티2차 201호, 202호, 203호', '02-6953-7534', '311000001020260003', '2026-09-01', NULL, 'https://naver.me/5xgX8dSW', NULL, '영업시간: 월,화,수,목,금,토,일 00:00-24:00
휴게시간 13:00-14:00
비고: https://pf.kakao.com/_NibBX
https://blog.naver.com/24coreamc
https://www.instagram.com/24coreamc', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(345, '47b7c710-4300-55cd-a1ca-0db19d5e6c56', '서울', '서울특별시', NULL, '은평구', '한빛동물병원', '03304', '서울특별시 은평구 진관4로 87, 629동 116호 (진관동, 은평뉴타운상림마을)', '서울특별시 은평구 진관동 5 은평뉴타운상림마을 629동 116호', '02-382-7511', '311000001020100001', '2010-03-02', NULL, 'https://naver.me/xTTNvhTA', NULL, '영업시간: 월,화,수,목,금 10:00-19:00
토 10:00-17:00
휴게시간 12:00-13:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(346, '75cfe82f-488b-5493-8773-2c34bbfecf6c', '서울', '서울특별시', NULL, '은평구', 'Dr.윤 동물의료센터', '03391', '서울특별시 은평구 통일로 767, 401동 1층 108호 (대조동, 베르디움STAY1)', '서울특별시 은평구 대조동 241 베르디움STAY1', '02-359-2020', '311000001020120001', '2012-02-13', NULL, 'https://naver.me/GmbjjGKw', NULL, '영업시간: 월,화,수,목 09:00-22:00(접수마감 21:30)
금,토,일 09:00-21:00(접수마감 20:30)
비고: https://blog.naver.com/rhgidtkdwn', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(347, '46524f25-0f85-5ce1-84bc-2258bc8174d3', '서울', '서울특별시', NULL, '은평구', '뉴타운동물병원', '03302', '서울특별시 은평구 진관3로 70 (진관동, 상림마을 821동 101호)', '서울특별시 은평구 진관동 20 상림마을 821동 101호', '02-385-8275', '311000001020120002', '2012-06-21', NULL, 'https://naver.me/FJbeA7c3', NULL, '영업시간: 월,화,수,목,금 09:30-20:00
매주 토,일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(348, '1dbf3d36-21f7-5829-b8c1-e1e9869889ee', '서울', '서울특별시', NULL, '은평구', '24시 스마트 동물메디컬센터', '03461', '서울특별시 은평구 은평로 93 (응암동)', '서울특별시 은평구 응암동 91-5', '02-387-7582', '311000001020130001', '2013-02-25', NULL, 'https://naver.me/FN74GlyF', NULL, '영업시간: 월,화,수,목,금,토,일 00:00-24:00
비고: https://blog.naver.com/eosksh', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(349, '6ac9e7ac-d26a-5ad0-98f2-6135cbc08fd2', '서울', '서울특별시', NULL, '은평구', '스머프동물병원', '03463', '서울특별시 은평구 백련산로 145 (응암동)', '서울특별시 은평구 응암동 194-23', '02-969-7582', '311000001020140001', '2014-05-21', NULL, 'https://naver.me/GdycwD9N', NULL, '영업시간: 화,수,목,금 10:00-19:00(접수마감 18:30)
토 10:00-17:00(접수마감 16:30)
일 10:00-16:00(접수마감 15:30)
휴게시간 12:00-13:00
매주 월요일, 매월 1번째 월,화요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(350, '2a3c823c-f988-5d4f-b5bc-73954b1a82fd', '서울', '서울특별시', NULL, '서대문구', '더벳 연희 동물병원', '03703', '서울특별시 서대문구 증가로 15, 연희빌딩 1층 (연희동)', '서울특별시 서대문구 연희동 122-2 연희빌딩', '02-6956-2725', '312000001020260001', '2026-06-01', NULL, 'https://naver.me/xgN2x9jB', NULL, '영업시간: 월,화,수,목,금,토 10:00-20:00(접수마감 19:00)
매주 일요일 정기휴무
비고: https://www.thevetyeonhui.com/
https://www.instagram.com/thevetyeonhui', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(351, 'c233e42f-695f-5397-a3c3-e30b8640eee4', '서울', '서울특별시', NULL, '서대문구', '가좌동물병원', '03679', '서울특별시 서대문구 응암로 77 (북가좌동)', '서울특별시 서대문구 북가좌동 308-1', '0507-1311-4633', '312000001019940001', '1994-03-24', NULL, 'https://naver.me/x4F3BkdE', NULL, '영업시간: 월,화,수,목,금 09:30-20:00
토 09:30-19:00
매주 일요일 정기휴무
비고: https://blog.naver.com/lym4833', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(352, '6f98101f-1939-566e-8e05-7ed009c44605', '서울', '서울특별시', NULL, '서대문구', '백년동물병원', '03659', '서울특별시 서대문구 가좌로 104 (홍은동)', '서울특별시 서대문구 홍은동 398-9', '02-373-2923', '312000001019960002', '1996-07-10', NULL, 'https://naver.me/FTXYjUco', NULL, '영업시간: 월,수,금 10:00-19:00(접수마감 18:30)
화,목 10:00-18:00(접수마감 17:30)
휴게시간 12:00-13:00
토 10:00-14:00(접수마감 13:30)
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(353, '524a9884-0c64-56fe-a8ef-dc57eadec478', '서울', '서울특별시', NULL, '서대문구', '한솔동물병원', '03730', '서울특별시 서대문구 통일로 397, B428호 (홍제동, 인왕산 한신휴플러스)', '서울특별시 서대문구 홍제동 469 인왕산 한신휴플러스 B428호', '0507-1400-8375', '312000001019970001', '1997-01-10', NULL, 'https://naver.me/xDJX18xE', NULL, '영업시간: 월,화,수,목,금 09:30-18:50
휴게시간 13:00-13:50
토 09:30-15:30
휴게시간 13:00-13:40
매주 일요일 정기휴무
비고: https://blog.naver.com/hansol_animal_hospit
https://www.instagram.com/hansol_rabbits', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(354, '919fe0b5-1122-5537-a7f9-176439b9de3d', '서울', '서울특별시', NULL, '서대문구', '북아현동물병원', '03758', '서울특별시 서대문구 신촌로 289-1 (북아현동)', '서울특별시 서대문구 북아현동 126-12', '0507-1420-0075', '312000001019970002', '1997-02-12', NULL, 'https://naver.me/GWeBlpJt', NULL, '영업시간: 월,화,수,목,금,토 10:00-20:00
일 10:00-18:00
휴게시간 13:00-14:00
비고: https://blog.naver.com/baha0075', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(355, 'fcb2aa9d-37a0-59e5-b42e-323806c5e286', '서울', '서울특별시', NULL, '서대문구', '홍제동물병원', '03636', '서울특별시 서대문구 통일로 463 (홍제동)', '서울특별시 서대문구 홍제동 330-54', '02-396-5525', '312000001019980001', '2002-12-24', NULL, 'https://naver.me/xwm3tfIB', NULL, '영업시간: 월,화,수,목,금,토,일 10:00-19:00 (접수마감 18:30)', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(356, 'd175ab62-4261-54ac-ab06-fc86c0c818e3', '서울', '서울특별시', NULL, '서대문구', '신영동물병원', '03647', '서울특별시 서대문구 통일로 489 (홍은동)', '서울특별시 서대문구 홍은동 217-30 나호', '02-3217-1081', '312000001020010002', '2001-06-28', NULL, 'https://naver.me/xFLipw5b', NULL, '영업시간: 월,화,수,목,금,토 09:30-20:30
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(357, 'c0f4a225-7ec2-5a80-8545-b1cbc8dc3b5c', '서울', '서울특별시', NULL, '서대문구', '라파엘동물병원', '03723', '서울특별시 서대문구 연희로 132 (연희동)', '서울특별시 서대문구 연희동 88-20', '02-333-8632', '312000001020020001', '2002-04-19', NULL, 'https://naver.me/xGIBhTFt', NULL, '영업시간: 월,화,수,목,금,토 10:00-19:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(358, 'b5ebb693-c02f-5773-851b-e4cc2b5bc5f0', '서울', '서울특별시', NULL, '서대문구', '프란다스동물병원', '03690', '서울특별시 서대문구 거북골로 120, 상가 205동 (남가좌동, DMC센트레빌)', '서울특별시 서대문구 남가좌동 381 DMC센트레빌 상가 205동', '02-309-8275', '312000001020020002', '2002-07-08', NULL, 'https://naver.me/GCvrBR5f', NULL, '영업시간: 월,화,수,목,금 09:30-19:30
토 09:30-18:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(359, '924e3895-c3f5-5e6f-bd33-c1920baad101', '서울', '서울특별시', NULL, '서대문구', '연희동물병원', '03699', '서울특별시 서대문구 연희로25길 101 (연희동)', '서울특별시 서대문구 연희동 89-9', '02-332-2883', '312000001020030005', '2003-08-12', NULL, 'https://naver.me/5VmDDqTk', NULL, '영업시간: 월,화,수,목,금,토 11:30-19:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(360, '93cf0c65-3161-5e07-a221-40805f4bfb64', '서울', '서울특별시', NULL, '서대문구', '우리동물병원 서대문점', '03734', '서울특별시 서대문구 통일로 197 (영천동)', '서울특별시 서대문구 영천동 299', '0507-1387-6675', '312000001020040004', '2004-04-21', NULL, 'https://naver.me/xY48HQk0', NULL, '영업시간: 월,화,수,목,금 10:00-19:00(접수마감 18:30)
토 10:00-15:30(접수마감 15:00)
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(361, 'd3641b29-4282-557c-a83d-9617e2cd54e5', '서울', '서울특별시', NULL, '서대문구', '빛가온동물병원', '03730', '서울특별시 서대문구 통일로 375 (홍제동)', '서울특별시 서대문구 홍제동 90-67', '02-736-5834', '312000001020040006', '2004-12-06', NULL, 'https://naver.me/GSD5wBZX', NULL, '영업시간: 월,화,수,목,금 10:00-20:00
토 10:00-19:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(362, 'f5da4a5a-7aa0-5121-ae05-0b8e2a9334e7', '서울', '서울특별시', NULL, '서대문구', '마음을나누는동물병원', '03772', '서울특별시 서대문구 신촌로35길 10, 지하1층 424호 (북아현동, e편한세상신촌 4단지)', '서울특별시 서대문구 북아현동 136-21 e편한세상신촌 4단지', '02-365-7582', '312000001020050001', '2005-05-11', NULL, 'https://naver.me/xk1Psbqz', NULL, '영업시간: 월,화,수,금 10:00-18:00
토 10:00-17:00
매주 목,일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(363, '4b2e27cb-68a7-5f1c-b987-a3e30a272d9e', '서울', '서울특별시', NULL, '서대문구', '초콜릿동물병원', '03677', '서울특별시 서대문구 응암로 117 (북가좌동)', '서울특별시 서대문구 북가좌동 333-7 302호', '02-307-3335', '312000001020090001', '2009-05-12', NULL, 'https://naver.me/xP8TIn6p', NULL, '영업시간: 월,화,수,목,금 10:00-20:00
토 10:00-17:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(364, '796b7d54-9709-59b9-a5c0-e51923a14103', '서울', '서울특별시', NULL, '서대문구', '한스동물병원', '03692', '서울특별시 서대문구 증가로 111 (남가좌동)', '서울특별시 서대문구 남가좌동 338-39', '02-303-1114', '312000001020110001', '2011-08-30', NULL, 'https://naver.me/xF4qSTPd', NULL, '영업시간: 월,화 10:00-20:00
수,목,금 10:00-19:00
휴게시간 12:00-14:00
토 10:00-14:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(365, '0dfab0d0-d54b-5bf1-96aa-e526beec87d4', '서울', '서울특별시', NULL, '서대문구', '가재울봉쥬르동물병원', '03691', '서울특별시 서대문구 거북골로 178 (북가좌동)', '서울특별시 서대문구 북가좌동 304-29', '02-305-8275', '312000001020110003', '2011-10-18', NULL, 'https://naver.me/5YFEKNjF', NULL, '영업시간: 월,화,수,목,금 09:30-19:00(접수마감 18:30)
토 09:30-18:00(접수마감 17:30)
휴게시간 12:30-13:30
매주 일요일 정기휴무
비고: https://blog.naver.com/bonjourah
https://www.instagram.com/bonjour.animalhospital/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(366, '0a858ca9-b352-5a0c-ba6a-683cda23edf2', '서울', '서울특별시', NULL, '서대문구', '두리틀동물병원', '03691', '서울특별시 서대문구 응암로 66 (북가좌동)', '서울특별시 서대문구 북가좌동 306-21', '0507-1352-3275', '312000001020120001', '2012-05-15', NULL, 'https://naver.me/5apW32WQ', NULL, '영업시간: 월,화,수,목,금 09:00-20:00(접수마감 12:30, 16:30, 19:30)
토 09:00-16:30(접수마감 12:30, 16:00)
휴게시간 13:00-14:00, 17:00-18:00
매주 일요일 정기휴무
비고: https://blog.naver.com/drdolittle', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(367, 'bef67ee9-af78-5ca5-875c-ac6fe9627125', '서울', '서울특별시', NULL, '서대문구', '독립문동물병원', '03735', '서울특별시 서대문구 통일로 171-1 (냉천동)', '서울특별시 서대문구 냉천동 195', '02-733-5060', '312000001020150003', '2015-08-05', NULL, 'https://naver.me/5fIf04w6', NULL, '영업시간: 월,화,수,목,금 09:00-17:00
휴게시간 12:00-13:00
토 09:00-12:00
매주 일요일 정기휴무
비고: https://www.animalhospital.co.kr/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(368, 'd625b28e-86cc-5f33-81f6-3409c6c4109b', '서울', '서울특별시', NULL, '서대문구', '어울림동물병원', '03711', '서울특별시 서대문구 가재울미래로 2 (남가좌동, DMC파크뷰자이)', '서울특별시 서대문구 남가좌동 124-1', '02-305-4242', '312000001020150004', '2015-11-27', NULL, 'https://naver.me/GUwicdlp', NULL, '영업시간: 월,화,수,목,금 10:00-18:30(접수마감 18:00)
토 10:00-16:00(접수마감 15:30)
휴게시간 12:30-14:00
매주 일요일 정기휴무
비고: https://blog.naver.com/eoullimah
https://www.instagram.com/eoullim_animal_hospital', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(369, '8b72b99d-3ae9-52c4-b0ba-bfc175c2fa9f', '서울', '서울특별시', NULL, '서대문구', '오즈동물병원', '03670', '서울특별시 서대문구 증가로 150, 100동 B209, B210호 (남가좌동)', '서울특별시 서대문구 남가좌동 369-10', '0507-1420-5975', '312000001020150005', '2015-12-09', NULL, 'https://naver.me/xBwWLO4D', NULL, '영업시간: 월,화,수,목 10:00-18:30(접수마감 18:00)
금,토,일 10:00-17:30(접수마감 17:00)
휴게시간 13:00-14:00
비고: https://ohspet.shop/
https://smartstore.naver.com/ohspet
https://blog.naver.com/ohsvet2015
https://www.instagram.com/ohsvet2015', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(370, '6a670e6a-93a4-55b0-b7ca-61f768c27378', '서울', '서울특별시', NULL, '서대문구', '강앤정동물병원', '03711', '서울특별시 서대문구 가재울미래로 2, 204동 1층 102-2,103-1호 (남가좌동, DMC파크뷰자이)', '서울특별시 서대문구 남가좌동 385 DMC파크뷰자이', '02-305-7505', '312000001020170001', '2017-05-19', NULL, 'https://naver.me/I55WZdKV', NULL, '영업시간: 월,화,수,금,토 09:30-21:00(접수마감 12:30, 16:30, 20:30)
목,일 09:30-18:00(접수마감 12:30, 17:30)
휴게시간 13:00-14:00, 17:00-18:00
비고: https://blog.naver.com/knjamc', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(371, 'aed87ffa-5a03-5032-a104-2301d39fca9a', '서울', '서울특별시', NULL, '서대문구', '에이플러스동물병원', '03724', '서울특별시 서대문구 연희로 114, 내풍빌딩 지층 (연희동)', '서울특별시 서대문구 연희동 135-9 내풍빌딩', '02-3144-7582', '312000001020180001', '2018-04-26', NULL, 'https://naver.me/FCA8M5SJ', NULL, '영업시간: 월,화,수,목,금 10:00-20:00(접수마감 19:30)
토 10:00-18:00(접수마감 17:30)
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://blog.naver.com/aplusah7582', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(372, 'c8848c31-a46f-52e0-99e1-32e7df5f14de', '서울', '서울특별시', NULL, '서대문구', '위드동물병원', '03683', '서울특별시 서대문구 응암로 76, 102호 (북가좌동)', '서울특별시 서대문구 북가좌동 300-2', '02-373-7500', '312000001020180002', '2018-06-01', NULL, 'https://naver.me/IMy6FU9r', NULL, '영업시간: 월,화,수,목,금 09:00-20:00
토 09:00-18:00
매주 일요일 정기휴무
비고: https://blog.naver.com/withahvet', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(373, '96be3b88-1550-5240-8dfe-f59c021d7014', '서울', '서울특별시', NULL, '서대문구', '헬로우동물병원 연희본점', '03723', '서울특별시 서대문구 연희로 178, 1층 (연희동)', '서울특별시 서대문구 연희동 79-12', '02-333-7750', '312000001020190001', '2019-10-01', NULL, 'https://naver.me/F88IOHid', NULL, '영업시간: 월,화,수,목,금 10:00-19:00
토 10:00-17:00
휴게시간 13:00-14:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(374, 'd48fd694-ecf7-54cc-be9e-8989c3d57651', '서울', '서울특별시', NULL, '서대문구', '링크 동물의료센터', '03767', '서울특별시 서대문구 신촌로 209, 1,2층 (북아현동)', '서울특별시 서대문구 북아현동 251-40', '02-393-7577', '312000001020200002', '2020-05-08', NULL, 'https://naver.me/FafEDrW4', NULL, '영업시간: 월,화,수,목,금,토 09:00-21:00
일 09:00-18:00
비고: http://linkamc.kr/
https://blog.naver.com/linkamc
https://www.instagram.com/linkamc', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(375, '735587c9-a308-59f8-b954-4cc09deb664c', '서울', '서울특별시', NULL, '서대문구', '장승준동물치과병원', '03675', '서울특별시 서대문구 가좌로 113, 1층 (홍은동)', '서울특별시 서대문구 홍은동 400-1 1층 우측상가', '02-302-7502', '312000001020230001', '2023-08-30', NULL, 'https://naver.me/GNW0bxtN', NULL, '영업시간: 월,화,목,금,토 09:00-19:00(접수마감 18:30)
수 09:00-17:00(접수마감 16:30)
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://blog.naver.com/allreen
https://blog.naver.com/allreen1', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(376, 'dcc58c19-9646-5eee-a3f6-a6fa1752f9da', '서울', '서울특별시', NULL, '서대문구', '24시케어 바른동물메디컬센터', '03689', '서울특별시 서대문구 거북골로 100, 상가동 19,20호 (남가좌동, 래미안 루센티아)', '서울특별시 서대문구 남가좌동 390 래미안 루센티아 상가동 19,20호', '02-6956-3383', '312000001020240001', '2024-03-29', NULL, 'https://naver.me/xucajq5m', NULL, '영업시간: 월,화,수,목,금,토,일 09:00-23:50
휴게시간 12:00-13:00, 18:00-19:00
비고: https://blog.naver.com/bareunamc
https://www.instagram.com/bareunamc_/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(377, 'a14ec9da-fe8e-5331-8b6d-9efa4e4eff9a', '서울', '서울특별시', NULL, '서대문구', '홍제24시모아동물의료센터', '03630', '서울특별시 서대문구 통일로 426, 1,2층 (홍제동)', '서울특별시 서대문구 홍제동 137-12', '02-2138-2030', '312000001020240002', '2024-11-18', NULL, 'https://naver.me/5YFcv4QV', NULL, '영업시간: 월,화,수,목,금,토,일 00:00-24:00
비고: https://blog.naver.com/moa24hong', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(378, '915d3e4f-02f4-5fa0-81b8-bf05bb2e27ba', '서울', '서울특별시', NULL, '마포구', '힐링동물병원 & 건강검진센터', '04147', '서울특별시 마포구 백범로31길 7, 101동 104,105호 (공덕동, 공덕SK리더스뷰)', '서울특별시 마포구 공덕동 385-65 공덕SK리더스뷰', '02-713-8275', '313000001020130001', '2013-03-15', NULL, 'https://naver.me/FTXYTCmd', NULL, '영업시간: 월,화,수,목,금 09:30-20:00(접수마감 19:40)
토 09:30-18:00(접수마감 17:40)
매주 일요일 정기휴무
비고: http://healingah.com/
https://blog.naver.com/mapo_healing
https://www.instagram.com/_healing_ah_', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(379, '5b2f31eb-0305-5b4e-ae61-2a311da0acee', '서울', '서울특별시', NULL, '마포구', '도화동물병원', '04173', '서울특별시 마포구 삼개로 28 (도화동)', '서울특별시 마포구 도화동 153', '02-712-8875', '313000001020130004', '2013-05-24', NULL, 'https://naver.me/xNLFCSOR', NULL, '영업시간: 월,화,수,목,금 10:00-19:00
토 10:00-15:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(380, 'f712a6a0-05a8-5f97-a487-28ca064543ce', '서울', '서울특별시', NULL, '마포구', '아이엠동물병원', '04044', '서울특별시 마포구 양화로 72, 효성해링턴타워 101동 제1층 121,122호 (서교동)', '서울특별시 마포구 서교동 494', '02-338-2475', '313000001020130005', '2013-06-17', NULL, 'https://naver.me/5mIWb0C7', NULL, '영업시간: 월,목,금,토,일 10:00-20:20
매주 화,수요일 정기휴무
비고: http://www.impet.co.kr/
https://blog.naver.com/impet2475
http://impet.co.kr/
https://www.instagram.com/impet2475/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(381, '1560a2ed-1061-5d57-b80a-d5b280c37dd9', '서울', '서울특별시', NULL, '마포구', '건강한동물병원', '04214', '서울특별시 마포구 만리재로 15, 제일빌딩 108, 109호 (공덕동)', '서울특별시 마포구 공덕동 256-13 제일빌딩', '0507-1484-0713', '313000001020130006', '2013-07-03', NULL, 'https://naver.me/IFgJxszq', NULL, '영업시간: 월,화,수,목,금 10:00-19:00(접수마감 18:30)
토 10:00-15:00(접수마감 14:30)
매주 일요일 정기휴무
비고: https://blog.naver.com/kitchen2986', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(382, 'db34945b-a798-5914-9966-85137a2ecff5', '서울', '서울특별시', NULL, '마포구', '워너비동물병원', '03993', '서울특별시 마포구 동교로 193 (동교동)', '서울특별시 마포구 동교동 200-29', '02-322-1275', '313000001020140003', '2014-03-14', NULL, 'https://naver.me/Ghbr9lhK', NULL, '영업시간: 월,화,수,목,금 10:00-20:00(접수마감 19:30)
토 10:00-18:00(접수마감 17:30)
매주 일요일 정기휴무
비고: https://blog.naver.com/dshgkj
https://www.instagram.com/wannabe_hospital', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(383, '575a6893-dc17-5906-8bf2-7ac8b316c6f6', '서울', '서울특별시', NULL, '마포구', '닥터K', '03912', '서울특별시 마포구 월드컵북로 347, 1층 (상암동)', '서울특별시 마포구 상암동 115-11', '02-306-1259', '313000001020140004', '2014-04-30', NULL, 'https://naver.me/xP8Fai6t', NULL, '영업시간: 월,화,수,목,금 10:00-20:00(접수마감 19:00)
토 10:00-17:00(접수마감 16:00)
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(384, 'e3d245eb-1beb-51cc-bee6-b64a09cdc299', '서울', '서울특별시', NULL, '마포구', '아프지말게동물병원', '03907', '서울특별시 마포구 월드컵북로 381 (상암동, 월드컵파크 4단지 상가 113-2)', '서울특별시 마포구 상암동 1655', '02-307-3355', '313000001020140006', '2014-06-26', NULL, 'https://naver.me/GALkJUNu', NULL, '영업시간: 월,화,수,목,금 10:30-19:30(접수마감 19:00)
토 10:30-15:30(접수마감 15:00)
매주 일요일 정기휴무
비고: https://pf.kakao.com/_pnkmj
https://blog.naver.com/a_mal', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(385, '5a5e9a6c-56a4-59db-b313-0a54fb9dbf26', '서울', '서울특별시', NULL, '마포구', '굿모닝동물병원', '04151', '서울특별시 마포구 독막로 295 (염리동, 삼부골든타워106호)', '서울특별시 마포구 염리동 164-4', '02-711-3375', '313000001020140007', '2014-07-07', NULL, 'https://naver.me/GBF1xvwa', NULL, '영업시간: 월,화,수,목,금 10:00-20:00(접수마감 19:30)
토 10:00-16:00(접수마감 15:30)
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://blog.naver.com/evaguyl', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(386, '647b1c20-f0c2-57ec-9974-ab871ac9085c', '서울', '서울특별시', NULL, '마포구', '우리동생 동물병원 마포성산점', '03978', '서울특별시 마포구 월드컵북로 92 (성산동)', '서울특별시 마포구 성산동 114-14', '02-335-3333', '313000001020150001', '2015-05-22', NULL, 'https://naver.me/F3Ts04HB', NULL, '영업시간: 월,토 10:00-18:00
화,수,목,금 10:00-20:00
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: http://animalscoop.co.kr/
https://linktr.ee/animalscoop
https://blog.naver.com/animalscoop
https://cafe.naver.com/animalscoop
https://www.instagram.com/animals_coop
https://www.facebook.com/animalscoop', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(387, '841e2bb4-d1d7-5bef-9896-89ed4f8f5ac4', '서울', '서울특별시', NULL, '마포구', '닥터호오 동물병원', '04162', '서울특별시 마포구 대흥로 24 (용강동, 서강빌딩(1~2층))', '서울특별시 마포구 용강동 494-68', '02-715-0075', '313000001020160001', '2016-01-04', NULL, 'https://naver.me/GI3YoK9L', NULL, '영업시간: 월,화,목,금,토 10:00-19:00(접수마감 18:40)
일 14:00-17:00
매주 수요일 정기휴무
비고: https://blog.naver.com/dr-hooh', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(388, '4e910fc5-f04d-5488-ae3c-0343e699a171', '서울', '서울특별시', NULL, '마포구', '산들산들 동물병원', '04205', '서울특별시 마포구 마포대로16길 7, 영지빌딩 2층 (아현동)', '서울특별시 마포구 아현동 424-14 영지빌딩', '02-393-3588', '313000001020160002', '2016-01-21', NULL, 'https://naver.me/xY4sdqvm', NULL, '영업시간: 월,화,수,목,금,토 10:00-22:00(접수마감 21:30)
이 10:00-19:30(접수마감 19:00)
휴게시간 13:00-14:00', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(389, '144d9370-a168-5c2b-b6c1-61993ab6165b', '서울', '서울특별시', NULL, '마포구', '푸른숲동물병원', '03996', '서울특별시 마포구 월드컵로 98 (서교동, 서현빌딩 1층)', '서울특별시 마포구 서교동 5-2', '0507-1441-7578', '313000001020170001', '2017-01-26', NULL, 'https://naver.me/x8tJ7Dz1', NULL, '영업시간: 월,화,수,목,금 10:00-19:00
토 10:00-16:30
휴게시간 13:00-14:00
매주 일요일 정기휴무
추가 전화번호: 02-335-7577
비고: https://blog.naver.com/pureunsoopah
https://www.instagram.com/pureunsoopah', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(390, 'a7a91b16-6287-51f3-b57c-6318b6625604', '서울', '서울특별시', NULL, '마포구', '와우동물병원', '03948', '서울특별시 마포구 월드컵북로 167 (성산동)', '서울특별시 마포구 성산동 200-24', '02-375-1963', '313000001020170006', '2017-06-28', NULL, 'https://naver.me/xprK1B1C', NULL, '영업시간: 월,화,수,목,금 09:30-19:00(접수마감 18:30)
토 09:30-17:00(접수마감 16:30)
휴게시간 13:00-14:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(391, '7ec1859a-1db9-5db8-a7a0-9b03e416c41a', '서울', '서울특별시', NULL, '마포구', '날으는동물병원', '04142', '서울특별시 마포구 마포대로11길 35, 공덕 메디힐스 지하1층 (공덕동)', '서울특별시 마포구 공덕동 222-2 공덕 메디힐스 지하1층', '02-2135-2225', '313000001020170008', '2017-08-18', NULL, 'https://naver.me/5Q3tW5BV', NULL, '영업시간: 월,화,수,목,금,토 09:30-19:00
일 10:30-17:00
휴게시간 12:30-13:30
비고: https://blog.naver.com/flyingpetclinic
https://www.instagram.com/groomer_jun', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(392, 'a1b13e0a-4cae-55b5-a71c-eec36330e4bd', '서울', '서울특별시', NULL, '마포구', '이층애고양이동물병원', '04029', '서울특별시 마포구 월드컵로 46, 2층 (서교동)', '서울특별시 마포구 서교동 444-5', '02-3142-7298', '313000001020180002', '2018-07-20', NULL, 'https://naver.me/GNWTx8Ky', NULL, NULL, NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(393, '8b302273-972f-535f-b5d8-e0e27010eb6d', '서울', '서울특별시', NULL, '마포구', '산책동물병원', '04087', '서울특별시 마포구 창전로 50-1 (구수동)', '서울특별시 마포구 구수동 56-8', '0507-1395-7577', '313000001020180005', '2018-10-02', NULL, 'https://naver.me/FtTxlVID', NULL, '영업시간: 월,화,수,목,금,토,일 10:00-19:30(접수마감 19:00)
휴게시간 13:00-14:00
비고: https://blog.naver.com/walkah
https://pf.kakao.com/_xodxhMxj
https://www.instagram.com/pet_listener?igsh=MTNmZnMwaWxoOWV0ZQ%3D%3D&utm_source=qr
https://youtube.com/@pet_listener?si=7lJ1avToZoaoRH9c', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(394, '37a4cdc4-c91d-5f9d-93d4-67e7990079a8', '서울', '서울특별시', NULL, '마포구', '아이웰동물병원', '04149', '서울특별시 마포구 백범로 130 (염리동)', '서울특별시 마포구 염리동 156-1', '02-2088-1375', '313000001020180006', '2018-10-31', NULL, 'https://naver.me/FEUOk7qV', NULL, '영업시간: 월,화,수,목,금 10:00-20:00(접수마감 12:30, 19:30)
토,일 10:00-18:00(접수마감 12:30, 17:30)
휴게시간 13:00-14:00
비고: https://blog.naver.com/iwellah
https://blog.naver.com/365iwellah
https://www.instagram.com/365iwellah', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(395, 'e87e8c8a-139a-52af-9675-dbafc596a08a', '서울', '서울특별시', NULL, '마포구', '콩닥동물의료센터', '04144', '서울특별시 마포구 마포대로 127, 풍림브이아이피텔 (공덕동)', '서울특별시 마포구 공덕동 404 풍림브이아이피텔', '02-6383-0303', '313000001020180007', '2018-11-12', NULL, 'https://naver.me/G65mn4rU', NULL, '영업시간: 월,화,수,목,금 10:00-20:30(접수마감 20:00)
토 10:00-20:00(접수마감 19:30)
매주 일요일 정기휴무
비고: https://pf.kakao.com/_Wqxixbj
https://blog.naver.com/kongvet
https://www.instagram.com/kongdoc', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(396, '6613659b-85c3-52f6-892e-8ff919b71148', '서울', '서울특별시', NULL, '마포구', '삼색이동물병원', '04076', '서울특별시 마포구 독막로20나길 22, B106호 (상수동, 래미안밤섬리베뉴 1)', '서울특별시 마포구 상수동 402 래미안밤섬리베뉴 1', '02-3144-3253', '313000001020210002', '2021-05-11', NULL, 'https://naver.me/5GpXAjNP', NULL, '영업시간: 월,화,수,목,금 09:00-18:00
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://blog.naver.com/samsaeki_ah', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(397, 'e041fe9c-ba41-57ef-b1f3-75dcd233ae99', '서울', '서울특별시', NULL, '마포구', '서울준동물병원', '04124', '서울특별시 마포구 대흥로24길 24, 마포프레스티지자이상가 B동 107호 (염리동)', '서울특별시 마포구 염리동 532', '02-6954-7522', '313000001020210003', '2021-05-24', NULL, 'https://naver.me/xAFcPuCk', NULL, '영업시간: 월,화,수,목,금 10:00-19:00(접수마감 18:00)
토 10:00-18:30(접수마감 17:30)
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://cafe.naver.com/seouljoonah
https://www.instagram.com/seoul_joon_a.h', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(398, 'a1651c4b-87a7-5657-9759-21f8cc194615', '서울', '서울특별시', NULL, '마포구', '키다리동물병원', '03941', '서울특별시 마포구 월드컵북로 218, 2층 (성산동)', '서울특별시 마포구 성산동 151-6', '02-376-7675', '313000001020210004', '2021-05-26', NULL, 'https://naver.me/Ixsgzk2v', NULL, '영업시간: 화,수,목,금 10:00-18:00
휴게시간 12:00-14:00
토 10:00-14:00
매주 월,일요일 정기휴무
비고: https://blog.naver.com/keydaddy', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(399, '91f7f351-ea39-582c-b074-fca18c91ba34', '서울', '서울특별시', NULL, '마포구', '신촌숲동물병원', '04094', '서울특별시 마포구 광성로 17, 상가동 135, 136호 (신수동, 신촌숲아이파크)', '서울특별시 마포구 신수동 462 신촌숲아이파크', '0507-1350-7229', '313000001020220001', '2022-05-02', NULL, 'https://naver.me/xIeKzKjp', NULL, '영업시간: 월,목,금,토,일 10:00-20:00
휴게시간 13:00-14:00
매주 화,수요일 정기휴무
추가 전화번호: 02-2088-7229
비고: https://pf.kakao.com/_Fbqeb
https://blog.naver.com/scfamc
https://www.instagram.com/_scfamc_', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(400, 'c0aefa18-21dc-5afd-bfb0-a81c65f0602d', '서울', '서울특별시', NULL, '마포구', '동물병원 누리에뜰', '04115', '서울특별시 마포구 신촌로 248, 1~2층 (아현동)', '서울특별시 마포구 아현동 331-11', '02-364-3517', '313000001020240001', '2024-05-10', NULL, 'https://naver.me/xGIQnYM2', NULL, '영업시간: 월,화,목,금 10:00-19:00
토 10:00-17:00
휴게시간 13:00-14:00
매주 수,일요일 정기휴무
비고: https://nurietteul.co.kr/
https://blog.naver.com/gardenofnuri
https://www.instagram.com/nurietteul', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now);

INSERT INTO `_hospital_seoul_seed_1113` (`id`, `uuid`, `region`, `si`, `gun`, `gu`, `name`, `zip_code`, `road_address`, `lot_address`, `tel`, `mgmt_no`, `licensed_at`, `business_no`, `homepage_url`, `logo_url`, `remark`, `latitude`, `longitude`, `geohash`, `created_at`, `updated_at`) VALUES
(401, '1ec07156-cbdc-5b44-8a15-10c5fecbc133', '서울', '서울특별시', NULL, '마포구', '상암 진 동물의료센터', '03930', '서울특별시 마포구 월드컵북로 308 (상암동)', '서울특별시 마포구 상암동 27-61', '0507-1402-5991', '313000001020240002', '2024-05-31', NULL, 'https://naver.me/G4W5yODv', NULL, '영업시간: 월,화,수,목,금 10:00-20:00(접수마감 12:30, 19:30)
토,일 10:00-19:00(접수마감 12:30, 18:30)
휴게시간 13:00-14:00
비고: https://pf.kakao.com/_ypPcG
https://blog.naver.com/vetjin423
https://www.instagram.com/jinamc2024/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(402, 'dabb7209-24d2-5ef0-872e-19a6c99d3604', '서울', '서울특별시', NULL, '마포구', '깨비동물병원', '04158', '서울특별시 마포구 마포대로 53, 마포트라팰리스 C동 203호 (도화동)', '서울특별시 마포구 도화동 559 마포트라팰리스', '0507-1418-7597', '313000001020240003', '2024-10-16', NULL, 'https://naver.me/FbOvBb5S', NULL, '영업시간: 월,수,목,금,토,일 10:00-21:00
비고: https://kkaebievet.com/
https://pf.kakao.com/_wMwzn
https://www.instagram.com/kkaebie_ah', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(403, 'de7d7eaf-e4bf-5e5d-b7ff-0957cb0ebcd1', '서울', '서울특별시', NULL, '마포구', '포인핸드 건강검진센터', '04159', '서울특별시 마포구 큰우물로 18, 목암빌딩 202호 (대흥동)', '서울특별시 마포구 대흥동 778-1 목암빌딩', '0507-1384-6217', '313000001020250001', '2025-01-02', NULL, 'https://naver.me/5AuioLHP', NULL, '영업시간: 예약제', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(404, '7a4d5601-dbe4-5150-8e57-7915022d043b', '서울', '서울특별시', NULL, '마포구', '라온동물병원', '03948', '서울특별시 마포구 월드컵북로 151, 성미빌딩 1층 (성산동)', '서울특별시 마포구 성산동 94-4 성미빌딩', '0507-1341-7577', '313000001020250002', '2025-04-01', NULL, 'https://naver.me/FlZoMe9s', NULL, '영업시간: 월,화,수,목,금 10:00-18:30(접수마감 18:00)
토 10:00-17:30(접수마감 17:00)
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://blog.naver.com/laonah', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(405, '2656cf8e-6eb9-53f4-9a44-e23b89df826c', '서울', '서울특별시', NULL, '마포구', '오래봄동물병원', '04065', '서울특별시 마포구 서강로 65, 창평빌딩 1층 (창전동)', '서울특별시 마포구 창전동 122', '0507-1441-7594', '313000001020250003', '2025-05-26', NULL, 'https://naver.me/IxKt8T6W', NULL, '영업시간: 월 10:00-21:00
화,수,금 10:00-19:00
목 10:00-14:00
토 10:00-17:00
매주 일요일 정기휴무
비고: https://brunch.co.kr/@7a7c7d8cf18b4a4
https://blog.naver.com/oraebom
https://www.instagram.com/orae_bom', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(406, '8df8dd3e-6216-5750-b7fe-eacd03487c49', '서울', '서울특별시', NULL, '마포구', '아떼꼬떼 동물병원', '04105', '서울특별시 마포구 대흥로 183, 마포그랑자이 상가2동 201호 (대흥동)', '서울특별시 마포구 대흥동 806 마포그랑자이', '0507-1444-5063', '313000001020250004', '2025-05-30', NULL, 'https://naver.me/5BwOmfzL', NULL, '영업시간: 월 14:00-21:00
휴게시간 17:00-18:00
화,수,금 10:00-19:00
휴게시간 13:00-14:00
토 09:00-16:00
매주 목,일요일 정기휴무
비고: https://atescotes.co.kr/
https://blog.naver.com/youngwon_vet
https://www.instagram.com/atescotes_vet
https://youtube.com/@atescotes_vet?si=60Rsn0YZs4454Iim
https://www.facebook.com/atescotes.vet/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(407, '9ef5c6b4-f993-54fa-88b7-dda312cd0a70', '서울', '서울특별시', NULL, '마포구', '오복동물치과병원', '04151', '서울특별시 마포구 독막로 257, 1층 (대흥동)', '서울특별시 마포구 대흥동 405-4', '0507-1487-6118', '313000001020250005', '2025-06-16', NULL, 'https://naver.me/GMPsZ46V', NULL, '영업시간: 월,화,수,목,토 09:30-18:00(접수마감 17:30)
금 09:30-19:30(접수마감 19:00)
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://blog.naver.com/snap1727
https://www.instagram.com/obok_vetdental
https://youtube.com/channel/UCoKiMEI0MAJzAJeVPvqij2A?si=FyR5BPUcF_conL0Z', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(408, '9a7b6b3d-a2d5-5be6-87ea-1d490469a59d', '서울', '서울특별시', NULL, '마포구', '하이디고양이병원', '03970', '서울특별시 마포구 성미산로1길 50 (성산동)', '서울특별시 마포구 성산동 258-8', '02-336-4502', '313000001020250006', '2025-12-12', NULL, 'https://naver.me/GuDVUCb2', NULL, '영업시간: 화,수,목,금,토,일 10:00-19:00
휴게시간 13:00-14:00
매주 월요일 정기휴무
비고: https://www.instagram.com/heidicatclinic', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(409, 'c6d30c10-8fe0-52cc-bd66-58463cf5fb7e', '서울', '서울특별시', NULL, '마포구', '서진동물병원', '04057', '서울특별시 마포구 신촌로16길 34(노고산동)', '서울특별시 마포구 노고산동 56-7', '02-336-3929', '313000001019880001', '1988-03-30', NULL, 'https://naver.me/xIeaT0BD', NULL, '영업시간: 월,화,수,목,금,토,일 08:30-20:30', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(410, '669a4370-d720-5c06-9645-4c83dbdf7a59', '서울', '서울특별시', NULL, '마포구', '서교동물병원', '04009', '서울특별시 마포구 포은로 107, 2층 (망원동)', '서울특별시 마포구 망원동 415-32', '02-332-7984', '313000001019910001', '1991-03-05', NULL, 'https://naver.me/xTTdyDOv', NULL, '영업시간: 월,화,수,목,금 10:00-19:00
토 10:00-16:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(411, '536f9435-afbf-54da-9a06-d9da996fb3db', '서울', '서울특별시', NULL, '마포구', '뉴욕동물병원', '04044', '서울특별시 마포구 양화로 68 (서교동)', '서울특별시 마포구 서교동 395-44', '02-333-9558', '313000001019950001', '1995-07-06', NULL, 'https://naver.me/Ixs9dcJb', NULL, '영업시간: 월,화,수,목,금 10:00-20:00
토 10:00-18:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(412, 'f61f5626-f877-54c2-956a-6a8aa6d28781', '서울', '서울특별시', NULL, '마포구', '용강동물병원', '04159', '서울특별시 마포구 대흥로 48 (대흥동)', '서울특별시 마포구 대흥동 337-41', '02-707-2340', '313000001019950002', '1996-01-08', NULL, 'https://naver.me/5WOktOiG', NULL, '영업시간: 월,수,목,금,토 09:00-19:00
일 10:00-18:00
휴게시간 13:00-14:00
매주 화요일 정기휴무
비고: https://blog.naver.com/yonggangah
https://www.instagram.com/yonggang_ah/
https://youtube.com/channel/UCk2QtEQpjPwNkyOTY0ekLgA?si=FFsEvEUoVl1Ctm0O
https://www.facebook.com/yongganganimalhospital', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(413, 'f1baaeae-60b7-5785-bddd-62cd011cc2d0', '서울', '서울특별시', NULL, '마포구', '홍익동물종합병원', '04047', '서울특별시 마포구 독막로 45 (합정동)', '서울특별시 마포구 합정동 411-18', '02-325-2026', '313000001020000001', '2000-02-11', NULL, 'https://naver.me/xY4s9Xng', NULL, '영업시간: 월,화,수,목,금 10:00-19:00(접수마감 18:30)
토 10:00-18:00(접수마감 17:30)
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://blog.naver.com/hongik-blog', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(414, '6cce2f1b-252f-56c9-9d8f-cd59911df0f7', '서울', '서울특별시', NULL, '마포구', '망원동물병원', '04018', '서울특별시 마포구 월드컵로 65, 망원 양경회관 (망원동)', '서울특별시 마포구 망원동 386-2 망원 양경회관', '02-332-0175', '313000001020000003', '2000-08-31', NULL, 'https://naver.me/xyToerz6', NULL, '영업시간: 월,화,목,금 10:00-19:00
토 10:00-15:00
휴게시간 13:00-14:00
매주 수,일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(415, 'f89818e7-7cb8-5a54-bfe2-019b99a9f3fc', '서울', '서울특별시', NULL, '마포구', 'CT종합동물병원', '04187', '서울특별시 마포구 만리재로 74, 2상가 117호 (신공덕동, 신공덕2차삼성래미안)', '서울특별시 마포구 신공덕동 159 신공덕2차삼성래미안', '02-6375-0075', '313000001020010004', '2001-11-24', NULL, 'https://naver.me/5Q3mzAoq', NULL, NULL, NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(416, 'e9546e89-5929-5e06-ab75-99ed13804516', '서울', '서울특별시', NULL, '마포구', '동물사랑동물병원', '04013', '서울특별시 마포구 월드컵로 73 (망원동)', '서울특별시 마포구 망원동 378-3', '0507-1402-0015', '313000001020030008', '2003-12-08', NULL, 'https://naver.me/xl0mDAbZ', NULL, '영업시간: 월,화,수,목,금,토 10:00-20:00(접수마감 19:00)
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(417, '08381840-e29d-5564-9269-1f93c5fcc043', '서울', '서울특별시', NULL, '마포구', '마리동물병원', '04056', '서울특별시 마포구 신촌로 16 (동교동)', '서울특별시 마포구 동교동 174-14', '02-323-7582', '313000001020040007', '2004-06-04', NULL, 'https://naver.me/G4WbHA2t', NULL, '영업시간: 월,화,목,금 10:30-19:30(접수마감 19:00)
수 10:30-19:00(접수마감 18:30)
토 10:30-18:00(접수마감 17:30)
휴게시간 14:00-115:00
매주 일요일 정기휴무
비고: https://linktr.ee/marianimallhospital
https://blog.naver.com/jongilori
https://www.instagram.com/mari_vet_eye_clinic
https://www.facebook.com/veteyemedicine', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(418, '7860110b-6eba-5582-97c9-cbf93af1af37', '서울', '서울특별시', NULL, '마포구', '박창석종합동물병원', '04169', '서울특별시 마포구 도화길 42 (도화동)', '서울특별시 마포구 도화동 182-6', '02-6405-7582', '313000001020070002', '2007-03-14', NULL, 'https://naver.me/xDJh8Pkp', NULL, '영업시간: 월,화,수,목,금 09:00-19:00
토 09:00-16:00
매주 일요일 정기휴무
비고: https://blog.naver.com/parkcs900', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(419, '393c1d58-2513-5bcf-a1e0-fae27de75f28', '서울', '서울특별시', NULL, '마포구', '마포아이뷰안과동물병원', '04166', '서울특별시 마포구 토정로31길 12, 2층 (용강동)', '서울특별시 마포구 용강동 179', '0507-1340-6358', '313000001020260002', '2026-04-13', NULL, 'https://naver.me/5qLitlhr', NULL, '영업시간: 월,화,수,금,토 09:30-18:30
휴게시간 12:30-13:30
매주 목,일요일 정기휴무
비고: https://www.iview2026.com/
https://blog.naver.com/mapo_iview
https://www.instagram.com/iview_eye', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(420, 'a3e04634-1e91-5ed3-a9f9-86ef0278f2c9', '서울', '서울특별시', NULL, '마포구', '시그널동물의료센터', '03938', '서울특별시 마포구 모래내로1길 9, 마포클레세 201,202호 (성산동)', '서울특별시 마포구 성산동 592-8 마포클레세', '0507-1327-1873', '313000001020260004', '2026-07-24', NULL, 'https://naver.me/FAAMWwp6', NULL, '영업시간: 월,화,수,목,금 09:30-22:00(접수마감 21:30)
토,일 09:30-18:00(접수마감 17:30)
비고: http://signalamc.com/landing.php
https://pf.kakao.com/_rMYGX
https://blog.naver.com/signalamc1
https://www.instagram.com/signal_vet/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(421, 'b3c7af1e-4f32-53c4-927a-699fbe78bcd1', '서울', '서울특별시', NULL, '마포구', '마포온동물메디컬센터', '04130', '서울특별시 마포구 마포대로 173-14, 마포 센텀 슬로우스퀘어 308~310호 (아현동)', '서울특별시 마포구 아현동 618-19 마포 센텀 슬로우스퀘어', '0507-1319-3535', '313000001020260003', '2026-06-26', NULL, 'https://naver.me/xTyy5U1k', NULL, '영업시간: 월,화,수,목,금,토,일 09:30-22:00(접수마감 21:30)
비고: https://blog.naver.com/mapoonamc
https://www.instagram.com/mapoonamc', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(422, 'b923cddd-0a33-5a52-93e4-497631940962', '서울', '서울특별시', NULL, '마포구', '차오름동물병원', '04206', '서울특별시 마포구 마포대로 208, 효성인텔리안 106호 (아현동)', '서울특별시 마포구 아현동 733 효성인텔리안', '02-706-7975', '313000001020260001', '2026-04-02', NULL, 'https://naver.me/GOPluHrz', NULL, '영업시간: 월,화,수,목,금 10:00-19:00
토 10:00-16:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(423, '3fbb0685-e6d0-58dc-bb2d-9922c941f12a', '서울', '서울특별시', NULL, '마포구', '상암동물병원', '03930', '서울특별시 마포구 월드컵북로 336 (상암동)', '서울특별시 마포구 상암동 34-46', '02-375-7222', '313000001020070003', '2007-04-18', NULL, 'https://naver.me/5ch7eyAU', NULL, '영업시간: 월,화,수,목,금 11:00-19:00
토 11:00-15:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(424, 'fbaf3b4c-af32-51a2-9308-23fd987174b6', '서울', '서울특별시', NULL, '마포구', '웰케어동물병원', '04001', '서울특별시 마포구 월드컵북로 27, 이화빌딩 (서교동)', '서울특별시 마포구 서교동 447-2 이화빌딩', '02-337-7575', '313000001020070007', '2007-08-22', NULL, 'https://naver.me/GSD1F1vQ', NULL, '영업시간: 월,화,수,목,금,토 09:30-21:30(접수마감 21:00)
일 10:00-18:30(접수마감 18:00)
휴게시간 13:30-14:30
비고: https://blog.naver.com/well_care', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(425, '65d0d6fb-63f0-567e-9590-7b1fe0af96bb', '서울', '서울특별시', NULL, '마포구', '웨스턴 동물의료센터', '04101', '서울특별시 마포구 신촌로 110, 웨스턴5빌딩 (노고산동)', '서울특별시 마포구 노고산동 40-56 웨스턴5빌딩', '02-701-7580', '313000001020090001', '2009-10-14', NULL, 'https://naver.me/Fuzr8qih', NULL, '영업시간: 월,화,수,목,금,토,일 00:00-24:00
휴게시간 13:00-14:30
비고: http://westernamc.com/
https://blog.naver.com/vethong0
https://www.instagram.com/western_amc/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(426, '791aea8c-d3fa-549f-a28f-23e2b41ed5dc', '서울', '서울특별시', NULL, '마포구', '로얄동물메디컬센터w', '04029', '서울특별시 마포구 월드컵로 46 (서교동)', '서울특별시 마포구 서교동 444-5', '02-323-8275', '313000001020100003', '2010-11-29', NULL, 'https://naver.me/FZ2samUg', NULL, '영업시간: 월,화,수,목,금,토,일 00:00-24:00
휴게시간 12:30-14:00
비고: https://www.animalw.co.kr/
https://pf.kakao.com/_xfDzCs/
https://blog.naver.com/animalmedical', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(427, 'd44d0cf8-132c-52f4-8e37-f93f537ae8ba', '서울', '서울특별시', NULL, '마포구', '박효리군동물병원', '04018', '서울특별시 마포구 포은로 64 (망원동)', '서울특별시 마포구 망원동 338-76', '02-326-0275', '313000001020120001', '2012-01-06', NULL, 'https://naver.me/FuzfXYgz', NULL, '영업시간: 월,화,목,금 10:30-18:30
토 10:30-15:00
매주 수,일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(428, '02257dfa-2bd9-5eed-8164-034407c6207c', '서울', '서울특별시', NULL, '양천구', '다온동물병원', '08091', '서울특별시 양천구 중앙로 230 (신정동)', '서울특별시 양천구 신정동 1052-3', '02-2643-8204', '314000001020170001', '2017-01-18', NULL, 'https://naver.me/5BcFcXjY', NULL, '영업시간: 월,화,수,목,금 10:00-19:00
토 10:00-17:00
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://blog.naver.com/daonah00', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(429, '24f668c0-5ff7-5dfa-b198-231a72af79ab', '서울', '서울특별시', NULL, '양천구', '서울탑동물병원', '08082', '서울특별시 양천구 신월로 326, 2,3층 (신정동)', '서울특별시 양천구 신정동 1027-2', '0507-1432-8876', '314000001020170004', '2017-04-10', NULL, 'https://naver.me/IFg4Uvx1', NULL, '영업시간: 월,화,수,목,금 09:00-21:00(접수마감 20:30)
토,일 09:00-18:30(접수마감 18:00)
휴게시간 13:00-14:00
비고: https://topah.co.kr/
https://blog.naver.com/animalhospital-', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(430, '14ecfa60-2044-5397-9f05-9b25b48b6453', '서울', '서울특별시', NULL, '양천구', '두암한방동물병원', '07947', '서울특별시 양천구 목동중앙북로 73, 덕수프라자 2층 (목동)', '서울특별시 양천구 목동 507-2 덕수프라자', '02-846-4597', '314000001020170005', '2017-06-28', NULL, 'https://naver.me/5oEKOBys', NULL, '영업시간: 월,화,수,금,토 10:00-19:00
목 10:00-18:00
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://blog.naver.com/lee8314036', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(431, 'df0e0d04-94c0-548f-9500-913439f7c7d1', '서울', '서울특별시', NULL, '양천구', '하니동물의료센터', '07965', '서울특별시 양천구 등촌로 58 (목동)', '서울특별시 양천구 목동 783-2', '0507-1403-1772', '314000001020180001', '2018-10-24', NULL, 'https://naver.me/IFg0RJiK', NULL, '영업시간: 월,화,수,목,금,토,일 09:30-19:00
비고: http://www.dogdr.co.kr/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(432, 'a657aef9-2e3b-5abb-9c4c-17b037029271', '서울', '서울특별시', NULL, '양천구', '가온동물병원', '07957', '서울특별시 양천구 등촌로 114, 목동한강팰리스 1층 (목동)', '서울특별시 양천구 목동 721-1 목동한강팰리스', '0507-1485-0226', '314000001020190001', '2019-01-29', NULL, 'https://naver.me/FafJc4B1', NULL, '영업시간: 월,화,수,목,금 09:00-16:00
휴게시간 12:30-14:00
매주 토,일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(433, '3395e874-1196-5785-a98a-b89f52034ddd', '서울', '서울특별시', NULL, '양천구', '24시 우리들동물메디컬센터', '08021', '서울특별시 양천구 신월로 355(신정동)', '서울특별시 양천구 신정동 982-4 M1~2층', '02-2642-7588', '314000001020190002', '2019-08-28', NULL, 'https://naver.me/5apHGXFH', NULL, '영업시간: 월,화,수,목,금,토,일 00:00-24:00
비고: http://www.wooridleclinic.kr/
https://blog.naver.com/truthy2000
https://www.instagram.com/24wrd_amc/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(434, 'd6c988cb-fb31-58e9-bc13-1a2be4c0386b', '서울', '서울특별시', NULL, '양천구', '해맞이동물병원', '08044', '서울특별시 양천구 지양로 7, 인산빌딩 1층 (신월동)', '서울특별시 양천구 신월동 984-1 인산빌딩', '02-2690-7579', '314000001020190003', '2019-12-05', NULL, 'https://naver.me/513lwQCq', NULL, '영업시간: 월,화,수,목,금 10:00-20:00
토 10:00-18:00
휴게시간 13:00-14:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(435, '529a226c-dcec-59b2-aec4-e4a3a4ccaf7a', '서울', '서울특별시', NULL, '양천구', '우신동물병원', '08028', '서울특별시 양천구 중앙로 295 (신월동)', '서울특별시 양천구 신월동 501-12', '02-2693-8883', '314000001019900001', '1990-01-30', NULL, 'https://naver.me/Fr7pkYdm', NULL, '영업시간: 월,화,수,목,금 10:00-20:00(접수마감 19:00)
토,일 10:00-18:00(접수마감 17:00)
휴게시간 13:00-14:00', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(436, '05415c38-2723-5762-b154-34ef85da3bcd', '서울', '서울특별시', NULL, '양천구', '현림종합동물병원', '07951', '서울특별시 양천구 등촌로 160 (목동)', '서울특별시 양천구 목동 657-16', '02-2642-8886', '314000001019900002', '1990-02-23', NULL, 'https://naver.me/Gwprekce', NULL, '영업시간: 월,화,수,목,금 10:00-18:00
토 10:00-16:00
휴게시간 13:00-14:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(437, '895c586b-d3de-5523-8e4d-4bb5b853ff03', '서울', '서울특별시', NULL, '양천구', '해성동물병원', '08087', '서울특별시 양천구 은행정로 10 (신정동)', '서울특별시 양천구 신정동 1020-17', '0507-1469-9953', '314000001019940001', '1994-03-18', NULL, 'https://naver.me/FnmOJQDh', NULL, '영업시간: 월,화,수,목,금 09:30-18:00(접수마감 17:30)
토 09:30-16:00(접수마감 15:30)
휴게시간 12:30-13:30
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(438, '16fe872c-295c-52d9-aee3-15fd9ab29b45', '서울', '서울특별시', NULL, '양천구', '노아동물병원', '08014', '서울특별시 양천구 목동동로10길 6 (신정동)', '서울특별시 양천구 신정동 294-62', '0507-1335-6183', '314000001019960001', '1995-06-15', NULL, 'https://naver.me/F6lrM68k', NULL, '영업시간: 월,화,수,목,금 09:30-19:00
토 09:30-15:30
휴게시간 13:00-14:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(439, '26d33159-8e3c-5e3c-8960-37915a451214', '서울', '서울특별시', NULL, '양천구', '양천종합동물병원', '07930', '서울특별시 양천구 오목로 45 (신월동)', '서울특별시 양천구 신월동 444-11', '0507-1477-2251', '314000001019970002', '1997-03-20', NULL, 'https://naver.me/FbOdBkmX', NULL, '영업시간: 월,화,수,목,금,토 10:00-19:00(접수마감 18:40)
일 10:00-15:00(접수마감 14:40)
휴게시간 12:00-13:00
추가 전화번호: 02-2607-0022 / 02-2694-2242
비고: https://smartstore.naver.com/dogcat_land
https://blog.naver.com/kbjvet
https://www.instagram.com/vet0022/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(440, 'ed879a05-35ac-517b-9011-ba580fcf1f12', '서울', '서울특별시', NULL, '양천구', '민병철종합동물병원', '07905', '서울특별시 양천구 남부순환로 347 (신월동)', '서울특별시 양천구 신월동 50-5', '02-2695-1231', '314000001019990002', '1999-06-25', NULL, 'https://naver.me/GUwRVUNr', NULL, NULL, NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(441, '370a051d-e0f6-5114-a4ab-1aeaa19bd5dc', '서울', '서울특별시', NULL, '양천구', '필동물종합병원', '07966', '서울특별시 양천구 등촌로 16 (목동)', '서울특별시 양천구 목동 805-1', '0507-1476-0775', '314000001020020002', '2002-05-03', NULL, 'https://naver.me/GgWIlFTL', NULL, '영업시간: 월,화,수,목,금 09:30-19:00(접수마감 18:45)
토 09:30-18:30(접수마감 18:15)
휴게시간 13:00-14:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(442, 'b6f8cb5e-a448-55a5-b160-bcce0b80432a', '서울', '서울특별시', NULL, '양천구', '혜인종합동물병원 본점', '07946', '서울특별시 양천구 등촌로 218, 혜인빌딩 (목동)', '서울특별시 양천구 목동 613-8 혜인빌딩', '02-2645-1475', '314000001020020004', '2002-06-05', NULL, 'https://naver.me/5JpyRXo4', NULL, '영업시간: 월,화,목,금 09:30-18:30(접수마감 18:20)
토 09:30-17:00(접수마감 16:50)
휴게시간  12:30-13:30
매주 일요일 정기휴무
비고: http://xn--3e0bw88a7a008dc3jf2gywb.kr/
https://blog.naver.com/dvmmoon', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(443, 'e35f8f0f-7db5-5d76-90bd-db1f99ab3c83', '서울', '서울특별시', NULL, '양천구', '신정동물병원', '08021', '서울특별시 양천구 오목로 198-1, 1층 (신정동)', '서울특별시 양천구 신정동 987-3', '02-2697-7576', '314000001020030006', '2003-04-22', NULL, 'https://naver.me/GaliEr6Q', NULL, '영업시간: 월,화,수,목,금 10:00-20:00(접수마감 19;30)
토 10:00-19:00(접수마감 18:30)
휴게시간 12:00-13:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(444, 'ddd4c5c2-30fe-5e03-b68b-545e09eff28d', '서울', '서울특별시', NULL, '양천구', '토론토동물병원', '07951', '서울특별시 양천구 등촌로 172, 등촌빌딩 A동 102호 (목동)', '서울특별시 양천구 목동 657-21 등촌빌딩', '02-2642-8653', '314000001020030007', '2003-04-24', NULL, 'https://naver.me/xf50uljf', NULL, '영업시간: 월,화,수,목,금 09:00-21:00
토 09:00-20:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(445, 'c5bc3061-2a5d-57c0-9506-721907591af5', '서울', '서울특별시', NULL, '양천구', '리즈 동물병원', '07964', '서울특별시 양천구 목동중앙로 43, 1층 (목동, 목동 글로리파크)', '서울특별시 양천구 목동 773-3 목동 글로리파크', '02-2062-1110', '314000001020030011', '2003-12-10', NULL, 'https://naver.me/xq3DUqZl', NULL, NULL, NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(446, '64f869e8-6c4d-559f-b899-870d1fe7098a', '서울', '서울특별시', NULL, '양천구', '참사랑 동물병원', '08104', '서울특별시 양천구 목동남로4길 6-11 (신정동)', '서울특별시 양천구 신정동 337-7', '02-2643-7882', '314000001020040001', '2004-01-17', NULL, 'https://naver.me/FmfPzmmR', NULL, '영업시간: 월,화,목,금 10:00-19:00
토 10:00-17:00
휴게시간 13:00-14:00
매주 수,일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(447, '652f36c0-7a7d-51f3-aa64-a6f0769938f1', '서울', '서울특별시', NULL, '양천구', '파란동물병원', '08032', '서울특별시 양천구 신월로 149 (신월동)', '서울특별시 양천구 신월동 546-25', '02-2692-8255', '314000001020040005', '2004-09-22', NULL, 'https://naver.me/5apTW4wv', NULL, '영업시간: 월,화,수,목,금 10:00-20:00(접수마감 19:30)
토 10:00-19:00(접수마감 18:30)
휴게시간 13:00-14:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(448, 'cb9b6bd8-bb0d-5640-900b-1adad1d04d78', '서울', '서울특별시', NULL, '양천구', '일오삼동물병원', '08040', '서울특별시 양천구 지양로 52 (신월동)', '서울특별시 양천구 신월동 972-6', '02-2606-1990', '314000001020060001', '2006-02-14', NULL, 'https://naver.me/GyYJWVf0', NULL, NULL, NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(449, 'ce391f66-8be2-5c31-ab1a-301b5e9af2a0', '서울', '서울특별시', NULL, '양천구', '행복한동물병원', '07968', '서울특별시 양천구 공항대로 636 (목동)', '서울특별시 양천구 목동 515-1', '02-2655-2258', '314000001020060003', '2006-03-20', NULL, 'https://naver.me/GL8dR9RQ', NULL, '영업시간: 월,화,수,목,금 09:30-19:00(접수마감 18:00)
토 09:30-17:00(접수마감 16:00)
휴게시간 12:30-13:30
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(450, '5b313c00-7b6e-5aae-bcbf-1243b23f6405', '서울', '서울특별시', NULL, '양천구', '미니주동물병원', '07947', '서울특별시 양천구 목동중앙북로 37 (목동)', '서울특별시 양천구 목동 601-6', '02-2651-8575', '314000001020060004', '2006-06-30', NULL, 'https://naver.me/GFBKEmRq', NULL, '영업시간: 월,화,수,목,금 10:00-20:00
토 10:00-19:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(451, 'a1e6608b-ef54-5993-ab3c-481cd617651f', '서울', '서울특별시', NULL, '양천구', '리더스동물병원', '08009', '서울특별시 양천구 신목로 80, 신정동빌딩 (신정동)', '서울특별시 양천구 신정동 117-35 신정동빌딩', '02-2652-5475', '314000001020070002', '2007-03-27', NULL, 'https://naver.me/IItCALNa', NULL, '영업시간: 월,화,수,목,금,토 09:00-22:00(접수마감 21:00)
일 10:00-19:00(접수마감 18:00)
휴게시간 13:00-14:00
비고: https://blog.naver.com/hopark96', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(452, '20957604-22e9-5ec4-b32e-b673b6373c7a', '서울', '서울특별시', NULL, '양천구', '햇살동물병원', '07936', '서울특별시 양천구 월정로 46 (신월동)', '서울특별시 양천구 신월동 446-4', '02-2690-5673', '314000001020080002', '2008-07-23', NULL, 'https://naver.me/FhUVzZK2', NULL, NULL, NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(453, '6690d70d-b5e5-577a-ac25-1df6b351e8a1', '서울', '서울특별시', NULL, '양천구', '쿨펫동물병원', '08001', '서울특별시 양천구 오목로 299, 목동트라팰리스 (목동)', '서울특별시 양천구 목동 962 목동트라팰리스', '02-2645-2727', '314000001020090003', '2009-07-03', NULL, 'https://naver.me/xOxpMExK', NULL, '영업시간: 월,화,수,목,금 10:00-20:00
토,일 10:00-19:00
휴게시간 13:00-14:00', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(454, '3715658c-fad2-5067-94b8-3528d91b8522', '서울', '서울특별시', NULL, '양천구', '가나종합동물병원', '07983', '서울특별시 양천구 목동서로 77, 현대월드타워 160호 (목동)', '서울특별시 양천구 목동 907 현대월드타워 160호', '02-2645-7588', '314000001020090005', '2009-12-17', NULL, 'https://naver.me/5VmrqsOX', NULL, '영업시간: 월,화,수,목,금,토 09:00-20:00
휴게시간 13:00-14:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(455, 'dc18137b-3f83-5738-aa71-598799f6546b', '서울', '서울특별시', NULL, '양천구', '상아동물병원', '08022', '서울특별시 양천구 목동로 181 (신정동)', '서울특별시 양천구 신정동 995-4', '02-2644-0069', '314000001020120001', '2012-05-07', NULL, 'https://naver.me/G2Ejst7F', NULL, '영업시간: 월,화,수,목,금 11:00-20:00
토 11:00-19:00
휴게시간 12:30-13:30
매주 일요일 정기휴무
비고: https://blog.naver.com/sanga0069', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(456, '01c88103-bb53-5756-a76f-5981f3a30793', '서울', '서울특별시', NULL, '양천구', '목동동물병원', '07983', '서울특별시 양천구 목동서로 57 (목동)', '서울특별시 양천구 목동 907-10', '02-2648-8275', '314000001020120002', '2012-05-17', NULL, 'https://naver.me/xhzCLOTc', NULL, '영업시간: 월,화,수,목,금 10:00-19:00(접수마감 18:00)
토 10:00-18:00(접수마감 17:00)
휴게시간 13;00-14:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(457, '75642920-8c51-5d7a-9d2f-1d98fbabc1f8', '서울', '서울특별시', NULL, '양천구', '봄날동물병원 목동본점', '07961', '서울특별시 양천구 목동중앙로 89, 1층 (목동)', '서울특별시 양천구 목동 753-12', '02-6949-0413', '314000001020200001', '2020-04-10', NULL, 'https://naver.me/5WOkwMiW', NULL, '영업시간: 월,화,수,목,금 10:00-20:00(접수마감 19:30)
토 10:00-18:00(접수마감 17:30)
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://blog.naver.com/mokdong_bomnal
https://www.instagram.com/bomnal_pet_clinic/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(458, '33c9476b-0189-5919-b690-badda2d51034', '서울', '서울특별시', NULL, '양천구', '산책동물병원', '08092', '서울특별시 양천구 목동서로 401, 1층 102호 (신정동, 대림아크로빌)', '서울특별시 양천구 신정동 324-7 대림아크로빌 102호', '02-2653-3335', '314000001020200003', '2020-07-23', NULL, 'https://naver.me/GHvP7Z56', NULL, '영업시간: 월,화,수,목,금 10:00-19:00(접수마감 18:30)
토 10:00-16:00(접수마감 15:30)
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://blog.naver.com/scanh1', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(459, 'c2565fcc-2ddf-57d3-a60b-f3569967c9a1', '서울', '서울특별시', NULL, '양천구', '정말로내과동물병원', '08065', '서울특별시 양천구 신월로10길 22, 2층 (신월동)', '서울특별시 양천구 신월동 559-7', '0507-1468-8119', '314000001020210001', '2021-08-20', NULL, 'https://naver.me/FSwtoTlA', NULL, '영업시간: 월,수,목,금 10:00-19:00(접수마감 18:30)
토,일 10:00-18:00(접수마감 17:30)
휴게시간 13:00-14:00
매주 화요일 정기휴무
비고: https://blog.naver.com/jeongmaloah
https://www.instagram.com/jeongmaloah', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(460, 'dd9ef864-4407-5e9f-af6e-3aa8e0400723', '서울', '서울특별시', NULL, '양천구', '신월 라온 동물의료센터', '08030', '서울특별시 양천구 신월로 179, 1층 (신월동)', '서울특별시 양천구 신월동 536-6 1층', '02-2694-7575', '314000001020210002', '2021-08-25', NULL, 'https://naver.me/FdC6facw', NULL, '영업시간: 월,화,금,토 10:00-20:00(접수마감 19:30)
수,일 10:00-18:00(접수마감 17:30)
매주 목요일 정기휴무
비고: https://blog.naver.com/swraonamc
https://www.instagram.com/groomer_sg', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(461, '3533ff71-3a47-5bd6-808d-586ba913b912', '서울', '서울특별시', NULL, '양천구', '24시 월드펫동물메디컬센터', '08063', '서울특별시 양천구 신월로 208(신월동)', '서울특별시 양천구 신월동 602-1', '0507-1312-7584', '314000001020220001', '2022-07-21', NULL, 'https://naver.me/xl0DDDpe', NULL, '영업시간: 월,화,수,목,금,토,일 00:00-24:00
비고: https://24worldpet.com/
https://pf.kakao.com/_xjUDZxj
https://blog.naver.com/worldpet24
https://www.instagram.com/24worldpet_amc/?igshid=YmMyMTA2M2Y%3D
https://pf.kakao.com/_xjUDZxj', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(462, '1d25d8e9-eb51-54c7-85d5-84cb042de8a1', '서울', '서울특별시', NULL, '양천구', '상상동물병원', '08013', '서울특별시 양천구 목동서로 295, 1층 102호 (신정동, 우림필유)', '서울특별시 양천구 신정동 319 우림필유 102호', '02-2038-8877', '314000001020230001', '2023-02-27', NULL, 'https://naver.me/FxFHXRyY', NULL, '영업시간: 월,화,수,목,금,토 10:00-20:00
매주 일요일 정기휴무
비고: https://blog.naver.com/sangsangah
https://www.instagram.com/sangsang_animalhospital', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(463, '689cf94b-5169-51c6-9d73-943c91aa8e0c', '서울', '서울특별시', NULL, '양천구', '공원옆동물의료센터', '08095', '서울특별시 양천구 목동서로 349, 센트럴프라자 203호 (신정동)', '서울특별시 양천구 신정동 321-6 센트럴프라자 203호', '0507-1411-8275', '314000001020230002', '2023-03-24', NULL, 'https://naver.me/FafE6dfj', NULL, '영업시간: 월,화,수,목,금 10:00-19:30
토 10:00-17:00
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://accounts.kakao.com/login/?continue=https%3A%2F%2Fpf.kakao.com%2F_exajxdu%2Fchat#login
https://blog.naver.com/ilovepet7533
https://www.instagram.com/park.vets', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(464, '662d6b2e-9e9a-514f-95a6-b1d95f130d89', '서울', '서울특별시', NULL, '양천구', '펫사랑동물병원', '07997', '서울특별시 양천구 목동동로 309, 중소기업유통센터(행복한백화점) 지하2층 (목동)', '서울특별시 양천구 목동 917-6 중소기업유통센터(행복한백화점)', '02-2062-7982', '314000001020230003', '2023-06-01', NULL, 'https://naver.me/5wWI6tUK', NULL, '영업시간: 월,목,금,토 10:30-19:30(접수마감 19:00)
화 11:30-20:30(접수마감 20:00)
일 12:00-18:00(접수마감 17:30)
매주 수요일 정기휴무
비고: https://petlove.uriweb.kr/
https://pf.kakao.com/_kLPRG
https://petlove.uriweb.kr/skin
https://blog.naver.com/happy_petlove
https://www.instagram.com/happy_pet1ove
https://pf.kakao.com/_kLPRG', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(465, '2ee0ab44-92f0-5fb4-9516-0544d507e93e', '서울', '서울특별시', NULL, '양천구', '24시 로운동물의료센터', '07966', '서울특별시 양천구 등촌로 10, 1~2층 (목동)', '서울특별시 양천구 목동 807-1', '0507-1370-7594', '314000001020230004', '2023-09-07', NULL, 'https://naver.me/I55aqGbh', NULL, '영업시간: 월,화,수,목,금,토,일 00:00-24:00
비고: http://rounamc.com/landing.php
https://blog.naver.com/rounamc1
https://www.instagram.com/roun_amc
https://youtube.com/@rounamc?si=Q_1RfoH_FUmKWnXx', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(466, '881655d6-deb7-5b35-a80e-8c2e25ba7bd0', '서울', '서울특별시', NULL, '양천구', '한국고양이혈액센터', '07933', '서울특별시 양천구 중앙로 349, 2층 (신월동)', '서울특별시 양천구 신월동 456-8', '02-544-7975', '314000001020240001', '2024-07-05', NULL, 'https://naver.me/GvcttAEz', NULL, '영업시간: 월,화,수,목,금,토,일 10:00-19:00
비고: https://www.catblood.co.kr/
https://www.instagram.com/kcatblood
https://youtube.com/@kcatblood?si=jrafl_RUSYbQ9J_p', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(467, 'ab2d55df-1e6f-5b36-8b91-e5086d046036', '서울', '서울특별시', NULL, '양천구', '클로버동물병원', '08106', '서울특별시 양천구 신정로 312, 뉴프라자 115호 (신정동)', '서울특별시 양천구 신정동 1267 뉴프라자', '02-6958-8666', '314000001020250001', '2025-04-24', NULL, 'https://naver.me/xhzthutt', NULL, '영업시간: 월,화,수,목,금 10:00-19:00
휴게시간 13:00-14:00
토 10:00-16:00
휴게시간 13:00-13:00
매주 일요일 정기휴무
비고: https://blog.naver.com/clover2025
https://www.instagram.com/clover_ah', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(468, 'd144e835-683d-5950-8c26-14acf8286550', '서울', '서울특별시', NULL, '양천구', '목동찬동물의료센터', '07993', '서울특별시 양천구 오목로 285, 1층 (목동)', '서울특별시 양천구 목동 406-293', '0507-1491-8121', '314000001020250002', '2025-06-02', NULL, 'https://naver.me/xwwxpLfY', NULL, '영업시간: 월,화,수,목,금,토 10:00-22:00
일 10:00-19:00
비고: http://www.chanamc.com/
https://pf.kakao.com/_WVKin
https://blog.naver.com/chanamc25
https://www.instagram.com/chan.amc', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(469, '3e689bfa-bd95-5769-88a3-5a412bd117e9', '서울', '서울특별시', NULL, '양천구', '브라이튼안과치과동물병원', '08086', '서울특별시 양천구 신월로 338, 태성빌딩 3층 (신정동)', '서울특별시 양천구 신정동 1026-1', '0507-1389-0064', '314000001020260001', '2026-02-25', NULL, 'https://naver.me/FQuZXqsa', NULL, '영업시간: 월,화,수,목,일 10:00-19:00
휴게시간 13:00-14:00
매주 금,토요일 정기휴무
비고: https://blog.naver.com/brightenvet
https://www.instagram.com/brightenvet', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(470, 'f6263764-8d74-5084-bc90-f86bf2184653', '서울', '서울특별시', NULL, '양천구', '오라고동물병원', '07946', '서울특별시 양천구 공항대로 552 (목동, 대우마이빌 102호)', '서울특별시 양천구 목동 603-2 대우마이빌 102호', '02-2643-7579', '314000001020130005', '2013-07-16', NULL, 'https://naver.me/xs3dXNJT', NULL, '영업시간: 월,화,수,목,금 09:30-19:00(접수마감 18:30)
휴게시간 12:30-13:30
토 09:30-15:00(접수마감 14:30)
매주 일요일 정기휴무
비고: https://blog.naver.com/aurakoah', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(471, 'bd879f30-8421-58a0-8bc5-fb31b2fbc619', '서울', '서울특별시', NULL, '양천구', '대현동물병원', '07973', '서울특별시 양천구 목동중앙본로 100, 101호 (목동)', '서울특별시 양천구 목동 531-13 101호', '02-2651-1855', '314000001020140003', '2014-12-03', NULL, 'https://naver.me/5eUPIXea', NULL, '영업시간: 월,화,수,목,금 09:30-19:00(접수마감 18:00)
휴게시간 12:30-14:00
토 09:30-15:00(접수마감 14:00)
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(472, 'a5a44c9f-f34b-5b12-abeb-bc96e0b63b39', '서울', '서울특별시', NULL, '양천구', '서서울호수동물병원', '07921', '서울특별시 양천구 남부순환로 421, 1층 (신월동)', '서울특별시 양천구 신월동 130-5 1층', '0507-1449-8448', '314000001020140004', '2014-12-19', NULL, 'https://naver.me/x8tLZ56f', NULL, '영업시간: 월,화,수,목,금 10:00-19:00
토 10:00-17:00
휴게시간 12:30-13:30
매주 일요일 정기휴무
비고: https://blog.naver.com/slah8448', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(473, '67036ce6-c48b-5ecf-a835-79d08387f248', '서울', '서울특별시', NULL, '양천구', '파리스동물병원', '07982', '서울특별시 양천구 목동서로 100, 상가동 105, 204호 (목동, 목동신시가지아파트3단지)', '서울특별시 양천구 목동 903 목동신시가지아파트3단지 상가동 105호, 204호', '02-2644-8878', '314000001020150002', '2015-08-24', NULL, 'https://naver.me/xWTqcLd9', NULL, '영업시간: 월,화,수,목,금,토,일 10:00-19:00(접수마감 18:00)
휴게시간 12:00-13:30
비고: https://blog.naver.com/animalhospital
https://www.instagram.com/paris_animal_hospital/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(474, 'b25f6f07-51d7-5eea-b93f-3268c9b76aa5', '서울', '서울특별시', NULL, '양천구', '구름동물병원', '08049', '서울특별시 양천구 신정이펜2로 22, 203호 (신정동, 신정프라자)', '서울특별시 양천구 신정동 1320-2 신정프라자 203호', '02-2694-8275', '314000001020150003', '2015-10-23', NULL, 'https://naver.me/FetV1LUy', NULL, '영업시간: 월,화,목,금 10:00-19:00
토 10:00-16:00
휴게시간 12:00-13:00
매주 수,일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(475, '8f175f8a-dae3-5ca8-8229-359f79a79455', '서울', '서울특별시', NULL, '양천구', '밀리언 동물병원', '08082', '서울특별시 양천구 신월로 320 (신정동)', '서울특별시 양천구 신정동 1028-4', '02-2061-5277', '314000001020160001', '2016-08-29', NULL, 'https://naver.me/5chehWiI', NULL, '영업시간: 월,화,수,목,금 10:10-19:00
토 10:00-16:00
매주 일요일 정기휴무
비고: https://blog.naver.com/million_amc
https://www.instagram.com/million.amc', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(476, '55696bd8-319a-5b18-bb39-e7175f2e0bb7', '서울', '서울특별시', NULL, '강서구', '레오동물병원', '07605', '서울특별시 강서구 양천로 112, 3층 (방화동)', '서울특별시 강서구 방화동 278-31 선샤인', '0507-1318-7942', '315000001020260002', '2026-08-31', NULL, 'https://naver.me/FJbCNcAb', NULL, '영업시간: 월,화,수,금 10:00-19:00(접수마감 18:30)
토 10:00-17:00(접수마감 16:30)
휴게시간 12:00-13:00
매주 목,일요일 정기휴무
비고: https://pf.kakao.com/_utxgyn
https://blog.naver.com/leovet7942
https://www.instagram.com/leoveterinaryclinic/
https://www.facebook.com/Leovet7942/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(477, '9f11a5cf-c6bb-5be2-8594-0f45cb96c4a0', '서울', '서울특별시', NULL, '강서구', '고려종합동물병원', '07526', '서울특별시 강서구 양천로57길 10-20, 102호 (가양동, 이스타빌Ⅰ)', '서울특별시 강서구 가양동 1480-5', '0507-1436-8206', '315000001020160004', '2016-06-17', NULL, 'https://naver.me/IGJynJHC', NULL, '영업시간: 월,화,수,목,금 09:30-19:00(접수마감 17:00)
토 09:30-17:00(접수마감 15:00)
휴게시간 12:00-13:30
매주 일요일 정기휴무
비고: https://blog.naver.com/koreavet1', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(478, '2621fc96-47c1-5c74-8635-d43415190ff5', '서울', '서울특별시', NULL, '강서구', '마곡나무동물병원', '07629', '서울특별시 강서구 마곡중앙1로 72, 1014동 103호 (마곡동, 마곡엠밸리10단지)', '서울특별시 강서구 마곡동 747 1014동 103호', '0507-1427-7515', '315000001020170001', '2017-03-06', NULL, 'https://naver.me/5WOtZNl6', NULL, '영업시간: 월,화,수,목,금,토,일 10:00-22:00(접수마감 21:30)
추가 전화번호: 02-2661-7515
비고: https://blog.naver.com/mnamuamc', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(479, 'da6de366-b443-5bd8-9238-0ab906c5eefd', '서울', '서울특별시', NULL, '강서구', '올스타동물의료센터', '07762', '서울특별시 강서구 가로공원로 198, 1층 (화곡동, 청파빌딩)', '서울특별시 강서구 화곡동 371-32', '0507-1413-7594', '315000001020170003', '2017-09-08', NULL, 'https://naver.me/xExynJRg', NULL, '영업시간: 월,화,수,목,금 10:00-19:00(접수마감 18:30)
휴게시간 13:00-14:00
토 10:00-15:00(접수마감 14:30)
매주 일요일 정기휴무
비고: https://www.allstaramc.kr/
https://blog.naver.com/bsbmil
https://www.instagram.com/allstaramc', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(480, '42c413f1-81b2-5ca7-bcb4-d7fbe7652716', '서울', '서울특별시', NULL, '강서구', '하트온동물병원', '07785', '서울특별시 강서구 곰달래로 260, 피앤와이빌딩 1층 3호 (화곡동)', '서울특별시 강서구 화곡동 796-1 피앤와이빌딩 3호', '0507-1303-5975', '315000001020170004', '2017-12-20', NULL, 'https://naver.me/5BcqJY2q', NULL, '영업시간: 월,수,금 14:00-22:00(접수마감 21:30)
화,목 10:00-18:00(접수마감 17:30)
휴게시간 13:00-14:00
토 10:00-15:00(접수마감 14:30)
매주 일요일 정기휴무
비고: https://www.instagram.com/hearton_animalhospital', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(481, 'a268f2d4-2e29-5a8f-9a2b-fae60f815e1a', '서울', '서울특별시', NULL, '강서구', '서서울동물병원', '07554', '서울특별시 강서구 양천로 674, 1층 (염창동)', '서울특별시 강서구 염창동 265-23 1층', '02-3662-8661', '315000001020180002', '2018-03-14', NULL, 'https://naver.me/xRhEihmm', NULL, '영업시간: 월,화,수,목,금 09:00-19:00(접수마감 18:30)
휴게시간 13:00-14:00
토 09:00-13:00(접수마감 12:30)
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(482, 'e65a0c7b-3b29-5f4b-ad62-0d34660699eb', '서울', '서울특별시', NULL, '강서구', '푸른들 동물병원', '07543', '서울특별시 강서구 양천로 663-1, 1층 (염창동)', '서울특별시 강서구 염창동 246-11', '02-2699-1222', '315000001020190001', '2019-01-02', NULL, 'https://naver.me/5r9NFIeF', NULL, '영업시간: 월,화,수,목,금 10:00-18:30
토 09:00-14:00
휴게시간 12:00-13:00
매주 일요일 정기휴무
추가 전화번호: 010-9809-3917
비고: https://blog.naver.com/chevara77
https://www.instagram.com/puleundeul_23', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(483, '92cf0f15-054e-540c-a967-7c67a5df675d', '서울', '서울특별시', NULL, '강서구', '참동물병원', '07798', '서울특별시 강서구 마곡서로 133, 712동 102-1호 (마곡동, 마곡엠밸리7단지)', '서울특별시 강서구 마곡동 743-4 마곡엠밸리7단지', '02-2666-7990', '315000001020190002', '2019-05-14', NULL, 'https://naver.me/GvcQ8EGn', NULL, '영업시간: 월,화,수,목,금 10:00-19:45(접수마감 19:30)
토 10:00-17:15(접수마감 17:00)
휴게시간 12:30-13:30
매주 일요일 정기휴무
비고: https://blog.naver.com/charmah', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(484, 'd78facaf-9eba-5079-b1f4-a39338436433', '서울', '서울특별시', NULL, '강서구', '마곡M동물의료센터', '07605', '서울특별시 강서구 방화대로33길 3, 1~2층 (방화동)', '서울특별시 강서구 방화동 245-31', '02-2662-7515', '315000001020200001', '2020-01-21', NULL, 'https://naver.me/xQeWxhjm', NULL, '영업시간: 월,화,수,목,금,토,일 00:00-24:00
휴게시간 13:00-14:00
비고: https://pf.kakao.com/_CtBxan
https://blog.naver.com/mgmamc21
https://www.instagram.com/mgmamc21
https://www.instagram.com/junw0n_lee/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(485, '01913877-dbc1-5094-8efc-63522eaf8f20', '서울', '서울특별시', NULL, '강서구', '모모동물병원', '07807', '서울특별시 강서구 마곡중앙1로 20, 205호 (마곡동)', '서울특별시 강서구 마곡동 798-14 205호', '0507-1316-7975', '315000001020200002', '2020-03-25', NULL, 'https://naver.me/GKUJax6v', NULL, '영업시간: 월,화,목 10:00-19:30
금 10:00-17:30
토 10:00-18:30
휴게시간 13:00-14:00
매주 수,일요일 정기휴무
추가 전화번호: 02-2662-7975
비고: https://momoamc.notion.site/
https://pf.kakao.com/_xhixcCb
https://link.inpock.co.kr/momoamc
https://blog.naver.com/momoamc7975
https://www.instagram.com/momo_animal_hospital
https://youtube.com/@animal_doctor?si=WicE9Nw8ykorHw1g', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(486, '6c85a45a-eedb-5c5e-af99-648df871b9f3', '서울', '서울특별시', NULL, '강서구', '차지우동물병원', '07583', '서울특별시 강서구 강서로62길 10, 한울빌딩 1층 (등촌동)', '서울특별시 강서구 등촌동 680 한울빌딩', '02-2235-1533', '315000001020200003', '2020-06-16', NULL, 'https://naver.me/FJbXzgvP', NULL, '영업시간: 월,화,목,금 10:00-16:00
휴게시간 13:00-14:00
수,토 10:00-13:00
매주 일요일 정기휴무
비고: https://blog.naver.com/cjwah
https://youtube.com/@hoseochajiwoo?si=iqFvuA_tmDa0yvAf', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(487, 'c03273bd-9003-59e0-b940-eced4df68ed5', '서울', '서울특별시', NULL, '강서구', '우장산동물의료센터', '07680', '서울특별시 강서구 강서로 282, 1층 (내발산동)', '서울특별시 강서구 내발산동 702-16', '0507-1476-8277', '315000001020210003', '2021-07-06', NULL, 'https://naver.me/5S9QZrON', NULL, '영업시간: 월,화,수,목,금 10:00-20:00(접수마감 19:30)
토,일 10:00-19:00(접수마감 18:30)
휴게시간 13:00-14:00
추가 전화번호: 02-2664-8275
비고: https://blog.naver.com/click2501
https://www.instagram.com/ujsamc', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(488, 'a1b168ba-ed4a-593b-a5b2-8c28e1ca104b', '서울', '서울특별시', NULL, '강서구', '24시 연 동물의료센터', '07700', '서울특별시 강서구 화곡로 191, 남서울수영장 1층 (화곡동)', '서울특별시 강서구 화곡동 1060-30 남서울수영장', '0507-1326-7553', '315000001020220001', '2022-06-09', NULL, 'https://naver.me/xBwJXIZo', NULL, '영업시간: 월,화,수,목,금,토,일 00:00-24:00
추가 전화번호: 02-2665-7553
비고: https://www.yeonamc.com/
https://pf.kakao.com/_ZJgYb
https://blog.naver.com/24_yeon
https://www.instagram.com/24yeonamc', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(489, '01ce7457-b706-5c03-aa08-efbd4566f488', '서울', '서울특별시', NULL, '강서구', '나음동물의료센터', '07698', '서울특별시 강서구 강서로 206(화곡동)', '서울특별시 강서구 화곡동 1026-12', '0507-1432-0042', '315000001020220002', '2022-12-21', NULL, 'https://naver.me/GoDXrwaS', NULL, '영업시간: 월,화,수,금 10:00-21:00
토,일 10:00-19:00
휴게시간 13:00-14:00
매주 목요일 정기휴무
비고: https://blog.naver.com/naumanimal', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(490, 'dbabe9e9-e2a0-5d88-be26-efac8ebe66f5', '서울', '서울특별시', NULL, '강서구', '24시율동물의료센터', '07806', '서울특별시 강서구 공항대로 228, 2층 201,202,203,211,212호 (마곡동)', '서울특별시 강서구 마곡동 800-5', '0507-1400-5611', '315000001020230001', '2023-05-30', NULL, 'https://naver.me/FzSi9v6P', NULL, '영업시간: 월,화,수,목,금,토,일 00:00-24:00
휴게시간 13:00-14:00
비고: https://pf.kakao.com/_zlEpxj
https://blog.naver.com/yulamc_
https://www.instagram.com/yulamc.official', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(491, 'f39556e1-0a30-5d3e-b628-1d3e539bc2d9', '서울', '서울특별시', NULL, '강서구', '보타닉동물병원', '07529', '서울특별시 강서구 강서로 506, 가양골프장 A동 102,103호 (가양동)', '서울특별시 강서구 가양동 1458 가양골프장', '02-6952-3676', '315000001020230002', '2023-07-27', NULL, 'https://naver.me/GfCeQkug', NULL, '영업시간: 월,화,목,금 10:00-20:00(접수마감 19:30)
토 10:00-18:00(접수마감 17:30)
휴게시간 12:45-14:00
일 10:00-13:50(접수마감 13:20)
매주 수요일 정기휴무
비고: https://botanicah.imweb.me/
https://pf.kakao.com/_JmbZG
https://blog.naver.com/botanic_ah
https://www.instagram.com/botanic_ah/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(492, 'e07d099f-1bff-5381-8ce6-5451f38bcb8d', '서울', '서울특별시', NULL, '강서구', '웰니스동물병원', '07567', '서울특별시 강서구 화곡로 398, 홈플러스강서점앤본사사옥 4층 (등촌동)', '서울특별시 강서구 등촌동 639-11 홈플러스강서점앤본사사옥', '02-3663-6575', '315000001020230003', '2023-08-17', NULL, 'https://naver.me/xHg0IwPR', NULL, '영업시간: 월,화,수,목,금 10:00-19:00(접수마감 18:30)
토 10:00-17:00(접수마감 16:30)
휴게시간 12:30-13:30
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(493, '97b451a8-599f-5723-b1d8-b4dc79871cf1', '서울', '서울특별시', NULL, '강서구', '본외과동물의료센터', '07600', '서울특별시 강서구 공항대로 103, 제판매시설2동 2층 202,203호 (마곡동, 마곡 엠밸리 9단지)', '서울특별시 강서구 마곡동 744 마곡 엠밸리 9단지', '02-6091-0066', '315000001020250001', '2025-01-02', NULL, 'https://naver.me/GL8ixKFu', NULL, '영업시간: 월,화,금,토,일 10:00-19:30(접수마감 12:30, 19:00)
휴게시간 13:00-14:00
매주 수,목요일 정기휴무
비고: http://bonesamc.com/
https://pf.kakao.com/_diIun
https://blog.naver.com/bonesamc
https://www.instagram.com/bonesamc_official/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(494, 'cd34b774-18fe-549d-99ba-57a20febc25d', '서울', '서울특별시', NULL, '강서구', '동물병원숲', '07598', '서울특별시 강서구 마곡서1로 132, 상가동 101호 (마곡동, 마곡엠밸리3단지)', '서울특별시 강서구 마곡동 736 마곡엠밸리3단지', '02-6954-7533', '315000001020250002', '2025-07-01', NULL, 'https://naver.me/xI182ais', NULL, '영업시간: 월,화,수,목,금 10:00-20:00(접수마감 19:30)
토 10:00-18:00(접수마감 17:30)
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://blog.naver.com/ah_forest
https://www.instagram.com/a.h_forest', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(495, '2de96b9d-75bf-50a4-be8e-0e2fde80da87', '서울', '서울특별시', NULL, '강서구', '마곡준동물병원', '07635', '서울특별시 강서구 수명로 82, 발산로얄타워 202호 (내발산동)', '서울특별시 강서구 내발산동 750 발산로얄타워', '02-2666-2611', '315000001020250003', '2025-12-26', NULL, 'https://naver.me/5XJtOLv6', NULL, '영업시간: 월,화,수,금 10:00-19:30(접수마감 19:00)
토 10:00-18:00(접수마감 17:30)
휴게시간 12:00-13:00
매주 목,일요일 정기휴무
비고: https://blog.naver.com/mgjoon_ah', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(496, 'a6719e8f-50ee-5fea-b417-d54cf717c573', '서울', '서울특별시', NULL, '강서구', '강서늘봄동물병원', '07687', '서울특별시 강서구 화곡로 277, 경일빌딩 1층 (화곡동)', '서울특별시 강서구 화곡동 986-16 경일빌딩', '02-6951-1575', '315000001020260001', '2026-04-10', NULL, 'https://naver.me/xdMnKgPU', NULL, '영업시간: 월,화,수,목,금,토,일 10:00-20:00(접수마감 19:30)
휴게시간 13:00-14:00
비고: https://blog.naver.com/neulbomah
https://www.instagram.com/neulbomah', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(497, 'efcf4001-4d4a-576b-ad52-f8767441d2d9', '서울', '서울특별시', NULL, '강서구', '시온동물병원', '07677', '서울특별시 강서구 까치산로 74 (화곡동)', '서울특별시 강서구 화곡동 46-236', '02-2692-9290', '315000001019950001', '1995-05-27', NULL, 'https://naver.me/xDJyEEU3', NULL, NULL, NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(498, '755f3d2b-1c3f-599c-8953-fdd0db30f106', '서울', '서울특별시', NULL, '강서구', '스카이동물병원', '07604', '서울특별시 강서구 양천로 72 (방화동, 해성빌딩)', '서울특별시 강서구 방화동 569-12', '02-2666-5667', '315000001020000001', '2000-06-20', NULL, 'https://naver.me/Gn0Bnxkd', NULL, '영업시간: 월,화,수,목,금 10:00-19:00
휴게시간 13:00-14:00
토 10:00-16:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(499, 'a38c852f-61d5-5ddf-abe1-33780ac58b2c', '서울', '서울특별시', NULL, '강서구', '용봉동물병원', '07769', '서울특별시 강서구 강서로17길 20 (화곡동, 용봉동물병원)', '서울특별시 강서구 화곡동 349-23 21통2반', NULL, '315000001020020001', '2002-12-05', NULL, 'https://naver.me/5gFBnjJx', NULL, NULL, NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(500, '91cac10e-7add-55af-bf90-8cb20750826d', '서울', '서울특별시', NULL, '강서구', '황하동물병원', '07607', '서울특별시 강서구 금낭화로 52 (방화동, 세성빌딩)', '서울특별시 강서구 방화동 594-36', '02-2664-7773', '315000001020020003', '2002-12-05', NULL, 'https://naver.me/xjgSQl7P', NULL, '영업시간: 월,화,수,목,금 09:30-20:00
토 09:30-19:00
휴게시간 13:00-14:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now);

INSERT INTO `_hospital_seoul_seed_1113` (`id`, `uuid`, `region`, `si`, `gun`, `gu`, `name`, `zip_code`, `road_address`, `lot_address`, `tel`, `mgmt_no`, `licensed_at`, `business_no`, `homepage_url`, `logo_url`, `remark`, `latitude`, `longitude`, `geohash`, `created_at`, `updated_at`) VALUES
(501, 'c9354822-6b33-54d5-a374-bcc0046b302d', '서울', '서울특별시', NULL, '강서구', '박동물병원', '07632', '서울특별시 강서구 강서로 333, 104호 105호 (내발산동)', '서울특별시 강서구 내발산동 655-12', '02-3665-5982', '315000001020020007', '2002-12-05', NULL, 'https://naver.me/5YFHGf2o', NULL, '영업시간: 월,화,수,금 10:00-18:30
토 10:00-17:00
매주 목,일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(502, '6dd05235-8589-5070-b9a3-f4c6bdbece5d', '서울', '서울특별시', NULL, '강서구', '고득영 동물병원', '07749', '서울특별시 강서구 곰달래로 199 (화곡동, 고득영동물병원)', '서울특별시 강서구 화곡동 861-8', '02-2608-0973', '315000001020020008', '2002-12-05', NULL, 'https://naver.me/FO9HLY2g', NULL, '영업시간: 월,화,수,목,금 09:00-19:00
토 09:00-13:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(503, 'ddfdd1bd-5ffd-550e-b08b-4b809ef29ce6', '서울', '서울특별시', NULL, '강서구', '우장동물병원', '07714', '서울특별시 강서구 화곡로 143 (화곡동, 충효빌딩)', '서울특별시 강서구 화곡동 1066-10', '02-2602-7582', '315000001020020009', '2002-12-05', NULL, 'https://naver.me/52RSEKHL', NULL, NULL, NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(504, '96369e1a-e2a6-5f58-8a8c-a17cdc374e09', '서울', '서울특별시', NULL, '강서구', '강서동물종합병원', '07771', '서울특별시 강서구 곰달래로15길 46 (화곡동, 강서동물병원)', '서울특별시 강서구 화곡동 421-23', '02-2691-5900', '315000001020020011', '2002-12-05', NULL, 'https://naver.me/5Rhu3Kd1', NULL, '영업시간: 월,화,수,목,금 10:00-18:00(접수마감 17:30)
토 10:00-17:00(접수마감 16:30)
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://blog.naver.com/kangseoah', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(505, '2a1d5d7d-4372-565b-bc89-f0a0baa50cc0', '서울', '서울특별시', NULL, '강서구', '미래동물병원', '07774', '서울특별시 강서구 강서로 45 (화곡동, 미래동물병원)', '서울특별시 강서구 화곡동 343-51', '02-2608-0234', '315000001020020013', '2002-12-05', NULL, 'https://naver.me/FlZnu2tg', NULL, NULL, NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(506, 'ac9b39d8-43ed-5773-b8ab-28887b83c687', '서울', '서울특별시', NULL, '강서구', '염창제일동물병원', '07544', '서울특별시 강서구 양천로 651, 1층 (염창동)', '서울특별시 강서구 염창동 244-26', '0507-1375-7592', '315000001020020014', '2002-12-05', NULL, 'https://naver.me/FsRs4R9L', NULL, '영업시간: 월,수,목 10:00-19:00(접수마감 18:55)
휴게시간 12:00-13:00
화 16:30-19:00
금 13:00-19:00
토 10:00-17:00(접수마감 16:55)
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(507, '64b7fd60-b848-5494-8bb0-15a416e465d2', '서울', '서울특별시', NULL, '강서구', '24시서울플러스종합동물병원', '07741', '서울특별시 강서구 등촌로 55, 신진통상빌딩 (화곡동)', '서울특별시 강서구 화곡동 772-71 신진통상빌딩', '02-2652-7515', '315000001020020019', '2002-12-13', NULL, 'https://naver.me/Gj6XpZjj', NULL, NULL, NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(508, '8f7ef0f1-b7c3-58da-972c-807d404647c6', '서울', '서울특별시', NULL, '강서구', '해맑은동물병원', '07526', '서울특별시 강서구 양천로57길 10-20 (가양동, 이스타빌Ⅰ)', '서울특별시 강서구 가양동 1480-5 10통7반 이스타빌1 502호', '0507-1400-7584', '315000001020030004', '2003-01-15', NULL, 'https://naver.me/Gct63vuu', NULL, '영업시간: 월,화,수,목,금 10:00-19:30
토 10:00-18:00
매주 일요일 정기휴무
추가 전화번호: 02-3663-7584
비고: https://blog.naver.com/kmmmkss
instagram.com/haemaleun2007/?igshid=YmMyMTA2M2Y=', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(509, 'fce5691e-68a8-584a-9a0c-f2f1eed55884', '서울', '서울특별시', NULL, '강서구', '대한동물병원', '07696', '서울특별시 강서구 화곡로 205 (화곡동, 대한동물병원)', '서울특별시 강서구 화곡동 1059-51', '0507-1407-4821', '315000001020030005', '2008-06-04', NULL, 'https://naver.me/xFLAW3O9', NULL, '영업시간: 월,화,수,목,금 10:30-17:00
토 10:30-15:00
매주 일요일 정기휴무
비고: https://blog.naver.com/vetnow', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(510, '6b479425-5ed0-5c85-ac6e-6ab1aba74434', '서울', '서울특별시', NULL, '강서구', '24시아프리카동물메디컬센터', '07590', '서울특별시 강서구 공항대로 335 (등촌동, 경왕빌딩)', '서울특별시 강서구 등촌동 664-1', '02-3663-7975', '315000001020040003', '2004-02-25', NULL, 'https://naver.me/5oEKoUPS', NULL, '영업시간: 월,화,수,목,금,토,일 00:00-24:00
휴게시간 13:00-13:30
비고: https://pf.kakao.com/_ergbd
https://blog.naver.com/africaamc
https://www.instagram.com/24africaamc_official', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(511, '8f2f1ae1-a391-5eb7-9815-bc168061d765', '서울', '서울특별시', NULL, '강서구', '세인트동물병원', '07760', '서울특별시 강서구 강서로 36 (화곡동)', '서울특별시 강서구 화곡동 342-57', '0503-7749-6020', '315000001020060001', '2006-03-07', NULL, 'https://naver.me/xk1v5F1k', NULL, '영업시간: 월,화,수,목,금 09:30-19:00
토 09:30-17:00
휴게시간 13:00-14:00
매주 일요일 정기휴무
추가 전화번호: 02-2695-0072~3
비고: https://blog.naver.com/drsaint06
https://www.instagram.com/saint_animal_hospital', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(512, 'ab009785-dacf-5c97-a959-248ea2d45e95', '서울', '서울특별시', NULL, '강서구', '굿모닝동물병원', '07511', '서울특별시 강서구 방화대로47가길 7 (방화동, 방화샤르망1오피스텔)', '서울특별시 강서구 방화3동 830-3', '02-2665-8256', '315000001020070002', '2007-12-11', NULL, 'https://naver.me/5pwAKrAi', NULL, '영업시간: 월,화,수,목,금 10:00-19:30
토 10:00-18:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(513, '79a6d51b-11e4-5d24-9c95-cf3156f9776b', '서울', '서울특별시', NULL, '강서구', '다나동물병원', '07691', '서울특별시 강서구 강서로 254 (화곡동, 우장산아이파크이편한세상)', '서울특별시 강서구 화곡동 1159-1', '02-2690-1060', '315000001020080001', '2008-01-10', NULL, 'https://naver.me/FLy7p02Y', NULL, '영업시간: 월,화,수,목,금 10:00-19:30
토 10:00-17:00
휴게시간 12:30-14:00
매주 일요일 정기휴무
비고: https://blog.naver.com/dana2008', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(514, '8e298ab7-7ee0-5de2-8358-c3c500bedf71', '서울', '서울특별시', NULL, '강서구', '파스텔동물병원', '07718', '서울특별시 강서구 화곡로 112, 1층 (화곡동)', '서울특별시 강서구 화곡동 1070-1', '02-2693-0075', '315000001020100001', '2010-03-17', NULL, 'https://naver.me/IMymFIf3', NULL, '영업시간: 월,화,수,목,금 10:10-18:00
토 10:10-14:00
휴게시간 12:00-13:00
매주 일요일 정기휴무
비고: https://blog.naver.com/pastelclinic', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(515, '62fe26ac-b698-515e-9385-790cdf52487f', '서울', '서울특별시', NULL, '강서구', '오즈동물병원', '07639', '서울특별시 강서구 강서로45길 28 (내발산동)', '서울특별시 강서구 내발산동 722-15', '02-2697-0052', '315000001020100003', '2010-05-12', NULL, 'https://naver.me/5net9mxC', NULL, NULL, NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(516, '8c0c6492-8f8f-5d52-8ac8-ecae6e7a70a3', '서울', '서울특별시', NULL, '강서구', '땅콩동물병원', '07631', '서울특별시 강서구 공항대로 190, 푸리마타워 219호 (마곡동)', '서울특별시 강서구 마곡동 799-2 푸리마타워', '02-3665-7588', '315000001020100004', '2010-08-16', NULL, 'https://naver.me/IMyHIK1q', NULL, '영업시간: 월,화,수,목,금,토,일 08:00-18:00
비고: https://blog.naver.com/ddang-kong7588', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(517, 'a835fae0-3b14-5ebc-a647-e1c6838bdd43', '서울', '서울특별시', NULL, '강서구', '닥터애니랩동물병원', '07573', '서울특별시 강서구 양천로 424, 1층 126호 (등촌동)', '서울특별시 강서구 등촌동 14-7 가양역 데시앙플렉스 지식산업센터', '02-3665-1838', '315000001020110001', '2011-01-18', NULL, 'https://naver.me/x52cG54z', NULL, '영업시간: 월,화,수,금,토 11:00-19:00
휴게시간 13:00-14:00
매주 목,일요일 정기휴무
비고: https://dranylap.com/
https://blog.naver.com/coolpetah', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(518, '76549961-ab23-5bc1-ab77-9dea075904ae', '서울', '서울특별시', NULL, '강서구', '스마일동물병원', '07635', '서울특별시 강서구 수명로 74 (내발산동, 발산시티타워)', '서울특별시 강서구 내발산동 750-5', '02-2667-5666', '315000001020110002', '2011-06-07', NULL, 'https://naver.me/5YFc9Ff1', NULL, '영업시간: 월,화,수,목,금 10:00-19:00
토 10:00-18:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(519, 'ad487bce-9efb-5320-8c09-15ffaefa95b3', '서울', '서울특별시', NULL, '강서구', '안박동물병원', '07548', '서울특별시 강서구 양천로 510, 1층 101-1호 (등촌동, 현대프린스텔빌딩)', '서울특별시 강서구 등촌동 628-13 101-1호', '02-3664-7511', '315000001020130001', '2013-01-03', NULL, 'https://naver.me/59vqRSzj', NULL, '영업시간: 월,화,수,목,금,토 10:00-18:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(520, '13cc177c-5ec5-50fd-ae78-97caa61153d9', '서울', '서울특별시', NULL, '강서구', '세명동물병원', '07769', '서울특별시 강서구 강서로17길 52 (화곡동, 화곡면옥)', '서울특별시 강서구 화곡동 353-95', '0507-1375-3584', '315000001020130003', '2013-03-27', NULL, 'https://naver.me/5LHczozT', NULL, '영업시간: 월,화,수,목,금 09:30-20:00(접수마감 19:30)
토 09:30-13:00(접수마감 14:30)
휴게시간 13:00-14:00
매주 일요일 정기휴무
추가 전화번호: 02-2604-3584
비고: http://smanimal.ad-media.kr/
https://blog.naver.com/dayw', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(521, 'cfd14c0b-ac1a-523a-85b2-9bb09deed426', '서울', '서울특별시', NULL, '강서구', '한마음동물병원', '07751', '서울특별시 강서구 강서로18길 17 (화곡동)', '서울특별시 강서구 화곡동 338-21', '02-2692-8275', '315000001020140001', '2014-03-25', NULL, 'https://naver.me/xgNiz3zG', NULL, '영업시간: 월,화,수,목,금 10:00-19:30
토 10:00-16:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(522, '52dc3dab-188c-52d8-a09c-237f6cc3df20', '서울', '서울특별시', NULL, '강서구', '강서YD동물의료센터', '07590', '서울특별시 강서구 화곡로 371 (등촌동)', '서울특별시 강서구 등촌동 658-4', '02-518-7500', '315000001020140004', '2014-12-18', NULL, 'https://naver.me/GbDRumIm', NULL, '영업시간: 월,화,수,목,금,토,일 00:00-24:00
비고: https://ydamc.co.kr/
https://linktr.ee/ydamc7500
https://open.kakao.com/o/sBmk3Jbg
https://blog.naver.com/ydamc
https://www.instagram.com/ydamc', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(523, '2d9269fb-57d9-5c3c-8bdf-6121edc548d9', '서울', '서울특별시', NULL, '강서구', '24시 강서 젠틀리동물의료센터', '07629', '서울특별시 강서구 마곡중앙1로 72, 101호 (마곡동, 마곡엠밸리10단지)', '서울특별시 강서구 마곡동 747 마곡엠밸리10단지 101호', '02-2662-8111', '315000001020150001', '2015-02-09', NULL, 'https://naver.me/xUw1pNhc', NULL, '영업시간: 월,화,수,목,금,토,일 00:00-24:00
휴게시간 13:00-14:00
비고: http://gentleleeamc.co.kr/
https://pf.kakao.com/_VbILT
https://blog.naver.com/fnrkwll
https://www.instagram.com/gentleleeamc/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(524, '9b82534d-3904-5ddc-953b-7f6a46893497', '서울', '서울특별시', NULL, '강서구', '공항동물병원', '07620', '서울특별시 강서구 개화동로27가길 27 (방화동)', '서울특별시 강서구 방화동 619-6', '0507-1485-8520', '315000001020150003', '2015-06-03', NULL, 'https://naver.me/x67rI5nl', NULL, '영업시간: 월,화,수,목,금 11:00-18:00(접수마감 17:50)
휴게시간 12:30-13:30
토 11:00-16:00(접수마감 15:50)
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(525, '5bdf319c-ab5c-534d-9258-ee093a8592c7', '서울', '서울특별시', NULL, '강서구', '송정동물메디컬센터', '07619', '서울특별시 강서구 공항대로 39 (공항동)', '서울특별시 강서구 공항동 28-10', '02-2661-0530', '315000001020150005', '2015-08-04', NULL, 'https://naver.me/5134MKDF', NULL, '영업시간: 월,화,수,목,금 10:00-22:00
토 10:00-21:30
일 13:00-18:00
비고: https://blog.naver.com/petlove0530', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(526, 'dd0df0be-7781-5fdf-b26e-4d535dc3dcdc', '서울', '서울특별시', NULL, '구로구', '24시 메리트원 동물의료센터', '08234', '서울특별시 구로구 고척로 156, 2,3층 (고척동)', '서울특별시 구로구 고척동 265-7', '0507-1425-1925', '316000001020240001', '2024-04-02', NULL, 'https://naver.me/x67u2bsS', NULL, '영업시간: 월,화,수,목,금,토,일 00:00-24:00
비고: http://24merit1amc.com/landing.php
https://pf.kakao.com/_nMxbXn
https://blog.naver.com/24merit1
https://www.instagram.com/meritone_amc/?next=%2F', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(527, '909e8063-ae11-5d6f-acfe-9e5a1dbc68cc', '서울', '서울특별시', NULL, '구로구', '오류동물병원', '08270', '서울특별시 구로구 경인로 236, 예성라온팰리스 103동 101호 (오류동)', '서울특별시 구로구 오류동 33-1 예성라온팰리스 103동 101호', '02-2612-3232', '316000001019830001', '1983-10-10', NULL, 'https://naver.me/G65vNUpV', NULL, '영업시간: 월,화,목,금 10:00-18:00
토 10:00-17:00
휴게시간 13:00-14:00
매주 수,일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(528, 'b166cc92-461d-51be-a286-1b0dc56df719', '서울', '서울특별시', NULL, '구로구', '사랑동물병원', '08369', '서울특별시 구로구 도림로 98 (구로동)', '서울특별시 구로구 구로동 152-6', '02-851-1368', '316000001019930001', '1993-12-20', NULL, 'https://naver.me/xucXyPdR', NULL, '영업시간: 월,화,목,금 09:30-19:00
수 09:30-13:00
토 09:30-16:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(529, 'c89d30a5-e8c6-55da-b5a7-3d755dc8917f', '서울', '서울특별시', NULL, '구로구', '개명동물병원', '08332', '서울특별시 구로구 개봉로 50 (개봉동)', '서울특별시 구로구 개봉동 403-138', '0507-1400-0894', '316000001019930002', '1993-03-19', NULL, 'https://naver.me/GkRd5kDT', NULL, '영업시간: 월,화,수,목,금 10:00-20:00(접수마감 19:30)
휴게시간 13:00-14:30
토 10:00-16:00(접수마감 15:30)
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(530, '25e1022b-38bc-5c1f-a421-96bfdef45f67', '서울', '서울특별시', NULL, '구로구', '금강종합동물병원', '08271', '서울특별시 구로구 경인로 196 (오류동)', '서울특별시 구로구 오류동 48-1', '0507-1387-8061', '316000001019980001', '1998-11-18', NULL, 'https://naver.me/5LHMTpao', NULL, '영업시간: 월,화,수,목,금 09:30-19:30(접수마감 19:10)
토 09:30-15:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(531, 'fa81f7b3-ea5c-5223-ae65-cfcb0e48c723', '서울', '서울특별시', NULL, '구로구', '라라동물의료원', '08371', '서울특별시 구로구 도림로 72, 1,B1층 (구로동)', '서울특별시 구로구 구로동 309-2 지상1층, 지하1층', '0507-1446-7585', '316000001019990001', '1999-09-06', NULL, 'https://naver.me/5iTd3Og8', NULL, '영업시간: 월,화,수,목,금 10:00-19:00
토,일 09:00-18:00
휴게시간 13:00-14:00
비고: https://pf.kakao.com/_hYuAd
https://blog.naver.com/lalapet
https://www.instagram.com/lalaskindental
https://youtube.com/@dr_lala?si=CM5UGasgrEVQ26ku', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(532, 'b1f55fd3-a94b-5197-9d33-02ebdfdc694c', '서울', '서울특별시', NULL, '구로구', '24시지구촌동물메디컬센터', '08283', '서울특별시 구로구 구로중앙로 107, 하이빌골드타워 A동 B101호 (구로동)', '서울특별시 구로구 구로동 512-2 하이빌골드타워', '0507-1401-7582', '316000001019990002', '1999-12-09', NULL, 'https://naver.me/FJbWR8V0', NULL, '영업시간: 월,화,수,목,금,토,일 00:00-24:00
휴게시간 13:00-14:00, 17:00-18:00
비고: https://blog.naver.com/dr_jiguchon
https://www.instagram.com/jiguchon_24ah
https://youtube.com/channel/UCG8kEJMWTKwzzUANLLFmmNQ?si=ci69ki5pAZO_MaaW', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(533, '1d9e12e4-2c40-507d-a6c2-f728f8505691', '서울', '서울특별시', NULL, '구로구', '케이나인종합동물병원 본점', '08333', '서울특별시 구로구 개봉로 38-1, 광훈빌딩 2층 (개봉동)', '서울특별시 구로구 개봉동 403-144 2층', '0507-1399-3941', '316000001020010002', '2001-05-22', NULL, 'https://naver.me/GeURx7in', NULL, NULL, NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(534, '5bd73376-6d97-5cbf-ba50-7bc8ecc3cd20', '서울', '서울특별시', NULL, '구로구', '신도림동물병원', '152887', NULL, '서울특별시 구로구 신도림동 365-4 신도림1차푸르지오 101동 139호', '02-3439-7992', '316000001020030002', '2003-01-21', NULL, 'https://naver.me/IDFLkygk', NULL, '영업시간: 월,화,수,목,금 10:00-19:00
토 10:00-17:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(535, 'bf770509-017d-58e1-9139-856d7b452b0d', '서울', '서울특별시', NULL, '구로구', '해피동물병원', '08224', '서울특별시 구로구 중앙로 67 (고척동)', '서울특별시 구로구 고척동 50-95', '02-2619-7533', '316000001020040002', '2004-03-16', NULL, 'https://naver.me/GCvoDWp1', NULL, '영업시간: 월,화,수,목,금 10:00-20:30
휴게시간 13:00-14:00
토 10:00-19:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(536, 'f4a871f1-08b6-5212-9666-9ce58cad021d', '서울', '서울특별시', NULL, '구로구', '굿모닝 동물병원', '08274', '서울특별시 구로구 개봉로 121 (개봉동)', '서울특별시 구로구 개봉동 353-15', '02-2060-8673', '316000001020040005', '2004-04-10', NULL, 'https://naver.me/xBwURM2P', NULL, '영업시간: 월,화,수,목,금 10:00-19:00(하절기 20:00)
토 10:00-18:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(537, '6dfb88b5-d9b9-5234-9279-9739562016e6', '서울', '서울특별시', NULL, '구로구', '한샘종합동물병원', '08276', '서울특별시 구로구 경인로40길 25, 상가동 211호 (개봉동, 청실아파트)', '서울특별시 구로구 개봉동 175-8 청실아파트 상가 211호', '02-2681-7585', '316000001020040008', '2004-11-24', NULL, 'https://naver.me/FUhCl2n8', NULL, '영업시간: 월,화,수,목,금 09:30-19:10
토 09:30-18:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(538, '3ff6e0dc-a258-5626-a8b1-21777bc95839', '서울', '서울특별시', NULL, '구로구', '푸른동물병원', '08316', '서울특별시 구로구 구로동로 111-1 (구로동)', '서울특별시 구로구 구로동 722-4', '02-861-0075', '316000001020070001', '2007-06-08', NULL, 'https://naver.me/53laGbQk', NULL, '영업시간: 월,화,수,목,금 10:00-20:00(접수마감 19:30)
토 10:00-17:00
휴게시간 13:00-14:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(539, 'bf408335-8578-5334-ae73-3e38fb813b0d', '서울', '서울특별시', NULL, '구로구', '구로종합동물병원', '08209', '서울특별시 구로구 경인로 638, 101동 101호 (신도림동, 신도림에스케이뷰)', '서울특별시 구로구 신도림동 432-1 신도림에스케이뷰', '02-2631-0085', '316000001020100001', '2010-03-17', NULL, 'https://naver.me/GZZdZOst', NULL, '영업시간: 월,화,목,금,토 10:00-20:00(접수마감 19:30)
수 10:00-18:00(접수마감 17:30)
매주 일요일 정기휴무
비고: https://blog.naver.com/veterlee', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(540, 'c27ccb05-0e13-5c92-89e5-8bb7810d40c3', '서울', '서울특별시', NULL, '구로구', '캥거루동물병원', '08342', '서울특별시 구로구 오류로 55 (오류동)', '서울특별시 구로구 오류동 166-9', '02-2066-2579', '316000001020110002', '2011-04-06', NULL, 'https://naver.me/F5DoHJLr', NULL, '영업시간: 월,화,수,목 10:00-18:30
금,토 10:00-17:00
매주 일요일 정기휴무
비고: https://blog.naver.com/lider21', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(541, '762fa970-6e43-5746-ac6a-bb60377bc849', '서울', '서울특별시', NULL, '구로구', '아이러브펫동물병원 신도림점', '08208', '서울특별시 구로구 경인로 661, 홈플러스 신도림점 지하1층 (신도림동)', '서울특별시 구로구 신도림동 337 홈플러스 신도림점 지하1층', '0507-1364-7533', '316000001020110003', '2011-06-07', NULL, 'https://naver.me/GzEY2GWo', NULL, '영업시간: 화,수,목,금,토,일 11:00-21:00
휴게시간 13:00-14:00
매주 월요일, 매달 2,4번째 일요일 정기휴무
추가 전화번호: 02-3439-7533
비고: https://www.instagram.com/c.jjunu', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(542, 'd6efaac0-311a-5bba-914b-b6cff235d601', '서울', '서울특별시', NULL, '구로구', '벨라동물병원', '08293', '서울특별시 구로구 구로중앙로34길 30, 진명빌딩 (구로동)', '서울특별시 구로구 구로동 501-12 진명빌딩', '02-859-8775', '316000001020120001', '2012-12-11', NULL, 'https://naver.me/G7VurgWU', NULL, '영업시간: 월,화,수,목,금 09:30-19:00(접수마감 18:30)
휴게시간 13:30-14:00
토 09:30-15:00
매주 일요일 정기휴무
추가 전화번호: 010-3307-8775
비고: https://blog.naver.com/prologue/PrologueList.naver?blogId=drdori&parentCategoryNo=1', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(543, 'c0eb51dd-f59a-5209-bbe9-793427351062', '서울', '서울특별시', NULL, '구로구', '안정택동물병원', '08365', '서울특별시 구로구 천왕로 106, 골드프라자 201호 (천왕동)', '서울특별시 구로구 천왕동 279-3 골드프라자 201호', '02-2060-7512', '316000001020140002', '2014-03-03', NULL, 'https://naver.me/5UEqheIJ', NULL, '영업시간: 월,화,수,목,금 10:00-19:30
토 10:00-18:30
휴게시간 12:00-13:00
매주 일요일 정기휴무
비고: https://blog.naver.com/goldplaza201', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(544, 'cfc22fcd-2ae8-571f-99d0-192aaa236ace', '서울', '서울특별시', NULL, '구로구', '24시 명 동물메디컬센터', '08236', '서울특별시 구로구 남부순환로 775 (개봉동, 개봉푸르지오)', '서울특별시 구로구 개봉동 492 개봉푸르지오', '02-2619-5102', '316000001020140004', '2014-08-11', '109-05-84199', 'https://naver.me/xWTwc711', NULL, '영업시간: 월,화,수,목,금,토,일 10:00-19:00
휴게시간 12:00-13:00
비고: https://blog.naver.com/petsong1472', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(545, '096e1dbc-8f74-57c6-a230-74538aa5be6c', '서울', '서울특별시', NULL, '구로구', '365 마음동물병원', '08255', '서울특별시 구로구 오리로 1286, 2층 (궁동)', '서울특별시 구로구 궁동 170-11 2층', '02-2611-5223', '316000001020150002', '2015-12-03', '690-30-00135', 'https://naver.me/GCvjIh4d', NULL, '영업시간: 월,화,수,목,금,토,일 10:00-19:45(접수마감 19:30)
휴게시간 13:00-14:00
비고: https://blog.naver.com/mastervet
https://www.instagram.com/365maeum_ah', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(546, '2c07f3ab-ea50-5d1e-9950-f9952a2b4861', '서울', '서울특별시', NULL, '구로구', '허브동물병원', '08323', '서울특별시 구로구 구일로10길 27, SK허브수 B동 2층 5호 (구로동)', '서울특별시 구로구 구로동 650-4 SK허브수 B동 205호', '02-6734-7500', '316000001020160001', '2016-02-29', NULL, 'https://naver.me/GEXPl9Gv', NULL, '영업시간: 월,화,수,목,금,토,일 10:00-20:0(접수마감 19:30)
휴게시간 12:00-13:00
비고: https://blog.naver.com/hubah/223942895308', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(547, 'ed961524-6a83-5ae0-805a-8d3836610e1a', '서울', '서울특별시', NULL, '구로구', '드림동물병원', '08223', '서울특별시 구로구 중앙로8길 11, 109동 5호 (고척동, 고척 월드메르디앙)', '서울특별시 구로구 고척동 343 고척 월드메르디앙 109동 5호', '02-3666-0204', '316000001020180001', '2018-04-11', NULL, 'https://naver.me/xv3fg3q8', NULL, '영업시간: 월,화,수,목,금 10:00-19:00(접수마감 18:30)
휴게시간 13:00-14:00
토 10:00-15:00(접수마감 14:30)
휴게시간 13:00-13:30
매주 일요일, 매달 마지막주 목요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(548, 'c5d5f940-b016-546e-be04-7ba556f01dd7', '서울', '서울특별시', NULL, '구로구', '다나은동물병원', '08206', '서울특별시 구로구 신도림로 7, 1층 110호 (신도림동)', '서울특별시 구로구 신도림동 400-1 110호', '02-2672-7582', '316000001020200001', '2020-04-20', NULL, 'https://naver.me/5N15ceRM', NULL, '영업시간: 월,화,수,목,금 10:00-19:00(접수마감 18:30)
토 10:00-18:00(접수마감 17:30)
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://blog.naver.com/danaeunah
https://www.instagram.com/danaeunah/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(549, '65c2b31f-5432-588e-831d-bb5462c4ec68', '서울', '서울특별시', NULL, '구로구', '고척 원 동물의료센터', '08227', '서울특별시 구로구 경인로 403, 원메디타운 2층 201호 (고척동)', '서울특별시 구로구 고척동 76-38 원메디타운 201호', '02-856-7582', '316000001020200002', '2020-05-01', NULL, 'https://naver.me/x5GnAwrk', NULL, '영업시간: 월,화,수,목,금 10:00-19:00(접수마감 18:30)
토,일 10:00-17:00(접수마감 16:30)
휴게시간 13:00-14:00
비고: https://blog.naver.com/oneamc
https://www.instagram.com/oneamc_kr', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(550, '34ac7ae0-7bf1-5ddb-8d37-a803c9038a1f', '서울', '서울특별시', NULL, '구로구', '모두동물병원', '08337', '서울특별시 구로구 개봉로19길 11, 208~213호 (개봉동, 세이지움 개봉)', '서울특별시 구로구 개봉동 503 세이지움 개봉', '02-2060-7975', '316000001020200004', '2020-07-28', NULL, 'https://naver.me/FRLv3OoB', NULL, '영업시간: 월,화,수,목,금,토 10:00-20:00(접수마감 12:30, 19:30)
일 10:00-18:00(접수마감 12:30, 17:30)
휴게시간 13:00-14:00
비고: https://blog.naver.com/modooah
https://www.instagram.com/modoo4all/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(551, '9c5436a7-da3f-5b9a-9fa1-d7152bb197b5', '서울', '서울특별시', NULL, '구로구', '항동푸른숲동물병원', '08368', '서울특별시 구로구 항동로3길 4, 와이제이프라자 104, 204호 (항동)', '서울특별시 구로구 항동 242-7', '0507-1372-7593', '316000001020200005', '2020-09-09', '105-22-26006', 'https://naver.me/GXAKNOuF', NULL, '영업시간: 월,화,수,목,금,토 09:30-19:30(접수마감 19:00)
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://blog.naver.com/pvc2088
https://www.instagram.com/prunsoop_ah/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(552, 'c047093f-457d-59b1-89ff-ffde71370c2a', '서울', '서울특별시', NULL, '구로구', '올리브동물병원', '08218', '서울특별시 구로구 중앙로 64, 고척프라자 (고척동)', '서울특별시 구로구 고척동 50-48 고척프라자', '02-2135-5866', '316000001020200006', '2020-12-29', NULL, 'https://naver.me/54LshW3D', NULL, '영업시간: 월,화,수,목,금 10:30-18:00
토 10:30-16:00
휴게시간 12:00-13:00
매주 일요일 정기휴무
비고: https://blog.naver.com/veni1208
https://www.instagram.com/ironhalo_petaesthetic
https://www.instagram.com/all_live5866/
https://youtube.com/@ironhalo_petaesthetic?si=G9yVugou9GtC2Xbg', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(553, '7eedd6da-cac2-54ef-8c7b-d169eedd9d6f', '서울', '서울특별시', NULL, '구로구', '24시 신도림S동물의료센터', '08210', '서울특별시 구로구 경인로 619-3, 201호 (신도림동, 신도림3차푸르지오아파트)', '서울특별시 구로구 신도림동 435-10 신도림3차푸르지오아파트', '02-6949-3575', '316000001020210001', '2021-04-27', NULL, 'https://naver.me/GNW6ujvA', NULL, '영업시간: 월,화,수,목,금,토,일 00:00-24:00
비고: https://ssamc24.com/ebook/
https://blog.naver.com/ssah24
https://blog.ssamc24.com/
https://www.instagram.com/sindorims24/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(554, '5b9f4d77-9a23-5e8e-939b-a4e89474d93d', '서울', '서울특별시', NULL, '구로구', '클로버동물병원', '08368', '서울특별시 구로구 서해안로 2096, 203, 204호 (항동)', '서울특별시 구로구 항동 242-1', '02-2687-7582', '316000001020210002', '2021-09-06', NULL, 'https://naver.me/59vsEVgg', NULL, '영업시간: 월,화,수,목,금 10:00-19:30
토 10:00-18:00
휴게시간 13:00-14:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(555, 'c40fb614-be39-5c61-9957-dcbf3c6909d4', '서울', '서울특별시', NULL, '금천구', '제일종합동물병원', '08573', '서울특별시 금천구 독산로 58 (시흥동)', '서울특별시 금천구 시흥동 837-37', '02-894-3030', '317000001020030001', '2003-07-11', NULL, 'https://naver.me/GFBPzCD7', NULL, NULL, NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(556, '04ac3126-96a9-5e6f-901c-65f0ebf26694', '서울', '서울특별시', NULL, '금천구', '은행나무 종합동물병원', '08642', '서울특별시 금천구 금하로 694 (시흥동)', '서울특별시 금천구 시흥동 909-5', '02-804-0975', '317000001020050002', '2005-05-25', NULL, 'https://naver.me/FafE6RCz', NULL, NULL, NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(557, 'abdad9ca-d33e-598f-9be0-65a31f26011a', '서울', '서울특별시', NULL, '금천구', '조정연동물병원', '08627', '서울특별시 금천구 금하로 679 (시흥동)', '서울특별시 금천구 시흥동 838-33', '02-806-1541', '317000001020070002', '2007-04-05', NULL, 'https://naver.me/GOPm2IgN', NULL, NULL, NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(558, 'f8b1db76-4ba2-59bd-8bad-8a6275c7e08c', '서울', '서울특별시', NULL, '금천구', '그린동물병원', '08557', '서울특별시 금천구 독산로 272 (독산동)', '서울특별시 금천구 독산동 193-31', '02-856-4113', '317000001020070003', '2007-04-05', NULL, 'https://naver.me/5ZJ7FyyX', NULL, NULL, NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(559, '8aa27fe8-e052-5189-a88e-b371a400ac83', '서울', '서울특별시', NULL, '금천구', '금천종합동물병원', '08562', '서울특별시 금천구 독산로 188 (독산동)', '서울특별시 금천구 독산동 378-397', '0507-1406-8085', '317000001020070004', '2007-04-05', NULL, 'https://naver.me/FK5tM0zF', NULL, '영업시간: 월,화,수,목,금 10:00-19:30
토 10:00-18:30
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(560, 'd5da744b-3504-52bc-969d-beb73e700d98', '서울', '서울특별시', NULL, '금천구', '파랑새동물병원', '08623', '서울특별시 금천구 시흥대로 276 (독산동)', '서울특별시 금천구 독산동 1077-31', '0507-1425-2825', '317000001020070005', '2007-04-05', NULL, 'https://naver.me/FsRs43sT', NULL, '영업시간: 월,화,수,목,금 10:00-19:00
토,일 10:00-18:00
휴게시간 13:00-14:00
비고: https://blog.naver.com/vetksy
https://blog.naver.com/dvmksy
https://www.instagram.com/parangse_?igshid=1q8y2ej05oj31', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(561, 'bcc584ac-642c-56e1-951e-148b7112ef34', '서울', '서울특별시', NULL, '금천구', '금나래동물병원', '08608', '서울특별시 금천구 벚꽃로 30, 205동 B127호 (독산동, 금천 롯데캐슬 골드파크 2차)', '서울특별시 금천구 독산동 1150 금천 롯데캐슬 골드파크 2차', '02-809-0075', '317000001020070009', '2007-11-09', NULL, 'https://naver.me/FBe24yYS', NULL, '영업시간: 월,화,수,목,금 10:00-19:30(접수마감 19:15)
휴게시간 13:00-14:00
토 10:00-19:00
매주 일요일 정기휴무
비고: https://blog.naver.com/vetgate', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(562, 'a9e900ab-5914-58be-a00e-af8767556e4e', '서울', '서울특별시', NULL, '금천구', '노아동물병원', '08656', '서울특별시 금천구 금하로 745 (시흥동)', '서울특별시 금천구 시흥동 262-6', '02-805-4758', '317000001020080001', '2008-10-17', NULL, 'https://naver.me/GV2JxEDB', NULL, NULL, NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(563, '0dd64dbb-5bad-5c8f-b917-01d41b21b709', '서울', '서울특별시', NULL, '금천구', '쿨펫동물병원 빅마켓금천점', '08524', '서울특별시 금천구 두산로 71 (독산동, 롯데빅마켓 3층)', '서울특별시 금천구 독산동 295-10', '02-861-2000', '317000001020120002', '2012-06-22', NULL, 'https://naver.me/FUhgX5v1', NULL, '영업시간: 월,화,수,목,금,토,일 10:00-20:00
매달 2,4번째 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(564, '16216930-0559-5dc3-84b1-51c4956439e9', '서울', '서울특별시', NULL, '금천구', '24시 우리동물메디컬센터', '08547', '서울특별시 금천구 남부순환로 1386 (독산동)', '서울특별시 금천구 독산동 950-3', '02-853-7582', '317000001020130001', '2013-11-27', NULL, 'https://naver.me/5A3NVk3h', NULL, '영업시간: 월,화,수,목,금,토,일 00:00-24:00
비고: https://blog.naver.com/gcwoori
https://blog.naver.com/wramc
https://www.instagram.com/24h_wramc/
https://youtube.com/channel/UCjyhrKgmUc0wy9usmk5KpdQ?si=7MLbXx4zyk2BgLuu', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(565, '1f8fa524-f963-5a4c-8175-007ec44ac146', '서울', '서울특별시', NULL, '금천구', '온 동물병원', '08581', '서울특별시 금천구 독산로 225, 1층 (독산동)', '서울특별시 금천구 독산동 1023-14', '02-868-8275', '317000001020160001', '2016-06-08', '183-08-00354', 'https://naver.me/IItLBoUn', NULL, '영업시간: 월,화,수,목,금 09:40-19:30(접수마감 18:30)
토 09:40-19:00(접수마감 18:00)
휴게시간 12:30-13:30
매주 일요일 정기휴무
비고: https://blog.naver.com/onah2016', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(566, '2581c4ce-ebb7-5416-b45e-b869b7abab45', '서울', '서울특별시', NULL, '금천구', '조아동물병원', '08600', '서울특별시 금천구 금하로1라길 35, 1층 (독산동)', '서울특별시 금천구 독산동 1102-5', '02-807-1616', '317000001020160002', '2016-06-30', NULL, 'https://naver.me/IMyFGSoR', NULL, '영업시간: 월,수,금 13:00-19:00
화,목 09:30-19:00
토 09:30-17:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(567, '1962fb3b-a5db-583e-9aee-ade49cb77b21', '서울', '서울특별시', NULL, '금천구', '24시 글로리 동물병원', '08531', '서울특별시 금천구 시흥대로 483 (독산동)', '서울특별시 금천구 독산동 145-13', '0507-1431-8576', '317000001020170001', '2017-03-27', NULL, 'https://naver.me/GTnqrcgR', NULL, '영업시간: 월,화,수,목,금,토,일 00:00-24:00
휴게시간 13:00-14:00
비고: https://blog.naver.com/gloryamc
https://www.instagram.com/glory.vet', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(568, '2a16e522-f8a3-5826-b9c7-8f2b22827655', '서울', '서울특별시', NULL, '금천구', '금천 24시 K동물의료센터', '08614', '서울특별시 금천구 시흥대로 251 (시흥동, 도일산호시티빌)', '서울특별시 금천구 시흥동 999-1', '0507-1415-2475', '317000001020170002', '2017-03-28', NULL, 'https://naver.me/5MVzMAfu', NULL, '영업시간: 월,화,수,목,금,토,일 00:00-24:00
비고: https://pf.kakao.com/_EdxomT
https://www.instagram.com/k_vet_clinic', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(569, 'a3ff78ca-ff4c-5908-a6d1-3905bcc7b75c', '서울', '서울특별시', NULL, '금천구', '더조은동물의료센터', '08631', '서울특별시 금천구 시흥대로 172, 서우빌딩 (시흥동)', '서울특별시 금천구 시흥동 904-6 서우빌딩', '0507-1438-2811', '317000001020180001', '2018-04-10', NULL, 'https://naver.me/Gctp8LaR', NULL, '영업시간: 월,화,수,목,금,토 09:30-21:30
휴게시간 12:30-13:30, 17:00-18:00
일 10:00-20:00
휴게시간 12:30-13:30
비고: https://blog.naver.com/thejoeunamc
https://www.instagram.com/thejoeunamc', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(570, 'd862dd1c-844d-5444-972a-c01ea2e485fc', '서울', '서울특별시', NULL, '금천구', '허브동물병원', '08573', '서울특별시 금천구 독산로 70-1, 1층 (시흥동)', '서울특별시 금천구 시흥동 837', '02-867-7776', '317000001020220001', '2022-05-24', NULL, 'https://naver.me/FLyvDgJ4', NULL, '영업시간: 월,화,수,목,금,토 10:00-19:00
일 13:00-16:00
비고: https://cafe.daum.net/9407wook
https://blog.naver.com/9407wook', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(571, '51c5d7fe-8096-5ea7-b4cc-2882726dff45', '서울', '서울특별시', NULL, '영등포구', '경인동물의료센터', '07308', '서울특별시 영등포구 경인로114길 6, 202호, 상가301호 (영등포동1가, 여의도 이튼브라운)', '서울특별시 영등포구 영등포동1가 92-3 여의도 이튼브라운 202호, 상가301호', '02-571-8275', '318000001020160001', '2016-03-03', NULL, 'https://naver.me/xs3KFYWq', NULL, '영업시간: 월,화,수,목,금,토,일 00:00-24:00
비고: https://giamc.com/
https://blog.naver.com/giamc8275', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(572, 'dbc7da75-de19-5c4e-8a8a-fe397c43af31', '서울', '서울특별시', NULL, '영등포구', '아람동물병원', '07316', '서울특별시 영등포구 도신로 225-1, 1층 (신길동, 정일빌딩)', '서울특별시 영등포구 신길동 162-10', '0507-1342-7975', '318000001020160003', '2016-10-27', NULL, 'https://naver.me/56RHnXkt', NULL, '영업시간: 월,화,수,목,금 09:30-19:00
토
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(573, '0ec8a960-210d-574d-9ebf-4ca200093933', '서울', '서울특별시', NULL, '영등포구', '여의도 동물병원', '07343', '서울특별시 영등포구 국제금융로 108, 4층 (여의도동, 미라클빌딩)', '서울특별시 영등포구 여의도동 53-3 미라클빌딩 4층', '02-783-7580', '318000001020170002', '2017-02-07', NULL, 'https://naver.me/5Rh1k51P', NULL, '영업시간: 월,화,수,목,금,토 10:00-20:00(접수마감 19:30)
휴게시간 12:00-13:00
일 13:00-19:00(접수마감 18:30)
비고: https://www.yeouidoah.com/
https://blog.naver.com/yeouidoah', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(574, '690beb3f-d406-568a-bb41-9e9df0986838', '서울', '서울특별시', NULL, '영등포구', '이든동물의료센터', '07214', '서울특별시 영등포구 양평로 5, 1,2층 (당산동5가, 성원빌딩)', '서울특별시 영등포구 당산동5가 11-30 1,2층', '02-2635-2475', '318000001020170003', '2017-02-16', NULL, 'https://naver.me/FDnarWWx', NULL, '영업시간: 월,화,수,목,토,일 10:00-21:00(접수마감 20:00)
금 10:00-19:00(접수마감 18:00)
휴게시간 13:00-14:00
비고: https://blog.naver.com/edenamc2', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(575, '46dfb753-4b8b-5a59-8014-e5e389b0924d', '서울', '서울특별시', NULL, '영등포구', '신길 온동물병원', '07390', '서울특별시 영등포구 신풍로 77, 상가동 C119호 (신길동, 래미안에스티움)', '서울특별시 영등포구 신길동 4950 상가동 C119호', '02-848-7975', '318000001020170004', '2017-05-22', NULL, 'https://naver.me/GyYrmeaS', NULL, '영업시간: 월,화,수,목,금,토 10:00-19:00
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://blog.naver.com/4onpet', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(576, '8f811861-54a4-56d8-8d8a-3f2d60d5ad59', '서울', '서울특별시', NULL, '영등포구', '24시수동물메디컬센터', '07262', '서울특별시 영등포구 영등포로 85-1, 지층,1,2,3층 (양평동1가)', '서울특별시 영등포구 양평동1가 28-3', '02-2676-7582', '318000001020180004', '2018-06-22', NULL, 'https://naver.me/xjgZECAD', NULL, '영업시간: 월,화,수,목,금,토,일 00:00-24:00
비고: https://www.sooamc.com/
https://blog.naver.com/sooamc
https://www.instagram.com/24soo_amc
https://youtube.com/@sooamc?si=_4ikd7DILMkHvjJD', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(577, '967fa81c-0baf-59a9-b61f-71047f78139a', '서울', '서울특별시', NULL, '영등포구', '그림책 읽어주는 동물병원', '07220', '서울특별시 영등포구 당산로36길 12, 111호 (당산동4가, 당산2차삼성아파트)', '서울특별시 영등포구 당산동4가 94-1 당산2차삼성아파트', '0507-1310-0113', '318000001020180005', '2018-10-18', NULL, 'https://naver.me/xP8nMuM0', NULL, '영업시간: 화,수,목,금,토 09:30-19:30
휴게시간 13:00-14:00
매주 월,일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(578, 'a0042fe3-a869-5c5e-a879-e8adb5a71040', '서울', '서울특별시', NULL, '영등포구', '라이프동물병원', '07395', '서울특별시 영등포구 가마산로 442, 상가동 B207, 208호 (신길동, 래미안프레비뉴)', '서울특별시 영등포구 신길동 4945 래미안프레비뉴', '02-832-7975', '318000001020190001', '2019-05-31', NULL, 'https://naver.me/FbONfaiH', NULL, '영업시간: 월,화,수,목,금,토 10:00-20:00(접수마감 19:30)
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://blog.naver.com/lifevc
https://www.instagram.com/lifevc_', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(579, '8302f3d8-76cb-525e-ad21-a61d7041079e', '서울', '서울특별시', NULL, '영등포구', '영등포아크로동물병원', '07246', '서울특별시 영등포구 국회대로54길 10, 근린생활시설 6동 2호 (영등포동7가, 아크로타워 스퀘어)', '서울특별시 영등포구 영등포동7가 203 아크로타워 스퀘어', '02-2632-2307', '318000001020190002', '2019-05-31', NULL, 'https://naver.me/5YFdRnCH', NULL, '영업시간: 월,화,수,목,금,토 10:00-20:00(접수마감 19:30)
휴게시간 12:00-13:00
매주 일요일 정기휴무
비고: https://blog.naver.com/acrovet', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(580, 'e31b188b-c5f7-533a-9437-c9e1ada67304', '서울', '서울특별시', NULL, '영등포구', '캣앤캣 고양이병원', '07294', '서울특별시 영등포구 선유로 76, 동국메뜨리앙 206호 (문래동3가)', '서울특별시 영등포구 문래동3가 84-2 동국메뜨리앙', '02-2677-2720', '318000001020190003', '2019-07-18', NULL, 'https://naver.me/5MV78sXB', NULL, '영업시간: 화,수,목,금 10:00-19:00(접수마감 18:30)
토 10:00-18:30(접수마감 18:00)
휴게시간 12:00-13:00
매주 월,일요일 정기휴무
비고: https://www.catcatclinic.co.kr/
https://talktalkcat.co.kr/
https://www.instagram.com/catandcatclinic
https://youtube.com/@vet4feline?si=Tr-L2HpoQVafD1EG', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(581, 'd778a2ac-7149-5a63-b175-6b5799ca8b14', '서울', '서울특별시', NULL, '영등포구', '러브펫동물병원 영등포타임스퀘어점', '07305', '서울특별시 영등포구 영중로 15, 타임스퀘어 지하층 B104호 (영등포동4가)', '서울특별시 영등포구 영등포동4가 442 타임스퀘어', '02-2634-8275', '318000001020190004', '2019-08-14', NULL, 'https://naver.me/xhzrTaEi', NULL, '영업시간: 월,화,수,목,금,토 10:30-20:00
일 11:00-19:00
휴게시간 13:00-14:00
비고: https://pf.kakao.com/_xnIyxon
https://blog.naver.com/dr_animal
https://www.instagram.com/luvpet_times/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(582, '4e0bd5fd-a73d-50d2-b23e-413e7672fd73', '서울', '서울특별시', NULL, '영등포구', '플러스동물메디컬센터', '07222', '서울특별시 영등포구 양평로12가길 14, 르네상스 한강 오피스텔 1층 103호 (양평동4가)', '서울특별시 영등포구 양평동4가 281 르네상스 한강 오피스텔', '02-3662-3533', '318000001020200001', '2020-10-16', NULL, 'https://naver.me/5du4pdua', NULL, '영업시간: 월,화,수,금,토,일 10:00-20:00(접수마감 19:00)
휴게시간 13:00-14:00
매주 목요일 정기휴무
비고: http://plusamc.kr/
https://blog.naver.com/dogplus3533
https://www.instagram.com/plus.amc_/?next=%2F', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(583, '028e3c39-f8be-57a6-831e-6b4b216f0ad8', '서울', '서울특별시', NULL, '영등포구', '시그널동물병원', '07400', '서울특별시 영등포구 신길로 119, 112동 비103호,비104호,비105호 (신길동, 신길뉴타운 한화 꿈에그린)', '서울특별시 영등포구 신길동 4937 신길뉴타운 한화 꿈에그린', '0507-1381-7505', '318000001020210001', '2021-04-13', NULL, 'https://naver.me/FsRXJdDq', NULL, '영업시간: 월,화,수,금 09:30-19:00
토 09:30-18:00
휴게시간 13:00-14:00
일 12:00-17:00
매주 목요일 정기휴무
비고: https://signal-dentalvet.com/
https://blog.naver.com/signalvetclinic
https://www.instagram.com/signal_ah
https://youtube.com/@dogncatsignal?si=J_RGZSy3Qs6aGZiJ', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(584, '72f7c4da-5f7e-534c-9160-d78457360b31', '서울', '서울특별시', NULL, '영등포구', '다움동물병원', '07383', '서울특별시 영등포구 가마산로 449-1, 영민빌딩 1층 (신길동)', '서울특별시 영등포구 신길동 324-49 영민빌딩 1층', '0507-1350-0197', '318000001020210002', '2021-06-30', NULL, 'https://naver.me/5FmVbQ8k', NULL, '영업시간: 월,화,목,금 10:00-19:30
토 10:00-19:00
일 10:00-18:00
매주 수요일 정기휴무
비고: https://pf.kakao.com/_WxfJxjs
https://blog.naver.com/daumanimal
https://www.instagram.com/dawoom_a.h', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(585, '556a97ce-f4f0-56f0-abf2-fd7085f9624f', '서울', '서울특별시', NULL, '영등포구', '도림하나 동물병원', '07373', '서울특별시 영등포구 도영로 31, 1층 (도림동)', '서울특별시 영등포구 도림동 216-2', '0507-1344-7584', '318000001020210003', '2021-07-13', NULL, 'https://naver.me/GXABN0xv', NULL, '영업시간: 수,토 10:00-18:00(접수마감 17:30)
월,화,목,금 10:00-19:30(접수마감 19:00)
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://blog.naver.com/dorimhanaah', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(586, '97cae80f-31c5-5f4a-a54f-763cd3348059', '서울', '서울특별시', NULL, '영등포구', '동물병원 예지', '07440', '서울특별시 영등포구 신길로 29, 105동 116호 (대림동, e편한세상 영등포 아델포레)', '서울특별시 영등포구 대림동 1127 e편한세상 영등포 아델포레', '0507-1368-7228', '318000001020220002', '2022-04-06', NULL, 'https://naver.me/55rjfKK9', NULL, '영업시간: 월,화,목,금,토 10:00-20:00(접수마감 19:30)
일 10:00-17:00
휴게시간 13:00-14:00
매주 수요일,매달 1번째 일요일 정기휴무
추가 전화번호: 02-2135-7228
비고: https://blog.naver.com/yejiamc
https://www.instagram.com/animalhospital.yj/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(587, 'e68b8a81-451d-54f3-8334-9816806d3b0f', '서울', '서울특별시', NULL, '영등포구', '김앤정동물병원', '07295', '서울특별시 영등포구 선유로 52, 1층 우측호 (문래동3가)', '서울특별시 영등포구 문래동3가 77-45', '02-2675-7511', '318000001020230001', '2023-04-17', NULL, 'https://naver.me/FO962Ssa', NULL, '영업시간: 월,화,수,목,금 10:00-20:00(접수마감 19:00)
토 10:00-16:00
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://blog.naver.com/knj-ah
https://www.instagram.com/knj_animalclinic_official', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(588, '0ce18c52-89c4-5e44-aba3-d0239e9528fe', '서울', '서울특별시', NULL, '영등포구', '신길S동물의료센터', '07382', '서울특별시 영등포구 도신로 86, 1층 (신길동)', '서울특별시 영등포구 신길동 362-22', '0507-1311-0069', '318000001020230002', '2023-06-28', NULL, 'https://naver.me/Grmi6uQB', NULL, '영업시간: 월,화,수,금,토,일 10:00-20:00
매주 목요일 정기휴무
비고: https://blog.naver.com/shingilsamc
https://www.instagram.com/p/Cu3IihgBYW6/?igshid=MzRlODBiNWFlZA==', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(589, 'd1060ee0-1c74-5d2d-a7f5-797accf6414d', '서울', '서울특별시', NULL, '영등포구', '헬로우동물병원 여의도점', '07340', '서울특별시 영등포구 국제금융로7길 22, 대교B상가 2층 202호 (여의도동)', '서울특별시 영등포구 여의도동 41-1 대교B상가 202호', '0503-7749-6049', '318000001020230003', '2023-10-31', NULL, 'https://naver.me/FbONHWTY', NULL, '영업시간: 월,화,목,금 10:00-19:00
수 12:00-21:00
휴게시간 13:00-14:00
토 10:00-14:00
매주 일요일 정기휴무
비고: https://blog.naver.com/helloanimal_hospital', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(590, '68fe4e75-9706-5b93-893c-ed6d3a80c054', '서울', '서울특별시', NULL, '영등포구', '엘림동물의료센터', '07391', '서울특별시 영등포구 가마산로 584, 제흥한의원 1층 (신길동)', '서울특별시 영등포구 신길동 720 제흥한의원', '02-749-6750', '318000001020240001', '2024-03-22', NULL, 'https://naver.me/FIfD9fnJ', NULL, '영업시간: 월,화,수,목,금,토 09:00-19:00(접수마감 18:30)
일 10:00-18:00(접수마감 17:30)
휴게시간 12:00-13:00
비고: https://www.instagram.com/elim_amc', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(591, 'e5be0068-5003-575b-b8db-bfafd2a2989a', '서울', '서울특별시', NULL, '영등포구', '동물의료센터24인치', '07388', '서울특별시 영등포구 가마산로 496, JS타워 205~207,303~304,306~307호 (신길동)', '서울특별시 영등포구 신길동 236 JS타워', '02-6953-2427', '318000001020250001', '2025-05-26', NULL, 'https://naver.me/xKEAbKbF', NULL, '영업시간: 월,화,수,목,금,토,일 00:00-24:00
비고: https://pf.kakao.com/_KNfbn
https://amc24in.com/
https://blog.naver.com/24inamc-2427
https://www.instagram.com/amc_24in?igsh=cDRlZDJtaGkzdTE3
https://youtube.com/@amc24in?si=vMbFrYVKY3VyL-fg', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(592, '2d6fbf23-7859-5bb1-a856-9b475714c846', '서울', '서울특별시', NULL, '영등포구', '서울스템셀동물병원', '07236', '서울특별시 영등포구 의사당대로 38, 101-105호 (여의도동)', '서울특별시 영등포구 여의도동 17 여의도더샵아일랜드파크', '0507-1315-9441', '318000001020260002', '2026-05-14', NULL, 'https://naver.me/xqbuGfPU', NULL, '영업시간: 월,화,목,금,토 10:00-17:00
휴게시간 12:00-13:00
수 13:00-17:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(593, '6d7ee18f-6b4f-5899-8f9e-8b3218873df4', '서울', '서울특별시', NULL, '영등포구', '포커스동물의료센터', '07430', '서울특별시 영등포구 신풍로 28, 제에코동 지하1층 제비128~131호 (신길동, 비스타동원)', '서울특별시 영등포구 신길동 4975 비스타동원 제에코동 제비128호', '02-6952-4946', '318000001020260001', '2026-05-08', NULL, 'https://naver.me/Gi0y0NJR', NULL, '영업시간: 월,화,수,목,금,토,일 10:00-20:00
휴게시간 13:00-14:00
비고: http://focusamc26.com/landing.php
https://blog.naver.com/focus_amc
https://www.instagram.com/focusamc26', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(594, '3aa55b1c-b04c-58d3-a1f9-230373e2948b', '서울', '서울특별시', NULL, '영등포구', '24시 여의동물의료센터', '07238', '서울특별시 영등포구 국회대로74길 4, KCTOWER 1층 (여의도동)', '서울특별시 영등포구 여의도동 13-13 KCTOWER', '02-785-2475', '318000001020260003', '2026-06-22', NULL, 'https://naver.me/GgURNNOy', NULL, '영업시간: 월,화,수,목,금,토,일 00:00-24:00
비고: https://www.yeouiamc.com/
https://blog.naver.com/yamc24h
https://www.instagram.com/yamc24h', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(595, 'd16d2bca-3ccf-50db-a487-7a2c3b77c0b6', '서울', '서울특별시', NULL, '영등포구', '대방동물병원', '07392', '서울특별시 영등포구 신풍로25길 13, 그레이트 빌 1층 (신길동)', '서울특별시 영등포구 신길동 583 그레이트 빌', '02-833-0309', '318000001019880002', '1988-11-14', NULL, 'https://naver.me/F427uBFs', NULL, '영업시간: 월,화,수,목,금,토 10:30-17:00
휴게시간 13:00-14:00
매주 일요일, 매달 1,3번째 토요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(596, '5631940f-aa78-5802-acf1-7cb6c057cc59', '서울', '서울특별시', NULL, '영등포구', '신풍동물병원', '07436', '서울특별시 영등포구 신길로 70 (신길동)', '서울특별시 영등포구 신길동 3611', '02-835-7572', '318000001020000001', '2000-02-18', NULL, 'https://naver.me/xExyFyTD', NULL, NULL, NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(597, 'd45f4f06-1263-5a5e-8e57-9226314ea29a', '서울', '서울특별시', NULL, '영등포구', '참동물병원', '07352', '서울특별시 영등포구 영등포로 376 (신길동)', '서울특별시 영등포구 신길동 95-39', '02-841-0075', '318000001020000002', '2000-05-19', NULL, 'https://naver.me/5mhZRwk8', NULL, '영업시간: 월,화,수,목,금 09:00-19:00
토 09:00-16:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(598, 'e4fbb68f-f135-524f-8dfd-82c7bf1f2f9b', '서울', '서울특별시', NULL, '영등포구', '우신종합동물병원', '07362', '서울특별시 영등포구 신길로 168 (신길동)', '서울특별시 영등포구 신길동 232-15', '0507-1320-6509', '318000001020010002', '2001-06-15', NULL, 'https://naver.me/xP89eV9S', NULL, '영업시간: 월,화,수,목,금,토,일 10:00-19:00
휴게시간 13:00-14:00
비고: https://blog.naver.com/wsah96', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(599, '9cc09452-012e-547c-8e37-98e1617c931a', '서울', '서울특별시', NULL, '영등포구', '서울동물병원', '07245', '서울특별시 영등포구 영중로27길 10 (영등포동7가)', '서울특별시 영등포구 영등포동7가 64-48', '02-2632-8687', '318000001020040002', '2004-05-04', NULL, 'https://naver.me/FlZE0Ybe', NULL, '영업시간: 월,화,수,목,금 09:30-18:00
매주 토,일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(600, 'b02e41ff-d786-58a0-ba46-8bc4198d849b', '서울', '서울특별시', NULL, '영등포구', '애드펫동물병원', '07278', '서울특별시 영등포구 선유서로 67, 신동아하이팰리스상가 104동 131호 (양평동2가)', '서울특별시 영등포구 양평동2가 1-1 신동아하이팰리스', '02-2068-2277', '318000001020060003', '2006-03-06', NULL, 'https://naver.me/5WOu77Sv', NULL, '영업시간: 월,화,수,목,금 09:00-18:00
휴게시간 12:00-13:00
토 09:00-14:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now);

INSERT INTO `_hospital_seoul_seed_1113` (`id`, `uuid`, `region`, `si`, `gun`, `gu`, `name`, `zip_code`, `road_address`, `lot_address`, `tel`, `mgmt_no`, `licensed_at`, `business_no`, `homepage_url`, `logo_url`, `remark`, `latitude`, `longitude`, `geohash`, `created_at`, `updated_at`) VALUES
(601, '0bc545f2-e93a-55f9-af3e-47606ecc40af', '서울', '서울특별시', NULL, '영등포구', '디오빌동물병원', '07214', '서울특별시 영등포구 당산로 222, 1층 103-3호 (당산동5가, 당산디오빌)', '서울특별시 영등포구 당산동5가 11-33 당산디오빌', '02-2671-0026', '318000001020070001', '2007-06-27', NULL, 'https://naver.me/Ixsgz9aI', NULL, '영업시간: 월,화,수,목,금,토 10:00-19:00
일 10:00-18:00
휴게시간 13:00-14:00', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(602, 'a11daabb-3eb5-5a2b-9113-524c590ac7e0', '서울', '서울특별시', NULL, '영등포구', 'Dr.수 동물병원', '07340', '서울특별시 영등포구 국제금융로 79, 롯데슈퍼 2층 (여의도동, 한양아파트)', '서울특별시 영등포구 여의도동 42 한양아파트', '02-785-7582', '318000001020070002', '2007-11-09', NULL, 'https://naver.me/xX7g3iM9', NULL, '영업시간: 월,화,수,목,금 10:00-19:00
토 10:00-17:00
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://blog.naver.com/drsooamc', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(603, '20c686c2-3a36-5080-86bd-fd116dcf5333', '서울', '서울특별시', NULL, '영등포구', '온누리종합동물병원', '07347', '서울특별시 영등포구 도신로 186, 2층 (신길동)', '서울특별시 영등포구 신길동 214-55', '02-845-0780', '318000001020100001', '2010-04-22', NULL, 'https://naver.me/G1wx4lV6', NULL, '영업시간: 월,화,수,목,금 10:00-20:00(접수마감 12:30, 19:30)
토 10:00-18:00(접수마감 12:30, 17:30)
일 11:00-18:00(접수마감 12:30, 17:30)
휴게시간 13:00-14:00', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(604, '024e2eb4-ae55-5629-bf87-d0680e8a54de', '서울', '서울특별시', NULL, '영등포구', '유석동물병원', '07437', '서울특별시 영등포구 여의대방로 11 (신길동)', '서울특별시 영등포구 신길동 4824', '02-833-7554', '318000001020100003', '2010-06-23', NULL, 'https://naver.me/xa5WzHQs', NULL, '영업시간: 월,화,수,목,금,토,일 10:00-19:00
휴게시간 13:00-14:00
비고: https://blog.naver.com/vetdrwoo', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(605, '367988ee-1c89-5c8f-a721-86bd178008f7', '서울', '서울특별시', NULL, '영등포구', '아이펫동물병원', '07324', '서울특별시 영등포구 여의동로3길 10, 501동 109호 (여의도동, 여의도자이)', '서울특별시 영등포구 여의도동 47 여의도자이', '02-786-7582', '318000001020110001', '2011-03-14', NULL, 'https://naver.me/FpxaYSv3', NULL, '영업시간: 월,화,수,목,금,토 13:00-21:30
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(606, '3e5e7e8e-8428-50bb-a447-a8538a151497', '서울', '서울특별시', NULL, '영등포구', '왈츠 동물병원', '07411', '서울특별시 영등포구 가마산로 324 (대림동)', '서울특별시 영등포구 대림동 776-2', '02-834-7582', '318000001020120001', '2012-02-23', NULL, 'https://naver.me/5eUsZraH', NULL, '영업시간: 월,화,수,목,금,토 10:00-19:30
매주 일요일 정기휴무
비고: https://blog.naver.com/waltzpet', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(607, 'b9dd44d8-7d0f-5237-92cd-14f8d2d306c6', '서울', '서울특별시', NULL, '영등포구', '도그플러스동물병원 영등포점', '07297', '서울특별시 영등포구 당산로 42, 4층 (문래동3가, 삼성홈플러스빌딩)', '서울특별시 영등포구 문래동3가 55-3 4층', '0507-1407-0083', '318000001020120002', '2012-11-26', NULL, 'https://naver.me/FuzfZa0o', NULL, '영업시간: 월,화,수,목,금,토 11:00-20:30(접수마감 20:00)
일 11:00-18:00(접수마감 17:30)
휴게시간 13:00-14:00
매달 2,4번째 일요일 정기휴무
비고: https://blog.naver.com/dogpluspark', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(608, 'a7aa278f-4c63-515e-8e14-bf687ff6f33d', '서울', '서울특별시', NULL, '영등포구', '영등포동물병원', '07266', '서울특별시 영등포구 영등포로 131-2 (당산동1가)', '서울특별시 영등포구 당산동1가 40-18', '02-2633-9991', '318000001020130001', '2013-01-03', NULL, 'https://naver.me/Gq8ljQxe', NULL, '영업시간: 월,화,수,목,금,토 09:00-19:00(접수마감 18:30)
일 10:00-18:00(접수마감 17:30)
휴게시간 13:00-14:00
비고: https://xn--2q1btuq0mkvb59uv9ad97c.com/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(609, '1ea89b14-9037-50ee-8b1a-cd1233bf49ab', '서울', '서울특별시', NULL, '영등포구', '365 한가람동물의료센터', '07352', '서울특별시 영등포구 도신로 252 (신길동)', '서울특별시 영등포구 신길동 100-12 중양빌딩', '0507-1439-7804', '318000001020130004', '2013-08-12', NULL, 'https://naver.me/5du4SoSC', NULL, '영업시간: 월,화,수,목,금,토,일 10:00-21:00
휴게시간 13:00-14:00
비고: http://www.hangaramanimal.co.kr/2016/index.php
https://blog.naver.com/hangaramamc24', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(610, 'dbe7228b-6f3e-5abd-86db-82f7d3609d84', '서울', '서울특별시', NULL, '영등포구', '미소로동물병원', '07228', '서울특별시 영등포구 영신로 238, 미소로 107,108,204호 (영등포동8가)', '서울특별시 영등포구 영등포동8가 72 미소로', '02-2679-9997', '318000001020140001', '2014-02-14', NULL, 'https://naver.me/FV7MNx8y', NULL, '영업시간: 월,화,수,목,금,토 10:00-20:00
매주 일요일 정기휴무
비고: https://blog.naver.com/misoroanimal', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(611, '68f30a92-35d5-57ae-b335-2f00bac71e20', '서울', '서울특별시', NULL, '동작구', '사당동물병원', '07024', '서울특별시 동작구 남부순환로 2051 (사당동)', '서울특별시 동작구 사당동 1047-44', '02-586-8275', '319000001019990001', '1999-01-25', NULL, 'https://naver.me/5yPSD7DO', NULL, '영업시간: 월,화,수,목,금,토 10:00-20:00(접수마감 19:30)
휴게시간 12:30-13:30
매주 일요일 정기휴무
비고: https://blog.naver.com/sadang7582', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(612, 'acbdc831-072a-56d9-bdd9-af04f60abe88', '서울', '서울특별시', NULL, '동작구', '하나사랑동물병원', '06937', '서울특별시 동작구 상도로 171, 1층 (상도동)', '서울특별시 동작구 상도동 366-38', '02-822-7574', '319000001020010002', '2001-08-07', NULL, 'https://naver.me/xIebJJtK', NULL, '영업시간: 월,화,수,목,금,토,일 09:30-20:30(접수마감 20:00)
휴게시간 13:00-14:00', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(613, '0668bb6d-f8c7-59fb-b0dd-9b80118389c1', '서울', '서울특별시', NULL, '동작구', '디아크동물종합병원', '06929', '서울특별시 동작구 장승배기로27길 18 (노량진동)', '서울특별시 동작구 노량진동 246-1', '02-816-7582', '319000001020020001', '2002-09-14', NULL, 'https://naver.me/5xjvCvAT', NULL, '영업시간: 월,화,수,목,금,토 10:00-19:00
휴게시간 13:00-14:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(614, '37953580-edce-5555-97cd-877e469d1ac2', '서울', '서울특별시', NULL, '동작구', '동물은내친구', '07012', '서울특별시 동작구 사당로 252 (사당동)', '서울특별시 동작구 사당동 321-114', '02-582-7708', '319000001020030001', '2003-02-25', NULL, 'https://naver.me/xRhehqWy', NULL, '영업시간: 월,화,수,목,금,토 09:30-19:30
일 11:00-17:00', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(615, 'a3cb357e-f2ef-5a9c-a43d-f8573c988ec7', '서울', '서울특별시', NULL, '동작구', '다나동물병원', '07014', '서울특별시 동작구 동작대로 47 (사당동)', '서울특별시 동작구 사당동 1019-20 오사빌딩 1층', '02-3471-0375', '319000001020070001', '2007-05-22', NULL, 'https://naver.me/5r9zpq8C', NULL, '영업시간: 월,화,수,금,토 10:00-19:00
휴게시간 13:00-14:00
매주 목,일요일 정기휴무
비고: https://blog.naver.com/danaclinic
https://jnthome.cafe24.com/index.html', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(616, 'fe73d77a-ba8d-5ec9-b04d-1a6549a89ff3', '서울', '서울특별시', NULL, '동작구', '피닉스 동물병원', '06954', '서울특별시 동작구 상도로 43, 1층 (대방동, 정원빌딩)', '서울특별시 동작구 대방동 395-4', '02-813-7579', '319000001020080001', '2008-01-15', NULL, 'https://naver.me/GSDbBouI', NULL, '영업시간: 월,화,수,목,금,토 10:00-20:00
휴게시간 13:00-14:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(617, '6298d039-bc31-5921-84a1-19c8fb55ed97', '서울', '서울특별시', NULL, '동작구', '원동물병원', '07004', '서울특별시 동작구 사당로 215, 서림빌딩 202호 (사당동)', '서울특별시 동작구 사당동 252-17 서림빌딩 202호', '02-587-5618', '319000001020100001', '2010-03-25', NULL, 'https://naver.me/xHgdck4V', NULL, '영업시간: 월,화,목,금 10:00-18:00(접수마감 17:30)
토 10:00-16:00(접수마감 15:30)
휴게시간 13:00-14:00
수 10:00-12:00(접수마감 11:30)
매주 일요일 정기휴무
비고: https://blog.naver.com/jjaem76', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(618, 'da55a6f6-dbc5-599c-87e2-c07034f2cc74', '서울', '서울특별시', NULL, '동작구', '세인트필립 동물병원', '07024', '서울특별시 동작구 남부순환로267길 5 (사당동,102호)', '서울특별시 동작구 사당동 1047-49 102호', '0507-1372-7709', '319000001020100002', '2010-04-29', NULL, 'https://naver.me/xzxPbmBf', NULL, NULL, NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(619, '3e851b8c-5a5c-5e8c-b396-fca91c56795c', '서울', '서울특별시', NULL, '동작구', '이수동물병원', '07007', '서울특별시 동작구 사당로23나길 30 (사당동,1층)', '서울특별시 동작구 사당동 162-96 1층', '0507-1424-8971', '319000001020100005', '2010-07-02', NULL, 'https://naver.me/xUw9ivYR', NULL, '영업시간: 월,화,목,금,토 10:00-18:00
수 10:00-14:00
휴게시간 12:00-13:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(620, '569eb75b-e74b-5f8c-9a85-77d77ebed68a', '서울', '서울특별시', NULL, '동작구', '정겨운동물병원', '06970', '서울특별시 동작구 상도로 315 (상도1동)', '서울특별시 동작구 상도1동 261', '02-817-8172', '319000001020110001', '2011-02-09', NULL, 'https://naver.me/FMcMv1Sl', NULL, '영업시간: 월,화,수,목,금 10:00-20:00
토,일 10:00-20:00
비고: https://pf.kakao.com/_jHfGK
https://blog.naver.com/friendlyac
https://www.instagram.com/friendly_animal_clinic', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(621, 'e9c70f28-e327-5fed-b9be-a5450d659d27', '서울', '서울특별시', NULL, '동작구', '굿파파 24시 반려동물건강검진센터', '07008', '서울특별시 동작구 사당로 289, 1층 및 2층 (사당동)', '서울특별시 동작구 사당동 148-9 1층 및 2층', '0507-1488-8292', '319000001020110002', '2011-12-07', NULL, 'https://naver.me/FIfGCyAp', NULL, '영업시간: 월,화,수,목,금,토,일 00:00-24:00', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(622, '3dc6e98a-00ec-523a-b987-84644bb998fd', '서울', '서울특별시', NULL, '동작구', '나무동물병원', '06979', '서울특별시 동작구 흑석한강로 2, 1층 105호 (흑석동)', '서울특별시 동작구 흑석동 335-1', '0507-1475-4567', '319000001020120001', '2012-01-18', NULL, 'https://naver.me/GalkJlQH', NULL, '영업시간: 월,화,수,목,금 10:00-18:30(접수마감 18:20)
토 10:00-15:00(접수마감 14:50)
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://blog.naver.com/namuvet', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(623, '81b44d8a-5f67-51ad-a7fe-bfd53d1cd74f', '서울', '서울특별시', NULL, '동작구', '우리아이 동물병원', '06965', '서울특별시 동작구 상도로 262, 1층 및 2층 (상도동)', '서울특별시 동작구 상도동 34-18 1층 및 2층', '02-823-7500', '319000001020120002', '2012-02-14', NULL, 'https://naver.me/FLyvNzy7', NULL, '영업시간: 월,화,수,목,금 10:00-20:00
휴게시간 13:00-14:00
토 10:00-18:00
매주 일요일 정기휴무
비고: https://blog.naver.com/vykie210', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(624, '27ada6b3-2752-5bca-83d4-2001e521ab15', '서울', '서울특별시', NULL, '동작구', '상도힐링동물병원', '06977', '서울특별시 동작구 상도로 353, 1층 (상도동)', '서울특별시 동작구 상도동 486-7', '02-812-7512', '319000001020130001', '2013-03-11', NULL, 'https://naver.me/GG7P64eF', NULL, '영업시간: 월,화,수,목,금,토,일 10:00-20:00
휴게시간 12:30-13:30
비고: https://blog.naver.com/healing7512', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(625, '5e7bb384-9cb3-511f-af4f-28aeddd23cbc', '서울', '서울특별시', NULL, '동작구', '보라매 웰 종합 동물병원', '07055', '서울특별시 동작구 상도로 16, 1층 (대방동)', '서울특별시 동작구 대방동 401-21', '02-3280-7975', '319000001020130002', '2013-07-17', NULL, 'https://naver.me/G38C1vyF', NULL, '영업시간: 월,화,수,목,금 09:00-21:00
토 09:00-19:00
일 13:00-19:00
휴게시간 11:30-13:00, 17:00-18:30
비고: https://blog.naver.com/wellvc', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(626, '8a76155e-2cd3-52be-bcf3-ab8cfa14d64c', '서울', '서울특별시', NULL, '동작구', '지엔동물병원', '06921', '서울특별시 동작구 상도로31길 87, 2층 (상도동)', '서울특별시 동작구 상도동 22-151', '0507-1441-8305', '319000001020140001', '2014-10-06', NULL, 'https://naver.me/FUiyb2L0', NULL, '영업시간: 월,화,수,목,금,토 10:00-20:00
일 10:00-18:00
휴게시간 13:00-14:00
비고: https://pf.kakao.com/_QHhqX
https://blog.naver.com/gnah1016
https://www.instagram.com/gnah1016/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(627, 'ba6325f6-ba19-5a09-a935-d089b92783d1', '서울', '서울특별시', NULL, '동작구', '나을동물병원', '07009', '서울특별시 동작구 사당로 196, 1층 102호 (사당동, 거묵프리미엄 상가)', '서울특별시 동작구 사당동 248-5', '02-521-5775', '319000001020170001', '2017-03-20', NULL, 'https://naver.me/FgixvvJf', NULL, '영업시간: 월,화,수,목,금 10:00-19:00
토 10:00-17:00
매주 일요일 정기휴무
비고: https://blog.naver.com/dongmari', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(628, '0929268d-f775-559b-bba7-3d6afaabd694', '서울', '서울특별시', NULL, '동작구', '유케어종합동물병원', '06964', '서울특별시 동작구 상도로 214, 성은빌딩 1층 (상도동)', '서울특별시 동작구 상도동 27-12 성은빌딩', '0507-1385-8307', '319000001020180001', '2018-01-03', NULL, 'https://naver.me/GGGWru1e', NULL, '영업시간: 월,화,수,목,금,토,일 10:00-20:00
휴게시간 13:00-14:00
비고: https://blog.naver.com/ucare-ah
https://www.instagram.com/ucareah/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(629, '79bd8dc8-28da-51a5-b90a-79bda1b12e86', '서울', '서울특별시', NULL, '동작구', '24시 품 동물의료센터', '06925', '서울특별시 동작구 상도로 195, 1층 113~120, 125~128호 (노량진동, 힐스테이트 장승배기역)', '서울특별시 동작구 노량진동 336 힐스테이트 장승배기역', '0507-1489-7587', '319000001020200001', '2020-02-04', NULL, 'https://naver.me/Gy3oZqvS', NULL, '영업시간: 월,화,수,목,금,토,일 00:00-24:00
비고: https://pf.kakao.com/_Fgasxb
https://blog.naver.com/poomamc
https://www.instagram.com/vetpoom/
https://youtube.com/@vetpoom?si=73zMPlagZWO5COIK', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(630, '3f4fba56-e3c6-52d9-bc31-e82d5c3aff53', '서울', '서울특별시', NULL, '동작구', '스무해 동물병원', '06980', '서울특별시 동작구 서달로 150, 2층 222호 (흑석동, 이랜드해가든)', '서울특별시 동작구 흑석동 332 이랜드해가든', '0507-1363-0475', '319000001020230001', '2023-10-05', NULL, 'https://naver.me/FKGv8NEp', NULL, '영업시간: 월,화,수,목,토 10:00-19:00
금 10:00-21:00
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://blog.naver.com/smoohae', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(631, '84f558ca-3a31-5e88-8731-53e9bb5aa5c7', '서울', '서울특별시', NULL, '동작구', '아우름동물병원', '07012', '서울특별시 동작구 사당로 268, 1층 (사당동)', '서울특별시 동작구 사당동 1001-33', '0507-1445-2977', '319000001020250001', '2025-01-31', NULL, 'https://naver.me/GUTWA0Bx', NULL, '영업시간: 월,수,목,금,토,일 10:00-19:00(접수마감 12:30, 18:30)
휴게시간 13:00-14:00
매주 화요일 정기휴무
비고: https://pf.kakao.com/_lAMxbn
https://blog.naver.com/aurumah
https://www.instagram.com/aurum.animal.hospital/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(632, '4f33a981-3649-5500-9c6b-dce66ffab7af', '서울', '서울특별시', NULL, '동작구', '24시데이원동물의료센터', '06996', '서울특별시 동작구 동작대로 151 (사당동)', '서울특별시 동작구 사당동 84-5', '0507-1328-7555', '319000001020250002', '2025-08-25', NULL, 'https://naver.me/x52Zi40R', NULL, '영업시간: 월,화,수,목,금,토,일 00:00-24:00
비고: https://24dayone.com/
https://pf.kakao.com/_avWvn
https://blog.naver.com/24dayoneamc
https://www.instagram.com/24dayone_amc', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(633, '83da53a6-0a41-57ba-b995-61c932ee90f0', '서울', '서울특별시', NULL, '관악구', '보라매동물병원', '08722', '서울특별시 관악구 봉천로 239, 1층 (봉천동)', '서울특별시 관악구 봉천동 971-14 1층', '0507-1407-2146', '320000001019880001', '1988-05-27', NULL, 'https://naver.me/G6D5iW1g', NULL, '영업시간: 월,화,수,목,금,토 09:00-19:00
휴게시간 12:30-13:30
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(634, 'f7207bb9-f85c-53ef-b9d7-e8b9c19f3424', '서울', '서울특별시', NULL, '관악구', '한성동물병원', '08844', '서울특별시 관악구 신림로 265 (신림동)', '서울특별시 관악구 신림동 409-165', '02-872-7609', '320000001019900002', '1990-08-23', NULL, 'https://naver.me/5vI4ii8I', NULL, '영업시간: 월,화,수,목,금,토 10:00-19:00
휴게시간 13:00-14:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(635, 'a9c18157-9d2c-5498-b0de-9e7360f2dac1', '서울', '서울특별시', NULL, '관악구', 'DS동물병원', '08768', '서울특별시 관악구 조원중앙로 3, 1층 (신림동)', '서울특별시 관악구 신림동 1668-14 1층', '02-837-0837', '320000001019950001', '1995-06-21', NULL, 'https://naver.me/5vIVDdgC', NULL, '영업시간: 화,수,목,금 10:00-19:00
매주 월,토,일요일 정기휴무
비고: https://pf.kakao.com/_DLpWn
https://www.instagram.com/shihtzu_family_official?igsh=ejNudXEwbDBneThz&utm_source=qr', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(636, 'dfe885d0-637d-569f-9047-0ddee74643b6', '서울', '서울특별시', NULL, '관악구', '양지동물병원', '08756', '서울특별시 관악구 남부순환로191길 6, 제이에스빌딩 1층 (봉천동)', '서울특별시 관악구 봉천동 959-9 제이에스빌딩', '02-874-3535', '320000001020020001', '2002-03-28', NULL, 'https://naver.me/xL1WHRLy', NULL, '영업시간: 월,화,수,목,금,토,일 09:00-22:00', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(637, '872458ff-332c-513b-8c66-f84a3ecf4bf1', '서울', '서울특별시', NULL, '관악구', '신림종합동물병원', '08846', '서울특별시 관악구 신림로 157-1 (신림동)', '서울특별시 관악구 신림동 395-53', '02-877-8588', '320000001020030003', '2003-03-19', NULL, 'https://naver.me/GXElLZrp', NULL, '영업시간: 월,화,수,목,금,토 10:00-19:00
휴게시간 12:15-13:00
매주 일요일, 매달 마지막주 토요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(638, 'b7549f6a-a300-5fd8-a773-cd92bc519ddf', '서울', '서울특별시', NULL, '관악구', '러브펫동물병원', '08766', '서울특별시 관악구 남부순환로 1429 (신림동)', '서울특별시 관악구 신림동 564-3', '02-837-8875', '320000001020030005', '2003-07-03', NULL, 'https://naver.me/xiqugm80', NULL, '영업시간: 월,화,수,목,금,토,일 09:30-20:00
휴게시간 12:00-13:00
비고: https://blog.naver.com/pianogrl', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(639, '96205db1-b4f1-55d9-851e-79f12ce4d372', '서울', '서울특별시', NULL, '관악구', '행복한동물병원', '08729', '서울특별시 관악구 은천로 121 (봉천동)', '서울특별시 관악구 봉천동 464-38', '02-887-7179', '320000001020040003', '2004-02-09', NULL, 'https://naver.me/5UEuBku7', NULL, '영업시간: 월,화,수,목,금,토 10:00-19:00
휴게시간 12:00-13:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(640, '6c01115d-83dc-528c-88a9-98acd8e3b790', '서울', '서울특별시', NULL, '관악구', '늘푸른동물병원', '08864', '서울특별시 관악구 난곡로 223-1, 1층 (신림동)', '서울특별시 관악구 신림동 727-21 1층', '02-857-7572', '320000001020040004', '2004-02-12', NULL, 'https://naver.me/FmfwLUQK', NULL, '영업시간: 월,화,수,목,금 09:00-19:00(접수마감 18:30)
토 09:00-16:00(접수마감 15:30)
휴게시간 13:00-14:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(641, 'e2dd5a02-5a99-54b5-80fc-3ef76f2b2071', '서울', '서울특별시', NULL, '관악구', '와우종합동물병원', '08864', '서울특별시 관악구 난곡로 247 (신림동)', '서울특별시 관악구 신림동 763-20', '02-866-0880', '320000001020070001', '2007-03-21', NULL, 'https://naver.me/FEUbgsnf', NULL, '영업시간: 월,화,수,목,금 10:00-19:00
토 10:00-17:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(642, '83101511-9f2b-5416-b89e-d022b8fe9705', '서울', '서울특별시', NULL, '관악구', '로잔동물의료센터', '08727', '서울특별시 관악구 관악로29길 3, 1층 (봉천동)', '서울특별시 관악구 봉천동 40-29 수안빌딩', '0507-1457-7589', '320000001020070002', '2007-06-01', NULL, 'https://naver.me/GUwSYQ9h', NULL, '영업시간: 월,화,수,목,금 10:00-20:00
토 10:00-18:00
매주 일요일 정기휴무
비고: https://pf.kakao.com/_xmtxjEj
https://blog.naver.com/elvmc', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(643, '1b977a14-b232-5c2d-823e-3b79a443cb7f', '서울', '서울특별시', NULL, '관악구', '서울허브동물병원', '08758', '서울특별시 관악구 남부순환로 1811, 신원메트로빌 (봉천동)', '서울특별시 관악구 봉천동 870-13 신원메트로빌', '02-875-7579', '320000001020070003', '2007-06-01', NULL, 'https://naver.me/FY3H81bW', NULL, '영업시간: 월,화,수,목,금 10:00-19:30
휴게시간 12:00-13:00
토 10:00-12:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(644, '055f6ab4-59d8-5261-8c94-1d4bc1dedc47', '서울', '서울특별시', NULL, '관악구', '서진동물병원', '08707', '서울특별시 관악구 봉천로 236 (신림동)', '서울특별시 관악구 신림동 1429-2', '02-887-2165', '320000001020090001', '2009-03-25', NULL, 'https://naver.me/FuzI8U0v', NULL, '영업시간: 월,화,수,목,금 09:00-19:00
토 10:00-18:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(645, '12c2df65-c63c-5cf3-93c2-6387e937349e', '서울', '서울특별시', NULL, '관악구', '프렌즈동물병원', '08744', '서울특별시 관악구 관악로 223 (봉천동)', '서울특별시 관악구 봉천동 34-51', '02-874-7585', '320000001020090002', '2009-04-03', NULL, 'https://naver.me/5SSujHmh', NULL, '영업시간: 월,화,수,목,금 10:00-20:00
토 10:00-18:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(646, 'afb55c3e-b167-5e86-9b7c-9869370f5812', '서울', '서울특별시', NULL, '관악구', '별빛안 동물병원', '08707', '서울특별시 관악구 봉천로 232, 1층 (신림동)', '서울특별시 관악구 신림동 1429-3', '02-832-0081', '320000001020100002', '2010-07-23', NULL, 'https://naver.me/5T4rvFC3', NULL, '영업시간: 월,화,수,목,금 10:00-21:00
토 10:00-20:00
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://blog.naver.com/vetoxic', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(647, 'a6910fef-5563-5aec-82e3-313f593430a4', '서울', '서울특별시', NULL, '관악구', '관악동물종합병원', '08739', '서울특별시 관악구 남부순환로 1859 (봉천동)', '서울특별시 관악구 봉천동 1665-4', '02-883-2733', '320000001020110003', '2011-07-01', NULL, 'https://naver.me/5bVfmbjy', NULL, '영업시간: 월,화,수,목,금 10:00-20:00
토 10:00-18:00
매주 일요일 정기휴무무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(648, '3fa0119c-986e-5084-8832-e923e5b0c231', '서울', '서울특별시', NULL, '관악구', '서울대학교 수의과대학 동물병원', '08826', '서울특별시 관악구 관악로 1 (신림동, 서울대학교)', '서울특별시 관악구 신림동 산56-1', '02-880-8661', '320000001020120001', '2012-01-20', NULL, 'https://naver.me/53ldjHDB', NULL, '영업시간: 월,화,수,목,금 09:00-18:00
비고: https://vmth.snu.ac.kr/index.do
https://blog.naver.com/vmth_snu', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(649, 'ecef443f-5b62-57f8-839a-e35567c7f733', '서울', '서울특별시', NULL, '관악구', '비타민동물병원', '08793', '서울특별시 관악구 인헌6길 8 (봉천동)', '서울특별시 관악구 봉천동 1638-24', '02-875-7582', '320000001020140002', '2014-04-23', NULL, 'https://naver.me/x5mCv7zG', NULL, '영업시간: 월,화,수,목,금 10:00-20:00(접수마감 19:30)
토 10:00-17:00(접수마감 15:00)
매주 일요일 정기휴무
비고: https://blog.naver.com/vitaminanimal', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(650, '201d19c6-d6e7-5c5c-92f1-6c79983cbcc8', '서울', '서울특별시', NULL, '관악구', '세계로동물의료센터', '08761', '서울특별시 관악구 남부순환로 1497, 1,2층 (신림동)', '서울특별시 관악구 신림동 526-9 1,2층', '02-868-3931', '320000001020150001', '2015-02-13', NULL, 'https://naver.me/GoD7XW8F', NULL, '영업시간: 화,수,목,금 09:00-19:00
월,토 09:00-18:00
휴게시간 12:00-13:00
매주 일요일 정기휴무
비고: https://blog.naver.com/claire005', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(651, '4c00aa6e-f7c8-57fa-a6d9-883987b4da5f', '서울', '서울특별시', NULL, '관악구', '이로동물의료센터', '08780', '서울특별시 관악구 남부순환로 1678, 1, 2층 (신림동)', '서울특별시 관악구 신림동 10-631', '0507-1438-1575', '320000001020160001', '2016-04-11', NULL, 'https://naver.me/FcmAqktQ', NULL, '영업시간: 월,화,수,목,금,토,일 10:00-21:00(접수마감 20:30)
비고: https://www.iroanimal.com/
https://blog.naver.com/iroanimal', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(652, '261a531b-02af-5547-ae2e-daf6a93f88ad', '서울', '서울특별시', NULL, '관악구', '더블유동물병원', '08715', '서울특별시 관악구 은천로 85 (봉천동)', '서울특별시 관악구 봉천동 622-74', '02-883-0007', '320000001020180001', '2018-01-31', NULL, 'https://naver.me/xeAPkwWw', NULL, '영업시간: 월,화,수,목,금 09:30-19:00
토 09:30-16:00
휴게시간 12:00-12:30
매주 일요일 정기휴무
비고: https://blog.naver.com/doubleyou2018
https://www.instagram.com/doubleuah8830007', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(653, '33f95676-b58e-5aa3-9175-c236d89c61a5', '서울', '서울특별시', NULL, '관악구', '서울종합동물병원본원', '08845', '서울특별시 관악구 신림로 233, 1층 (신림동)', '서울특별시 관악구 신림동 408-143 1층', '0507-1481-8819', '320000001020180002', '2018-08-01', NULL, 'https://naver.me/x9BY4FIh', NULL, '영업시간: 월,화,수,목,금,토,일 09:00-21:00', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(654, '4b1da50f-89da-53da-8c35-0458b00de6bb', '서울', '서울특별시', NULL, '관악구', '24시 굿케어동물의료센터', '08739', '서울특별시 관악구 남부순환로 1861, 1층 103호 (봉천동)', '서울특별시 관악구 봉천동 1673-21 1층 103호', '02-6956-2475', '320000001020190001', '2019-04-03', NULL, 'https://naver.me/xnhynoCy', NULL, '영업시간: 월,화,수,목,금,토,일 00:00-24:00
비고: https://blog.naver.com/goodcare24
https://www.instagram.com/24goodcare_amc?igsh=cG04MTVvaHhobWF5', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(655, '440595ad-dbca-58ed-84df-3dc2deeb7b39', '서울', '서울특별시', NULL, '관악구', '봉천현대동물병원', '08789', '서울특별시 관악구 봉천로 520, 3층 (봉천동)', '서울특별시 관악구 봉천동 1612-1', '0507-1327-9972', '320000001020200001', '2020-01-31', NULL, NULL, NULL, '영업시간: 화,수,목,금 10:00-19:00
토 10:00-17:00
매주 월,일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(656, '8fba595f-9b0b-5abd-91cb-70e1fc9e3c36', '서울', '서울특별시', NULL, '관악구', '비바동물병원', '08785', '서울특별시 관악구 쑥고개로 57-1, 1층 (봉천동)', '서울특별시 관악구 봉천동 1563-6', '02-872-7582', '320000001020200002', '2020-06-01', NULL, 'https://naver.me/5A3vyLhB', NULL, '영업시간: 월,화,목,금 10:00-19:30(접수마감 12:00, 19:00)
수 15:00-19:30(접수마감 19:00)
토 10:00-17:00
매주 일요일 정기휴무
비고: https://blog.naver.com/vivaamc_blog', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(657, '30c0d3a5-3c89-540a-92f9-5d8ea1bb45aa', '서울', '서울특별시', NULL, '관악구', '쭈니동물병원', '08733', '서울특별시 관악구 관악로 260, 1층 101호 (봉천동, 에스클래스)', '서울특별시 관악구 봉천동 37-82 에스클래스', '02-878-7588', '320000001020240001', '2024-09-05', NULL, 'https://naver.me/FtTiCQNi', NULL, '영업시간: 월,화,목,금 10:00-19:00
토,일 10:00-17:00
매주 수요일 정기휴무
비고: https://blog.naver.com/jjuniah
https://www.instagram.com/jjuniah7588', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(658, '55306606-5499-5cf1-9c39-b3f25be0621c', '서울', '서울특별시', NULL, '관악구', '서울행운동물병원', '08742', '서울특별시 관악구 남부순환로 1895, 2층 (봉천동)', '서울특별시 관악구 봉천동 1680-11', '02-2088-6259', '320000001020260001', '2026-01-06', NULL, 'https://naver.me/xafq3Zvh', NULL, '영업시간: 월,화,목,금,토,일 09:30-19:00(접수마감 12:30, 18:30)
휴게시간 13:00-14:00
매주 수요일 정기휴무
비고: https://blog.naver.com/luckyamc1895
https://www.instagram.com/luckyamc1895', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(659, '0964cbd3-28c9-5b32-b6f5-41d13e92e794', '서울', '서울특별시', NULL, '관악구', '형제동물의료센터', '08757', '서울특별시 관악구 남부순환로 1747-1 (봉천동)', '서울특별시 관악구 봉천동 923-23', '0507-1333-0575', '320000001019910001', '1991-04-30', NULL, 'https://naver.me/Fk7vF1pc', NULL, '영업시간: 월,화,수,목,금 10:00-20:00(접수마감 19:30)
토 10:00-19:00
휴게시간 13:00-14:00
매주 일요일 정기후무
비고: https://pf.kakao.com/_Kapxcxj?default_tab=hometab
https://blog.naver.com/hjamckr', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(660, 'a59e4d9b-1275-51a0-9db3-5b76e50b82de', '서울', '서울특별시', NULL, '서초구', 'ABC동물병원', '06624', '서울특별시 서초구 사임당로 151, 대한무지개종합상가 1층 103호 (서초동)', '서울특별시 서초구 서초동 1332-2 대한무지개종합상가 103호', '02-3471-0075', '321000001020190003', '2019-08-12', NULL, 'https://naver.me/5130S5z9', NULL, '영업시간: 월,화,목,금,토 09:40-20:00(접수마감 19:30)
수 09:40-17:00(접수마감 16:30)
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://blog.naver.com/abcanimalhospital
https://www.instagram.com/abc.animal.hospital', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(661, '4d74e6cd-2c9b-578c-a8cd-61e760e74ae1', '서울', '서울특별시', NULL, '서초구', '서초이음동물병원', '06643', '서울특별시 서초구 효령로 347, 서광빌딩 1층 (서초동)', '서울특별시 서초구 서초동 1605-5 서광빌딩', '02-3474-7582', '321000001020190004', '2019-09-07', NULL, 'https://naver.me/FQVGGDmI', NULL, '영업시간: 월,화,수,목,금,토,일 10:00-18:30(접수마감 12:30, 18:00)
휴게시간 13:00-14:00
비고: https://blog.naver.com/iumah
https://www.instagram.com/sciumah', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(662, '6fe98e26-dd2d-56c4-ad35-04398bc6cd32', '서울', '서울특별시', NULL, '서초구', '서울종합동물병원방배', '06682', '서울특별시 서초구 방배로19길 19, 1층 (방배동)', '서울특별시 서초구 방배동 926-3', '0507-1443-2251', '321000001020200001', '2020-10-12', NULL, 'https://naver.me/xk1nNLmc', NULL, '영업시간: 월,화,수,목,금,토 10:00-19:00
매주 일요일 정기휴무
비고: https://www.instagram.com/seoul_vetcargo', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(663, 'd89417f7-51af-5b0d-b5ce-513b931ecd14', '서울', '서울특별시', NULL, '서초구', '몽마르뜨 동물병원', '06552', '서울특별시 서초구 방배중앙로 198, 오릭스오피스텔 202호 (방배동)', '서울특별시 서초구 방배동 755-5 오릭스오피스텔 202호', '02-595-7588', '321000001020210002', '2021-12-24', NULL, 'https://naver.me/xIe4N8ca', NULL, '영업시간: 월,화,수,목,금,토,일 10:00-18:00
휴게시간 12:30-13:30', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(664, 'a886e844-fa0c-5582-8ebc-c58d818e53c7', '서울', '서울특별시', NULL, '서초구', '동편동물혈액검진센터', '06693', '서울특별시 서초구 동작대로 20, 3층 (방배동)', '서울특별시 서초구 방배동 444-15', '0507-1337-8661', '321000001020220001', '2022-09-08', NULL, 'https://naver.me/59vyuwXr', NULL, '영업시간: 화,수,목 10:30-18:30
금 10:30-17:00
일 10:00-12:00
매주 월,토요일 정기휴무
비고: https://pf.kakao.com/_evBBxj
https://www.instagram.com/pet_blood
https://www.facebook.com/people/%EB%8F%99%ED%8E%B8%EB%8F%99%EB%AC%BC%ED%98%88%EC%95%A1%EA%B2%80%EC%A7%84%EC%84%BC%ED%84%B0/100088607354448/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(665, '9f328033-9a4b-5880-aff3-2e975493723c', '서울', '서울특별시', NULL, '서초구', '시니어동물병원', '06654', '서울특별시 서초구 서초중앙로 45, 서초레몬 2층 201호 (서초동)', '서울특별시 서초구 서초동 1600-11 서초레몬 201호', '0507-1338-0525', '321000001020220002', '2022-10-18', NULL, 'https://naver.me/5YFcOFNv', NULL, '영업시간: 화,목,금 10:00-19:00(접수마감 18:30)
월,수 10:00-20:00(접수마감 19:30)
토 10:00-17:00
휴게시간 13:00-14:00
매주 일요일 정기휴무
추가 전화번호: 02-521-0525
비고: https://blog.naver.com/competent2435
https://blog.naver.com/dvmjieunpark0706
https://seniorah.notion.site/19d46df4b9538053a223c48bcc1f1804', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(666, '54a0419d-45d9-5ecd-8e6b-b484705e24ce', '서울', '서울특별시', NULL, '서초구', '가디언 비뇨기&최소침습수술 동물병원', '06665', '서울특별시 서초구 방배로 110, 석교빌딩 2층 201호 (방배동)', '서울특별시 서초구 방배동 907-4 석교빌딩', '0507-1435-8349', '321000001020240002', '2024-06-20', NULL, 'https://naver.me/5VmQi8Pw', NULL, '영업시간: 월,화,수,목,금,토 10:00-22:00(접수마감 21:30)
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://www.guardian-amc.com/?utm_source=naver&utm_medium=cpc&utm_campaign=place_ad&utm_content=place
https://blog.naver.com/guardian_amc
https://blog.naver.com/bigdogclinic
https://www.instagram.com/guardian.ue.vet/
https://youtube.com/@endo.urovet?si=50zkitAmeJ3rgY2b', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(667, '4c15bb0e-9c95-55e6-a54d-7806b94e6ad9', '서울', '서울특별시', NULL, '서초구', '24시 서초바른동물병원', '06640', '서울특별시 서초구 서초중앙로 72, 1층 (서초동)', '서울특별시 서초구 서초동 1624-1', '02-588-7511', '321000001020240005', '2024-12-12', NULL, 'https://naver.me/GALRifKc', NULL, '영업시간: 월,화,수,목,금,토,일 09:00-23:00(접수마감 22:30)
비고: https://blog.naver.com/barun1212
https://www.instagram.com/seochobarun', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(668, '261b2445-d787-5e77-9806-c46ffe6f2674', '서울', '서울특별시', NULL, '서초구', '서리풀동물병원', '06559', '서울특별시 서초구 동작대로 190, 2층 (방배동)', '서울특별시 서초구 방배동 782-3', '0507-1456-4028', '321000001020250001', '2025-05-21', NULL, 'https://naver.me/5GGeCbEm', NULL, '영업시간: 월,화,수,목,금,토,일 09:30-21:30(접수마감 21:00)
휴게시간 13:00-14:00
비고: https://link.groomernote.com/Seoripul
https://blog.naver.com/seoripul4u
https://www.instagram.com/seoripul.a.h/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(669, 'd3de3de0-c6e2-5a3a-bd3a-6ad91cd7e4ae', '서울', '서울특별시', NULL, '서초구', '스킨앤케어동물병원', '06627', '서울특별시 서초구 사임당로 174, 강남미래타워 203호 (서초동)', '서울특별시 서초구 서초동 1337 강남미래타워 203호', '02-568-7975', '321000001020250002', '2025-07-23', NULL, 'https://naver.me/5ZS03DVZ', NULL, '영업시간: 월,화,수,목,금 10:00-19:00(접수마감 18:30)
휴게시간 14:00-15:00
토 10:00-15:00
매주 일요일 정기휴무
비고: https://blog.naver.com/winnersamc
https://www.instagram.com/winnersamc/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(670, '6ec42038-9719-5d61-ac59-df9f9c37e77b', '서울', '서울특별시', NULL, '서초구', '윤장원외과동물병원', '06665', '서울특별시 서초구 방배로 98, 나우빌딩 2층 (방배동)', '서울특별시 서초구 방배동 908-2 나우빌딩', '0507-1424-5975', '321000001020250003', '2025-08-25', NULL, 'https://naver.me/GDLa7BTV', NULL, '영업시간: 월,화,목,금,토 09:00-19:00
휴게시간 12:00-13:00
매주 수,일요일 정기휴무
비고: https://pf.kakao.com/_xmRTDn
https://blog.naver.com/yjwsurgicalamc
https://www.instagram.com/yjwsurgicalamc', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(671, 'd47146d7-933e-5635-b08e-6f7f0e852f11', '서울', '서울특별시', NULL, '서초구', '파파동물병원', '06519', '서울특별시 서초구 잠원로4길 33-2, 잠원동 스타빌딩 106호 (잠원동)', '서울특별시 서초구 잠원동 61-9 잠원동 스타빌딩', '02-2039-9780', '321000001020250004', '2025-08-25', NULL, 'https://naver.me/FBePwqCP', NULL, '영업시간: 월,화,수,목,금 09:30-19:00(접수마감 18:30)
휴게시간 13:00-14:00
토 09:30-14:00
매주 일요일 정기휴무
비고: https://blog.naver.com/papavet/222436904053
https://www.instagram.com/papa_vet
https://www.instagram.com/mong.e.cut?igsh=MWpjZ3Vud2J1aDZnYw%3D%3D', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(672, 'a75fc3c1-b1b5-500e-a957-cd0872a2b4bf', '서울', '서울특별시', NULL, '서초구', '아이윌24시동물병원', '06522', '서울특별시 서초구 잠원로4길 50, 메이플 자이 근린생활시설 서관동 213호 (잠원동)', '서울특별시 서초구 잠원동 60-3 메이플 자이 근린생활시설', '02-6925-7021', '321000001020250005', '2025-09-08', NULL, 'https://naver.me/x3jFzimN', NULL, '영업시간: 월,화,수,목,금,토,일 00:00-24:00
비고: https://blog.naver.com/cnukong
https://blog.naver.com/eastvet
https://www.instagram.com/24iwill_vet/?igshid=MWI4MTIyMDE%3D
https://youtube.com/@photo.animal.hospital?si=p2APnsbRXz01mmEM', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(673, 'e6446223-3b94-5cc0-a544-5c131c56852a', '서울', '서울특별시', NULL, '서초구', '서울동물심장병원', '06642', '서울특별시 서초구 사임당로 106 (서초동)', '서울특별시 서초구 서초동 1631-2', '0507-1438-7588', '321000001020250006', '2025-09-23', NULL, 'https://naver.me/GpCA9Djl', NULL, '영업시간: 화,수,목,금,토 09:30-17:30
매주 월,일요일 정기휴무
비고: https://www.sahh.co.kr/
https://blog.naver.com/heart7588', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(674, 'a9f5d3df-a683-5d0b-9561-4896477dfa0c', '서울', '서울특별시', NULL, '서초구', '세연동물치과&마취클리닉', '06593', '서울특별시 서초구 고무래로 18, 4층 (반포동)', '서울특별시 서초구 반포동 55-4', '0507-1414-9128', '321000001020260001', '2026-01-20', NULL, 'https://naver.me/5b0fHaWW', NULL, '영업시간: 월,화,수,목 09:00-17:00(접수마감 16:30)
금 14:00-21:00
매주 일요일 정기휴무
비고: https://www.seyeondentalclinic.com/
https://pf.kakao.com/_xcuKyn
https://blog.naver.com/dental_syamc
https://www.instagram.com/seyeondentalclinic', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(675, 'e7aec517-f7c6-53ea-a2de-6d8f855a1637', '서울', '서울특별시', NULL, '서초구', '반포베이스동물의료센터', '06575', '서울특별시 서초구 사평대로18길 10, 부림빌딩 1층 102호 (반포동)', '서울특별시 서초구 반포동 107-45 부림빌딩 1동 102호', '0507-1304-0100', '321000001020260002', '2026-02-23', NULL, 'https://naver.me/F4Wftpqm', NULL, '영업시간: 월,화,수,목,금,토,일 09:30-19:00
휴게시간 13:00-14:00
비고: https://pf.kakao.com/_gXrIX
https://blog.naver.com/banpobase
https://www.instagram.com/banpobaseamc/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(676, '0b0fbc45-40fb-5b36-baf6-ebdb33c13a03', '서울', '서울특별시', NULL, '서초구', '내과관리전문 봄결동물병원 서초점', '06725', '서울특별시 서초구 서초중앙로2길 66, 202호 (서초동)', '서울특별시 서초구 서초동 1430-3 202호', '02-582-5393', '321000001020260005', '2026-05-20', NULL, 'https://naver.me/5391MrgF', NULL, '영업시간: 월,화,금,토,일 10:00-19:00(접수마감 18:30)
휴게시간 13:00-14:00
매주 수,목요일 정기휴무
비고: https://bomgyeolah.com/
https://www.instagram.com/bomgyeol.ah.seocho/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(677, 'd96f6cd7-a4e3-5d0c-b549-cdf6d8a8158c', '서울', '서울특별시', NULL, '서초구', '클레어동물병원', '06518', '서울특별시 서초구 잠원로8길 25, 2층 212호 (잠원동)', '서울특별시 서초구 잠원동 57-20 212호', '02-6952-7505', '321000001020260003', '2026-03-24', NULL, 'https://naver.me/I5yNGgdO', NULL, '영업시간: 월,화,수,목,금 10:00-20:00
토 10:00-17:00
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://www.claireac.com/
https://blog.naver.com/claire_ac
https://www.instagram.com/claireaclinic', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(678, 'e0b66fae-1eb2-5f21-8939-c35317aad8b6', '서울', '서울특별시', NULL, '서초구', '엠에스동물안과병원', '06541', '서울특별시 서초구 강남대로 487, 원빌딩 1층 (반포동)', '서울특별시 서초구 반포동 737-18 원빌딩', '0507-1321-1396', '321000001020260004', '2026-04-01', NULL, 'https://naver.me/x52KOtKs', NULL, '영업시간: 화,수,목,금 10:00-19:00(접수마감 18:00)
토,일 10:00-18:00(접수마감 17:00)
휴게시간 13:00-14:00
매주 월요일 정기휴무
비고: https://www.mseye-amc.co.kr/
https://blog.naver.com/ms_animaleye
https://www.instagram.com/mseyeanimalhospital/
https://youtube.com/channel/UCjuDmiDhxKIWbmlEMKZhKYA?si=EPC2KVaXUlFPcg1H', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(679, '1328b02e-8b50-56dc-a0b9-c8c3c9ecec17', '서울', '서울특별시', NULL, '서초구', '반포아이즈안과동물병원', '06577', '서울특별시 서초구 서래로 24, 다솜빌딩 2층 (반포동)', '서울특별시 서초구 반포동 90-10 다솜빌딩', '0507-1356-2606', '321000001020260006', '2026-05-28', NULL, 'https://naver.me/GgUU5aLo', NULL, '영업시간: 월,화,수,목,금,토 10:00-19:00(접수마감 18:30)
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://eyesamc.com/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(680, '161652d7-d255-5182-af03-656b5fe5631f', '서울', '서울특별시', NULL, '서초구', '서래동물병원', '06577', '서울특별시 서초구 서래로 38 (반포동)', '서울특별시 서초구 반포동 91-10', '02-6052-8275', '321000001020060004', '2006-09-06', NULL, 'https://naver.me/xl0AFieG', NULL, '영업시간: 월,화,목,금 10:00-19:00
수,토 10:00-18:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(681, 'c93674fa-d686-5a97-b9c7-b7544aff5ae2', '서울', '서울특별시', NULL, '서초구', '프렌즈동물병원', '06704', '서울특별시 서초구 방배로 76, 머리재빌딩 1층 105호 (방배동)', '서울특별시 서초구 방배동 984-1 머리재빌딩 105호', '02-597-7522', '321000001020070002', '2007-09-18', NULL, 'https://naver.me/F7FViWC0', NULL, '영업시간: 화,수,목,금,토 11:00-19:00
휴게시간 13:00-14:00
매주 월,일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(682, 'c35918c0-5687-586e-81f1-827b17b7bf1e', '서울', '서울특별시', NULL, '서초구', '리즈동물병원', '06514', '서울특별시 서초구 잠원로 213-10 (잠원동, 한강아파트)', '서울특별시 서초구 잠원동 49-8', '0507-1408-7594', '321000001020080005', '2008-11-21', NULL, 'https://naver.me/FiocLfyM', NULL, '영업시간: 월,화,수,목,금,토 09:30-19:00(접수마감 18:30)
휴게시간 13:00-14:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(683, 'd74fafc6-419b-52fb-830b-f1d61e48e58a', '서울', '서울특별시', NULL, '서초구', '두리동물병원', '06547', '서울특별시 서초구 반포대로 287, 래미안퍼스티지 중심상가 1층 147,148호 (반포동)', '서울특별시 서초구 반포동 18-3 래미안퍼스티지 중심상가 147-8호', '0507-1404-7522', '321000001020090004', '2009-10-23', NULL, 'https://naver.me/5eUnsD1m', NULL, '영업시간: 월,화,수,목,금 10:00-20:00(접수마감 19:00)
토 10:00-18:00(접수마감 17:00)
휴게시간 13:00-14:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(684, 'f40f2fb3-f1a6-5470-88f1-73d004dade2d', '서울', '서울특별시', NULL, '서초구', '디아나동물병원', '06682', '서울특별시 서초구 방배로 119, 1층 (방배동)', '서울특별시 서초구 방배동 925-8', '02-521-9010', '321000001020100001', '2010-04-02', NULL, 'https://naver.me/xCB7YVnX', NULL, '영업시간: 월,화,수,목,금 10:00-20:00
토 10:00-18:00
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://blog.naver.com/mokujin621', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(685, '5962b1f2-3c08-5849-94f2-f66ed4f02ac5', '서울', '서울특별시', NULL, '서초구', '반려동물의료센터 다울', '06687', '서울특별시 서초구 효령로 95, 우성빌딩 1층 (방배동)', '서울특별시 서초구 방배동 915-10 우성빌딩', '02-3473-0911', '321000001020100005', '2010-09-17', NULL, 'https://naver.me/5k7fcxDK', NULL, '영업시간: 월,화,수,목,금,토 10:00-21:00
매주 일요일 정기휴무
비고: https://blog.naver.com/daul-ah', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(686, 'c1e404c0-49e6-53a6-a18f-78fa36e05bdb', '서울', '서울특별시', NULL, '서초구', '24시 예스 동물병원', '06544', '서울특별시 서초구 잠원로 24 (반포동,반포자이프라자 133호)', '서울특별시 서초구 반포동 20-45 반포자이프라자 133호', '02-534-3475', '321000001020110002', '2011-10-07', NULL, 'https://naver.me/GQ194NSU', NULL, '영업시간: 월,화,수,목,금,토 11:00-19:00
매주 일요일 정기휴무
비고: https://blog.naver.com/numberhana', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(687, 'd5f14863-8a26-5661-a6bc-5e026905eeeb', '서울', '서울특별시', NULL, '서초구', '반포자이동물병원', '06544', '서울특별시 서초구 사평대로45길 10-25 (반포동)', '서울특별시 서초구 반포동 20-51 베리스타운102/108호', '02-3476-3535', '321000001020110003', '2011-12-08', NULL, 'https://naver.me/FTXZI5Zr', NULL, '영업시간: 월,화,수,목,금 10:00-19:00
토 10:00-18:00
매주 일요일 정기휴무
비고: https://blog.naver.com/bxiah', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(688, 'bfb5db08-ab97-5201-af1a-5f824e2b07eb', '서울', '서울특별시', NULL, '서초구', '하나동물병원', '137160', NULL, '서울특별시 서초구 신원동 412-5 힐스테이트서초잰트리스 103호', '02-574-0511', '321000001020120001', '2012-03-19', NULL, 'https://naver.me/FQyilUAm', NULL, '영업시간: 월,화,수,목,금 10:30-19:30
토 10:00-19:00
매주 일요일 정기휴무
비고: https://blog.naver.com/hanaah80', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(689, '3056520b-d8e1-56c4-812e-ac0856897602', '서울', '서울특별시', NULL, '서초구', '닥터펫 동물병원', '06771', '서울특별시 서초구 매헌로 16, 지하1층 (양재동, 이마트 양재점)', '서울특별시 서초구 양재동 215 이마트 양재점 지하1층', '02-577-6125', '321000001020130001', '2013-02-28', NULL, 'https://naver.me/5qDWZLmR', NULL, '영업시간: 월,화,수,목,금,토,일 10:00-20:00
휴게시간 13:00-14:00', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(690, '9585ec3c-8be0-5e80-8076-428c6d77c3e7', '서울', '서울특별시', NULL, '서초구', '꿈꾸는동물병원', '06599', '서울특별시 서초구 서초중앙로 224, 129호 (반포동)', '서울특별시 서초구 반포동 1341', '02-592-0202', '321000001020130002', '2013-03-07', NULL, 'https://naver.me/57ViV93a', NULL, '영업시간: 월,목,금,토 10:00-19:00
화 10:00-21:00
수 14:00-19:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(691, 'e2e63a24-158d-5fbd-bc43-5633310a889c', '서울', '서울특별시', NULL, '서초구', '에이블동물병원', '06740', '서울특별시 서초구 바우뫼로 211, 송지빌딩 1,2층 (양재동)', '서울특별시 서초구 양재동 4-14 송지빌딩', '02-2058-1882', '321000001020130003', '2013-03-27', NULL, 'https://naver.me/Ge7aG13h', NULL, '영업시간: 월,화,수,목,금 10:00-21:00
토,공휴일 10:00-19:00
일 10:00-16:00
휴게시간 12:00-13:00
비고: https://www.ableah.com/
 https://pf.kakao.com/_exebxjn
 https://www.instagram.com/ah_able
 https://blog.naver.com/ableah', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(692, 'a96f615e-824e-5eb0-8890-62d4ec2c2a59', '서울', '서울특별시', NULL, '서초구', '아델동물병원', '06671', '서울특별시 서초구 반포대로 45, 1층 (서초동, 명정빌딩)', '서울특별시 서초구 서초동 1534-2 명정빌딩', '02-522-0222', '321000001020130005', '2013-08-20', NULL, 'https://naver.me/GAL2uzCG', NULL, '영업시간: 월 10:00-19:30
화,수,목,금,토 11:00-20:00
휴게시간 13:00-14:00
공휴일 11:00-18:00
휴게시간 12:00-13:00
매주 일요일 정기휴무
비고: https://blog.naver.com/adel0222', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(693, 'ce6d121f-111c-5ffd-9493-34633cb0472f', '서울', '서울특별시', NULL, '서초구', '동물제중원금손이동물병원', '06624', '서울특별시 서초구 사임당로 143, 208호 (서초동)', '서울특별시 서초구 서초동 1332-4 208호', '02-581-5500', '321000001020130006', '2013-09-09', NULL, 'https://naver.me/xAF7xsIC', NULL, '영업시간: 월,화,수,목,금 10:00-18:30(접수마감 17:00)
토 10:00-18:00(접수마감 16:30)
휴게시간 12:30-14:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(694, '771a0a4d-09e9-5930-ab5e-b952b6ebc81f', '서울', '서울특별시', NULL, '서초구', '한나동물병원', '06553', '서울특별시 서초구 방배로 269, 109호 (방배동)', '서울특별시 서초구 방배동 758-2', '02-595-8875', '321000001020140001', '2014-02-20', NULL, 'https://naver.me/xcnDdAxA', NULL, '영업시간: 월,화,수,목,금 10:00-20:00
토 10:00-18:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(695, 'ea41e777-5db9-59dc-9f97-9297c5eee245', '서울', '서울특별시', NULL, '서초구', '서초힐스동물병원', '06764', '서울특별시 서초구 태봉로2길 30 (우면동)', '서울특별시 서초구 우면동 737 서초네이처힐 6단지 상가 104호', '0507-1409-7593', '321000001020140003', '2014-10-08', NULL, 'https://naver.me/Fm3R49YP', NULL, '영업시간: 월,화,수,목,금 10:00-19:00(접수마감 18:00)
토 10:00-17:00(접수마감 16:00)
휴게시간 13:00-14:00
매주 일요일 정기휴무
추가 전화번호: 02-574-7582
비고: https://blog.naver.com/hillsah', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(696, '0584ffac-259d-5c0a-b5fa-7dfc3e3b0262', '서울', '서울특별시', NULL, '서초구', '헬릭스동물메디컬센터 서초 본원', '06546', '서울특별시 서초구 신반포로 162, 르본시티 2층 (반포동)', '서울특별시 서초구 반포동 19-1 르본시티 2층', '02-2135-9119', '321000001020150001', '2015-06-02', NULL, 'https://naver.me/FN7XoJK9', NULL, '영업시간: 월,화,수,목,금,토,일 00:00-24:00
비고: https://www.helix-amc.com/seocho
https://blog.naver.com/helix_amc
https://www.instagram.com/helix_amc/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(697, 'c57398ad-6466-56b9-8357-cd1feabe3675', '서울', '서울특별시', NULL, '서초구', 'VIP동물의료센터 서초점', '06691', '서울특별시 서초구 동작대로 36, 대광빌딩 1,2층 (방배동)', '서울특별시 서초구 방배동 442-3 대광빌딩 1,2층', '02-525-3102', '321000001020160003', '2016-07-25', NULL, 'https://naver.me/5LHM67sj', NULL, '영업시간: 월 10:00-24:00
화,수,목,금,토 00:00-24:00
일 00:00-22:00
비고: https://www.vipah.co.kr/kr/medical/branches/seocho
 https://blog.vipah.co.kr/
 https://blog.naver.com/vipah
https://www.youtube.com/@vip0024
https://www.instagram.com/vip_amc/
 https://www.tiktok.com/@vipamc
 https://blog.naver.com/lion16171
 https://pf.kakao.com/_FYHsT', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(698, '9a77d11a-0122-5e0d-9a84-634d2f01e4f5', '서울', '서울특별시', NULL, '서초구', '신세계동물병원', '06547', '서울특별시 서초구 반포대로 287, 래미안퍼스티지 중심상가 1층 143호 (반포동)', '서울특별시 서초구 반포동 18-3 래미안퍼스티지 중심상가 143호', '02-537-7412', '321000001020180001', '2018-04-06', NULL, 'https://naver.me/GfCSmDUo', NULL, '영업시간: 월,화,수,목,금 09:30-19:00
휴게시간 13:00-14:00
토 09:30-15:00
매주 일요일, 법정공휴일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(699, '0a9c9344-e03a-5154-ae84-a653a41d477e', '서울', '서울특별시', NULL, '서초구', '심바동물병원', '06675', '서울특별시 서초구 서초대로4길 4, 대진빌딩 1층 (방배동)', '서울특별시 서초구 방배동 951-3 대진빌딩', '02-523-0275', '321000001020180004', '2018-05-09', NULL, 'https://naver.me/GzEoAkZW', NULL, '영업시간: 월,화,수,목,금,토,일 10:00-19:00(접수마감 18:30)
휴게시간 12:30-13:30', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(700, 'a9ce9e88-2984-5fe7-846e-6440946e044c', '서울', '서울특별시', NULL, '서초구', '해뜨는동물병원해질녘책방', '06523', '서울특별시 서초구 신반포로 257, 뉴타운 지하1층 (잠원동)', '서울특별시 서초구 잠원동 58-24 뉴타운', '02-536-6469', '321000001020180005', '2018-06-08', NULL, 'https://naver.me/FsRjlrWX', NULL, '영업시간: 월,화,수,목,금 10:00-18:00(접수마감 17:30)
토 10:00-15:00(접수마감 14:30)
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now);

INSERT INTO `_hospital_seoul_seed_1113` (`id`, `uuid`, `region`, `si`, `gun`, `gu`, `name`, `zip_code`, `road_address`, `lot_address`, `tel`, `mgmt_no`, `licensed_at`, `business_no`, `homepage_url`, `logo_url`, `remark`, `latitude`, `longitude`, `geohash`, `created_at`, `updated_at`) VALUES
(701, 'e45e6395-ec1c-5157-9a97-624d24fc09ef', '서울', '서울특별시', NULL, '서초구', '헤이븐동물병원', '06560', '서울특별시 서초구 동광로 15, 1층 (방배동)', '서울특별시 서초구 방배동 2100', '02-532-5119', '321000001020180006', '2018-08-14', NULL, 'https://naver.me/Fk7HUKGt', NULL, '영업시간: 월,화,수,목,금 10:00-19:00(접수마감 18:30)
토 10:00-16:00(접수마감 15:30)
매주 일요일 정기휴무
비고: https://pf.kakao.com/_fxbxcyV
https://www.instagram.com/haven.animal.hospital', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(702, '45641a42-94de-5b62-9ee2-3cd355e4bc13', '서울', '서울특별시', NULL, '서초구', '이을동물병원', '06580', '서울특별시 서초구 서래로 18, 1층 (반포동)', '서울특별시 서초구 반포동 89-7', '02-593-7575', '321000001020180007', '2018-11-09', NULL, 'https://naver.me/GI3Y54fC', NULL, '영업시간: 월,화,수,금,토 10:00-19:00
휴게시간 13:00-14:00
목,일,공휴일 휴진
비고: https://www.ieulcacc.com/
https://blog.naver.com/ieulah
https://www.instagram.com/ieulvet', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(703, '727273a6-9d30-5ae8-bcfd-3009185e3c57', '서울', '서울특별시', NULL, '서초구', '유림동물안과병원', '06524', '서울특별시 서초구 강남대로 631, 1층 (잠원동, 크레신타워)', '서울특별시 서초구 잠원동 8-24 크레신타워 1층', '02-593-1045', '321000001019950001', '1995-07-01', NULL, 'https://naver.me/xeAdvo4D', NULL, '영업시간: 월,화,수,목,금,토 09:00-19:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(704, 'bb6592dd-f6a7-5532-b26f-ddcd680bb489', '서울', '서울특별시', NULL, '서초구', '남서울동물병원', '06585', '서울특별시 서초구 서초대로25길 99 (방배동)', '서울특별시 서초구 방배동 811-9', '02-582-2186', '321000001019970001', '1997-01-17', NULL, 'https://naver.me/F1rxXnCE', NULL, '영업시간: 월,화,수,목,금,토,일 09:00-19:00', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(705, 'fb34c437-e185-5beb-8323-bd2811e90083', '서울', '서울특별시', NULL, '서초구', '서초동물병원', '06643', '서울특별시 서초구 효령로57길 4 (서초동)', '서울특별시 서초구 서초동 1603-66', '02-582-2357', '321000001019980001', '1998-01-12', NULL, 'https://naver.me/FjbWglNY', NULL, '영업시간: 월,화,수,목,금,토 10:00-19:00
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://seochoan1988.imweb.me/
https://blog.naver.com/seochoan
https://youtube.com/@seochoanimalhospital?si=1caNAmEuwV6M-Ta4', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(706, '5b7541f4-99ef-5ac0-8f54-e32b77e516ab', '서울', '서울특별시', NULL, '서초구', '서이동물병원', '06624', '서울특별시 서초구 사임당로 139, 104호 (서초동)', '서울특별시 서초구 서초동 1332-7', '0507-1399-0220', '321000001019990002', '1999-03-06', NULL, 'https://naver.me/GxkzgVfH', NULL, '영업시간: 월,화,수,목,금 09:00-18:00(접수마감 17:30)
토 09:00-12:30(접수마감 12:00)
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(707, '03a39cc0-b8c5-5d5a-93a4-20977a3bb990', '서울', '서울특별시', NULL, '서초구', '신반포동물병원', '06600', '서울특별시 서초구 서초중앙로 188, 지하에이층 132호 (서초동, 아크로비스타)', '서울특별시 서초구 서초동 1685-3 아크로비스타', '02-537-0075', '321000001019990003', '1999-05-04', NULL, 'https://naver.me/G4Wc7qez', NULL, '영업시간: 월,화,수,목,금 10:00-20:00
토 10:00-18:00
휴게시간 12:30-13:30
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(708, 'f09e7e6d-fb56-56e8-9edb-c7cc1d3c727e', '서울', '서울특별시', NULL, '서초구', '레스펫동물병원', '06739', '서울특별시 서초구 논현로 173, 동리빌딩 1층 (양재동)', '서울특별시 서초구 양재동 2-43 동리빌딩', '02-575-0855', '321000001020000001', '2000-02-21', NULL, 'https://naver.me/Fr7QnhZb', NULL, '영업시간: 월,화,수,목,금 10:00-19:00(접수마감 18:30)
토 10:00-17:00(접수마감 16:30)
휴게시간 13:00-14:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(709, '6082479f-7312-5a03-bd9a-a27b9a6ccd01', '서울', '서울특별시', NULL, '서초구', '라파엘동물병원', '06536', '서울특별시 서초구 강남대로 525-3 (반포동)', '서울특별시 서초구 반포동 722-29', '02-3444-7509', '321000001020000006', '2000-07-11', NULL, 'https://naver.me/xrSRct1v', NULL, '영업시간: 월,화,목,금 10:30-20:30
수 10:30-20:00
토 10:30-18:00
일 11:30-18:00
매달 4번째 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(710, '4c4e5a2b-3f69-5ac9-b62e-1dbff79f7032', '서울', '서울특별시', NULL, '서초구', '방배한강동물병원', '06585', '서울특별시 서초구 방배로 204 (방배동)', '서울특별시 서초구 방배동 811-11', '0507-1387-7668', '321000001020010005', '2001-12-17', NULL, 'https://naver.me/xiqeiZcs', NULL, '영업시간: 월,화,수,목,금 10:00-19:00(접수마감 18:30)
토,일 10:00-18:00(접수마감 17:30)
휴게시간 12:00-13:00
비고: https://pf.kakao.com/_HxhNuu', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(711, '7d397d50-72d0-578e-b0ee-9c38cfd52035', '서울', '서울특별시', NULL, '서초구', '수동물병원', '06560', '서울특별시 서초구 방배중앙로 149 (방배동)', '서울특별시 서초구 방배동 790-27', '02-534-9773', '321000001020030002', '2003-01-13', NULL, 'https://naver.me/xFLiT2L1', NULL, NULL, NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(712, '977787b8-86ca-5989-8fab-e87ce9736977', '서울', '서울특별시', NULL, '서초구', '내방동물병원', '06664', '서울특별시 서초구 서초대로 108, 2층 (방배동)', '서울특별시 서초구 방배동 898-1', '02-3473-8275', '321000001020030003', '2003-02-04', NULL, 'https://naver.me/GYC6k49F', NULL, '영업시간: 월,화,수,목,금,토 09:00-22:00
일 09:00-20:00(접수마감 19:30)
비고: https://blog.naver.com/365pet119', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(713, 'e32e5e63-29f5-5baa-bb5d-61f6e6c87a3f', '서울', '서울특별시', NULL, '서초구', '메디펫 동물병원', '06727', '서울특별시 서초구 효령로 384 (서초동)', '서울특별시 서초구 서초동 1343-1', '02-586-7501', '321000001020030011', '2003-12-01', NULL, 'https://naver.me/xnhwyT4l', NULL, '영업시간: 월,수,목,금 10:00-19:00
토,일 10:00-18:00
휴게시간 13:00-14:00
매주 화요일 정기휴무
비고: https://vetstem-solution.com/37
https://medipet-vh.com/
https://www.instagram.com/medipet.vh', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(714, '12aa5020-f0e0-5b6a-9831-b907a02aae2c', '서울', '서울특별시', NULL, '서초구', '우면동물병원', '06762', '서울특별시 서초구 바우뫼로7길 8, 우면종합상가 201호 (우면동)', '서울특별시 서초구 우면동 66-2 우면종합상가 201호', '02-578-7572', '321000001020040004', '2004-03-08', NULL, 'https://naver.me/FbVQZaBo', NULL, '비고: https://drmpet.com/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(715, 'ca8e4e47-eca6-5e38-ad2a-cc6374cf050e', '서울', '서울특별시', NULL, '서초구', '사랑의동물병원', '06777', '서울특별시 서초구 마방로6길 18 (양재동)', '서울특별시 서초구 양재동 257-2', '02-577-7475', '321000001020040005', '2004-03-16', NULL, 'https://naver.me/xhzSQB5X', NULL, '비고: https://cafe.daum.net/sarangah', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(716, '846f5eef-40b3-55ec-ad5b-8680a1d73aad', '서울', '서울특별시', NULL, '서초구', '한동물병원', '06784', '서울특별시 서초구 동산로 66 (양재동)', '서울특별시 서초구 양재동 377-4', '0507-1467-3694', '321000001020040006', '2004-03-22', NULL, 'https://naver.me/xq3KIbFO', NULL, '영업시간: 월,화,수,목,금 10:00-18:30(접수마감 18:00)
휴게시간 13:00-14:00
토 10:00-16:00(접수마감 15:30)
매주 일요일 정기휴무
비고: http://blog.naver.com/hanspet3690', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(717, 'e0d4e6e2-b2e9-5c1f-96c9-8f44c507f9d1', '서울', '서울특별시', NULL, '서초구', '이상록동물병원', '06518', '서울특별시 서초구 잠원로8길 25 신반포스퀘어상가 1층 119호 (잠원동)', '서울특별시 서초구 잠원동 57-20', '02-533-5505', '321000001020040009', '2004-04-14', NULL, 'https://naver.me/xeAZXeJv', NULL, '영업시간: 월,화,수,목,금 10:00-19:00
휴게시간 13:00-14:00
토 10:00-15:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(718, 'c86c1822-eb23-5b69-b64a-b0d3bc3124cb', '서울', '서울특별시', NULL, '서초구', '다니엘동물병원', '06709', '서울특별시 서초구 효령로 214, 삼양빌딩 2층 (서초동)', '서울특별시 서초구 서초동 1486-2 삼양빌딩', '02-585-0087', '321000001020050004', '2005-12-30', NULL, 'https://naver.me/5CWMJD8X', NULL, '영업시간: 월,화,수,목,금 10:00-19:00(접수마감 18:30)
토 10:00-18:00(접수마감 17:30)
매주 일요일 정기휴무
비고: https://pf.kakao.com/_xdjxfiK', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(719, 'c30ba846-9e4b-56cf-b623-9e4080171d01', '서울', '서울특별시', NULL, '서초구', '교대동물병원', '06606', '서울특별시 서초구 서초대로 325, 1층 (서초동)', '서울특별시 서초구 서초동 1690-2 영문빌딩 1층', '02-596-1175', '321000001020060001', '2006-02-21', NULL, 'https://naver.me/Gj6PHtQD', NULL, '영업시간: 월,화,수,목,금,토 10:30-19:00(접수마감 18:00)
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: http://pf.kakao.com/_lNFxnG
http://blog.naver.com/kyodaeah', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(720, 'cf646dc5-3bae-533e-8bac-97a5e8dee703', '서울', '서울특별시', NULL, '서초구', '동물병원 그린숲', '06526', '서울특별시 서초구 강남대로 589, 멀버리힐스 제1동 제지2층 제더블유 126-1호 (잠원동)', '서울특별시 서초구 잠원동 27-2 멀버리힐스 제1동 제지2층 제더블유 126-1호', '02-544-7582', '321000001020190002', '2019-07-18', NULL, 'https://naver.me/xHgtKMDA', NULL, '영업시간: 월,화,목,금 10:00-19:00(접수마감 18:00)
토 10:00-13:00(접수마감 12:00)
매주 수,일요일 정기휴무
비고: https://blog.naver.com/dr_vet', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(721, '781d02d0-8818-5aeb-ac29-5775e4353d51', '서울', '서울특별시', NULL, '강남구', '클라리티 동물치과병원', '06104', '서울특별시 강남구 학동로 208, 용문빌딩 2층 202호 (논현동)', '서울특별시 강남구 논현동 208 용문빌딩 2층 202호', '02-2038-7889', '322000001020260002', '2026-03-12', NULL, 'https://naver.me/5reQbNoR', NULL, '영업시간: 월,화,일 10:00-19:00(접수마감 18:30)
휴게시간 13:00-14:00
수 13:00-22:00(접수마감 21:30)
휴게시간 17:00-18:00
토 16:00-21:00(접수마감 20:30)
매주 목,금 정기휴무
비고: https://www.clarity-vetdental.kr/
https://blog.naver.com/clarity-vetdental
https://www.instagram.com/clarity_vetdental_clinic', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(722, 'a312a126-fdbc-5d6a-9056-ee27eb0939d5', '서울', '서울특별시', NULL, '강남구', '늘서울피부과동물병원', '06122', '서울특별시 강남구 논현로 607, 신양빌딩 3층 (논현동)', '서울특별시 강남구 논현동 192-6 신양빌딩', '0507-1365-3652', '322000001020260003', '2026-08-27', NULL, 'https://naver.me/5hoSuNKL', NULL, '영업시간: 월 09:30-13:00(접수마감 12:00)
화,수,목,금,토,일 09:30-18:30(접수마감 17:30)
휴게시간 13:00-14:00
비고: https://neulseoul.mycafe24.com/
https://blog.naver.com/neulseoul
https://www.instagram.com/neulseoul', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(723, '323add7b-2ef2-5fc6-9bfb-c9cfb10dcf7b', '서울', '서울특별시', NULL, '강남구', '원동물병원', '06195', '서울특별시 강남구 역삼로 459, 한상빌딩 1층 (대치동)', '서울특별시 강남구 대치동 903-12 한상빌딩', '02-555-6835', '322000001020170004', '2017-04-05', NULL, 'https://naver.me/xgNf4ws6', NULL, '영업시간: 월,화,수,목,금 10:00-18:30(접수마감 18:00)
토 10:00-13:30(접수마감 13:00)
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(724, '4d17b3be-8a9f-589b-b17a-bdd319aec3a1', '서울', '서울특별시', NULL, '강남구', '메이트 동물병원', '06018', '서울특별시 강남구 압구정로 332 (신사동, 1층,2층)', '서울특별시 강남구 신사동 660-7 1층,2층', '0507-1418-6303', '322000001020170005', '2017-07-14', NULL, 'https://naver.me/513NMtvH', NULL, '영업시간: 월,화,수,목,금,토,일 09:30-20:30(접수마감 20:25)
비고: https://blog.naver.com/mateah', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(725, '41beb050-c5e5-5578-8d9c-f9af6341e033', '서울', '서울특별시', NULL, '강남구', 'SNC동물메디컬센터', '06224', '서울특별시 강남구 논현로 416, 1층 (역삼동, 운기빌딩)', '서울특별시 강남구 역삼동 727-8 1층', '0507-1364-7583', '322000001020170006', '2017-08-17', NULL, 'https://naver.me/57VfuRIu', NULL, '영업시간: 월,화,수,목,금,토,일 00:00-24:00
비고: http://www.sncamc.co.kr
https://pf.kakao.com/_xekCWxj
https://blog.naver.com/sncamc
https://www.instagram.com/sncamc/
https://youtube.com/@neveroff_by_sncamc?si=dQfacmcHiKAQlcEG', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(726, '8331ab51-9f7e-50a4-bcb2-7b806a196902', '서울', '서울특별시', NULL, '강남구', '나은동물병원', '06306', '서울특별시 강남구 개포로 243, 101호 (개포동, 흥진빌딩)', '서울특별시 강남구 개포동 1259-4 101호', '02-577-7582', '322000001020170007', '2017-09-01', NULL, 'https://naver.me/xQeDcHM0', NULL, '영업시간: 월,화,수,목,금 09:30-19:00
토 09:30-17:00
휴게시간 12:00-13:00
매주 일요일 정기휴무
비고: https://blog.naver.com/naeun-ah', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(727, '0182c91e-1396-5296-b600-8a08edac041b', '서울', '서울특별시', NULL, '강남구', '아크리스동물의료센터', '06170', '서울특별시 강남구 봉은사로104길 10, 3층 (삼성동, 동화빌딩)', '서울특별시 강남구 삼성동 160-21 3층', '02-583-7582', '322000001020170008', '2017-09-29', NULL, 'https://naver.me/GTnJYGm9', NULL, '영업시간: 월,화,금,토 10:00-19:00(접수마감 18:00)
휴게시간 12:30-13:30
매주 수,목,일요일 정기휴무
비고: https://acrisamc.co.kr/
https://www.instagram.com/acrisah_animal_hospital', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(728, '4a556764-2306-5bf0-8e60-f633eded4dbb', '서울', '서울특별시', NULL, '강남구', '서울동물의료센터', '06200', '서울특별시 강남구 역삼로 426, 1,2층 (대치동)', '서울특별시 강남구 대치동 909-5 1,2층', '02-566-8211', '322000001020170009', '2017-11-10', NULL, 'https://naver.me/GOP1iRjo', NULL, '영업시간: 월,화,수,목,금,토,일 10:30-21:00
휴게시간 12:00-14:00', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(729, '0496c50c-3331-5110-973a-0b1942a3b1bb', '서울', '서울특별시', NULL, '강남구', 'OK동물병원', '06218', '서울특별시 강남구 도곡로51길 4, 역삼프라자 1층 (역삼동)', '서울특별시 강남구 역삼동 766-20 역삼프라자', '02-569-7582', '322000001020170010', '2017-12-06', NULL, 'https://naver.me/IFg4Tc1G', NULL, '영업시간: 월,화,수,목,금,토,일 09:00-19:00(접수마감 18:30)
휴게시간 13:00-14:00
비고: https://www.okamc.co.kr/ 
https://blog.naver.com/24okamc', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(730, '7c331e1e-351e-54af-ab46-98a0752dcbb5', '서울', '서울특별시', NULL, '강남구', '봄사랑동물병원', '06004', '서울특별시 강남구 압구정로29길 68, 2층 203호 (압구정동, 현대아파트)', '서울특별시 강남구 압구정동 455 상가 제2층 203호', '02-6951-4327', '322000001020180002', '2018-05-14', NULL, 'https://naver.me/FDn7azwu', NULL, '영업시간: 월,화,수,목,금 10:00-19:00
토 10:00-17:30
일 10:00-15:30
비고: https://blog.naver.com/bomsarangah', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(731, 'a3a4ac95-bca4-5eb8-aeb9-da752fef91d6', '서울', '서울특별시', NULL, '강남구', '혜민동물병원', '06092', '서울특별시 강남구 봉은사로57길 59, 대호빌딩 1층 (삼성동)', '서울특별시 강남구 삼성동 10-25 대호빌딩 1층', '02-454-8275', '322000001020180003', '2018-06-01', NULL, 'https://naver.me/FtThyLxY', NULL, '영업시간: 월,수,토,일 12:00-17:00
화,목 13:30-21:00
금 14:00-17:00
비고: https://booking.kakao.com/detail/ticketStore/24454
https://blog.naver.com/hyeminpet
https://cafe.naver.com/anapam
https://www.instagram.com/hyemin_animal_hospital
https://www.facebook.com/hanimalhospital/
https://youtube.com/@hyemin_animalhospital?si=RiiyUYIXcPeYdNkk', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(732, '779d6a03-2581-5e62-a0e9-e6d0e3c942f8', '서울', '서울특별시', NULL, '강남구', '신사동물병원', '06047', '서울특별시 강남구 도산대로 206, 진성빌딩 (논현동)', '서울특별시 강남구 논현동 59-5 진성빌딩', '02-549-4505', '322000001020180004', '2018-07-12', NULL, 'https://naver.me/xRhr54JC', NULL, '영업시간: 월,화,수,목,금,토,일 09:00-22:00
비고: https://www.sinsa24ah.co.kr/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(733, 'f1dff32d-365c-548c-8ad2-59220cf36fd0', '서울', '서울특별시', NULL, '강남구', '튼튼동물병원', '06001', '서울특별시 강남구 압구정로 151, 상가 1동 201호 (압구정동, 현대아파트)', '서울특별시 강남구 압구정동 426 현대아파트 상가 1동 201호', '02-549-9773', '322000001020190001', '2019-01-14', NULL, 'https://naver.me/GL8ZFOMb', NULL, '영업시간: 화,수,목,금 10:00-18:00
토 10:00-16:30
매주 월,일요일 정기휴무
비고: https://blog.naver.com/vetmsh
https://www.instagram.com/tuntun_moon/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(734, '6dd3c990-483c-5112-8b7d-33c33cdbe18a', '서울', '서울특별시', NULL, '강남구', '하나카동물병원', '06250', '서울특별시 강남구 역삼로 138, 동광빌딩 1층 (역삼동)', '서울특별시 강남구 역삼동 834-45 동광빌딩 1층', '02-566-5852', '322000001020190002', '2019-02-01', NULL, 'https://naver.me/FLyvtuWm', NULL, '영업시간: 월,수,금 08:00-16:00
 화,목 12:00-20:00
 토,공휴일 09:00-14:00
 매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(735, '7eebd2d4-4fdd-56f9-a376-ee5d227c5d05', '서울', '서울특별시', NULL, '강남구', '에이드동물병원', '06032', '서울특별시 강남구 논현로 813, 영석빌딩 지하1층,1층 (신사동)', '서울특별시 강남구 신사동 586-3 영석빌딩', '0507-1340-4975', '322000001020190003', '2019-06-01', NULL, 'https://naver.me/5UEc7keh', NULL, '영업시간: 월,화,수,목,금,토,일 00:00-24:00
비고: https://pf.kakao.com/_xexbxgZn
https://blog.naver.com/angelmeo1
https://www.instagram.com/24aidah_
https://youtube.com/@aidamc?si=zEQBDzV-tS2a63Oi', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(736, '85b75505-f094-5e0b-b4f3-cd9705e9a4b5', '서울', '서울특별시', NULL, '강남구', '대치동물메디컬센터', '06282', '서울특별시 강남구 도곡로 520, 무진빌딩 1층 (대치동)', '서울특별시 강남구 대치동 990-1 무진빌딩', '0507-1467-8275', '322000001020190004', '2019-09-20', NULL, 'https://naver.me/GYDnGCu6', NULL, '영업시간: 월,화,수,목,금,토,일 00:00-24:00
비고: https://www.damc.co.kr/
https://blog.naver.com/muruben-daechi
https://www.instagram.com/muruben_daechi
https://www.facebook.com/MurubenDaechi', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(737, '64682c82-0376-5c55-81ae-3d0d6b8124ec', '서울', '서울특별시', NULL, '강남구', '청담리덴 동물치과병원', '06071', '서울특별시 강남구 영동대로128길 15 아크로 삼성 상가 102호 (삼성동)', '서울특별시 강남구 삼성동 79', '0507-1436-2884', '322000001020190005', '2019-11-10', NULL, 'https://naver.me/GPdH95az', NULL, '영업시간: 월,화,수,금,09:30-18:30(접수마감 18:25)
휴게시간 13:00-14:00
토 09:30-17:30(접수마감 17:25)
매주 목요일, 일요일 정기휴무
비고: http://www.redental.co.kr/
https://pf.kakao.com/_YSigT
https://blog.naver.com/animaldentist
https://www.instagram.com/animaldentist', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(738, '3e4c240e-80ed-5976-b577-295014936d77', '서울', '서울특별시', NULL, '강남구', '아이힐동물병원', '06253', '서울특별시 강남구 도곡로 115, 거암빌딩 2층 (역삼동)', '서울특별시 강남구 역삼동 838-9 거암빌딩', '0507-1317-3375', '322000001020200001', '2020-01-29', NULL, 'https://naver.me/Gq8Siv0B', NULL, '영업시간: 월,화,수,목,금 09:30-19:00
토 09:00-18:30
휴게시간 12:00-13:00
매주 일요일 정기휴무
비고: https://ihealhospital.online/
https://blog.naver.com/iamah2020', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(739, 'b5809061-bb8a-54cd-b171-fbd58b2743ba', '서울', '서울특별시', NULL, '강남구', '커비동물병원', '06114', '서울특별시 강남구 강남대로122길 47, 보령빌딩 1층 104호 (논현동)', '서울특별시 강남구 논현동 159-23 보령빌딩 104호', '0507-1395-8960', '322000001020200003', '2020-05-21', NULL, 'https://naver.me/Fmf5F2cp', NULL, '영업시간: 월,화,수,목,금 10:30-18:30
토 10:30-13:00
매주 일요일 정기휴무
비고: https://blog.naver.com/ucla4332
https://www.instagram.com/kerby_vetclinic', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(740, 'ee1dd457-b17d-54bd-b4ed-9fe404e882dd', '서울', '서울특별시', NULL, '강남구', '스마트 정형외과 신경외과 동물병원', '06026', '서울특별시 강남구 도산대로 213, 2층 (신사동)', '서울특별시 강남구 신사동 587-13 2층', '0507-1313-0279', '322000001020200005', '2020-12-02', NULL, 'https://naver.me/FsRsWdjj', NULL, '영업시간: 월,화,수,목,금,토,일 10:00-19:00
비고: https://pf.kakao.com/_yhxeSG
https://smart0279.co.kr/
https://blog.naver.com/smart0279
https://www.instagram.com/smart_0279
https://youtube.com/@smartah0279?si=pl7HDoxGcrX0petv', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(741, '9a16087f-520a-596c-9ae2-800530d56be0', '서울', '서울특별시', NULL, '강남구', '임재성동물의료센터', '06342', '서울특별시 강남구 일원로9길 74, 1층, 지하1층 (일원동)', '서울특별시 강남구 일원동 645-11 1층, 지하1층', '0507-1453-7582', '322000001020200006', '2020-12-16', NULL, 'https://naver.me/xAFCLUZo', NULL, '영업시간: 월,화,수,목,금,토 10:00-19:00
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://blog.naver.com/ljsamc
https://www.instagram.com/ljsamc
https://youtube.com/@ljsamc?si=c8k2zhWRGiCz5dya', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(742, '6478d92d-6ac9-5209-853a-9ae827ca1e02', '서울', '서울특별시', NULL, '강남구', 'VIP동물한방재활의학센터byDr신사경', '06068', '서울특별시 강남구 삼성로133길 7, 베디베로스퀘어 7층 (청담동)', '서울특별시 강남구 청담동 46 베디베로스퀘어 7층', '02-6952-7524', '322000001020210001', '2021-04-01', NULL, 'https://naver.me/5tJtYMeT', NULL, '영업시간: 월,화,수,목,금,토,일 10:00-18:30(접수마감 17:30)
휴게식ㄴ 13:00-14:00
비고: https://www.animalrehab.co.kr/
https://www.vipah.co.kr/kr/medical/branches/animalehab
https://blog.naver.com/drshinrehab
https://www.instagram.com/vip_ani_acupuncture_rehab
https://www.youtube.com/@vip_ani_acupuncture_rehab', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(743, '93c4e348-290e-5b28-8a70-76144d580271', '서울', '서울특별시', NULL, '강남구', 'VIP동물의료센터 청담점', '06068', '서울특별시 강남구 삼성로133길 7, 베디베로스퀘어 2,3,4층 (청담동)', '서울특별시 강남구 청담동 46 베디베로스퀘어', '02-511-7522', '322000001020210002', '2021-04-10', NULL, 'https://naver.me/FzSZuuPJ', NULL, '영업시간: 월,화,수,목,금,토,일 00:00-24:00
휴게시간 13:00-14:00
비고: https://www.vipah.co.kr/kr/medical/branches/cheongdam
https://blog.naver.com/gkgurwhd20309
https://www.instagram.com/vip_amc/
https://www.youtube.com/@vip0024', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(744, '3a1b1cd9-24c7-56c3-8eac-f37875c44f0e', '서울', '서울특별시', NULL, '강남구', '놀로스퀘어', '06068', '서울특별시 강남구 삼성로133길 7, 베디베로스퀘어 5층 (청담동)', '서울특별시 강남구 청담동 46 베디베로스퀘어', '1644-8590', '322000001020210003', '2021-04-08', NULL, 'https://naver.me/5hua9siz', NULL, '영업시간: 월,화,수,목,금,토,일 10:00-19:00
휴게시간 13:00-14:00
비고: knollo.co.kr/content/reservation/item.html
https://www.instagram.com/knollo.square/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(745, 'b8006ed9-5917-55ef-9d15-58e4ca9ed8e4', '서울', '서울특별시', NULL, '강남구', '원성준영상의학과동물병원', '06256', '서울특별시 강남구 도곡로 167, 성우빌딩 2층 (역삼동)', '서울특별시 강남구 역삼동 799-25 성우빌딩 2층', '02-6204-7511', '322000001020250002', '2025-03-11', NULL, 'https://naver.me/xbA3ERTb', NULL, '영업시간: 월,화,수,목,금,토 10:00-19:00
매주 일요일 정기휴무
비고: https://blog.naver.com/vetdi', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(746, 'f5a8f99a-d729-5f26-a373-866f5ffbb128', '서울', '서울특별시', NULL, '강남구', '얼바인동물병원', '06370', '서울특별시 강남구 밤고개로 223, 강남센터뷰 103,104호 (자곡동)', '서울특별시 강남구 자곡동 670 강남센터뷰', '02-459-7515', '322000001020210005', '2021-05-17', NULL, 'https://naver.me/xeAd6gLs', NULL, '영업시간: 월,화,수,목,금 10:00-20:00(접수마감 19:00)
토 10:00-18:00(접수마감 17:00)
휴게시간 12:30-13:30
매주 일요일 정기휴무
비고: https://blog.naver.com/irvineahad
https://www.instagram.com/irvineah21?igsh=NTcwbnM2dHBkYmU5
https://www.instagram.com/irvine7515_?igsh=MTFzNzFob3gzbnk4Mg%3D%3D', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(747, '3f5c8e2f-0ad4-5f50-968a-63f823f739b3', '서울', '서울특별시', NULL, '강남구', '다랑동물병원', '06327', '서울특별시 강남구 삼성로 11, 상가동 103,104호 (개포동, 디에이치아너힐즈)', '서울특별시 강남구 개포동 1281 디에이치아너힐즈', '02-577-7579', '322000001020210006', '2021-09-04', NULL, 'https://naver.me/GoDEhNMT', NULL, '영업시간: 월,화,수,목,금 10:00-20:00(접수마감 12:30, 19:30)
토 10:00-19:00(접수마감 12:30, 18:30)
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://blog.naver.com/darangamc', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(748, 'd333c1bd-4484-567b-a628-df2f126ea0f5', '서울', '서울특별시', NULL, '강남구', '청담동물병원', '06055', '서울특별시 강남구 도산대로50길 13, 논현빌딩 3층 (논현동)', '서울특별시 강남구 논현동 95-16 논현빌딩', '02-543-4037', '322000001019910001', '1991-02-15', NULL, 'https://naver.me/FK5zRls2', NULL, '영업시간: 월,화,수,목,금 10:00-18:00
토 10:00-16:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(749, 'd4bc6578-f401-5ace-ad5b-a9c1f78e4e77', '서울', '서울특별시', NULL, '강남구', '자연동물병원', '06309', '서울특별시 강남구 개포로 260 (개포동)', '서울특별시 강남구 개포동 1211', '02-576-8275', '322000001019990002', '1999-04-24', NULL, 'https://naver.me/xjgGa8Mf', NULL, NULL, NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(750, '3c563aeb-25d1-5f78-80be-c414d5dd7a6d', '서울', '서울특별시', NULL, '강남구', '강남25시동물병원', '06053', '서울특별시 강남구 학동로 235, 로이빌딩 (논현동)', '서울특별시 강남구 논현동 90-6 로이빌딩', '0507-1430-8576', '322000001020000004', '2000-10-28', NULL, 'https://naver.me/FfetlqtP', NULL, NULL, NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(751, '7563184a-5b43-581d-a6f1-461f3786c4c8', '서울', '서울특별시', NULL, '강남구', '주주동물종합병원', '06198', '서울특별시 강남구 선릉로 412, 1층 (대치동)', '서울특별시 강남구 대치동 898-8 1층', '0507-1409-0975', '322000001020030006', '2003-04-24', NULL, 'https://naver.me/G7VuA7Gw', NULL, '영업시간: 월,화,수,목,금,토,일 09:00-21:00(접수마감 11:30, 20:30)
휴게시간 12:00-13:00
비고: https://www.instagram.com/zoozooanimalhospital?igsh=MW50dG85dHN6dDMxNw%3D%3D', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(752, 'a4c37220-0a92-5818-b91d-61f0d4a85de1', '서울', '서울특별시', NULL, '강남구', '서경석동물병원', '06343', '서울특별시 강남구 일원로 35, 남경빌딩 1층 (일원동)', '서울특별시 강남구 일원동 684 남경빌딩 1층', '0507-1356-0068', '322000001020030013', '2003-07-19', NULL, 'https://naver.me/xSFC30gM', NULL, '영업시간: 월,화,수,목,금 09:00-19:00
휴게시간 13:00-14:00
토 09:00-14:00
매주 일요일 정기휴무
비고: https://blog.naver.com/dr_seokyungsuk', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(753, 'dfcdab5e-b3dc-598e-a580-5a3ba1c0fd47', '서울', '서울특별시', NULL, '강남구', '우리집동물병원', '06274', '서울특별시 강남구 남부순환로 2737, 1층 (도곡동)', '서울특별시 강남구 도곡동 180-31 1층', '02-572-9300', '322000001020040007', '2004-05-07', NULL, 'https://naver.me/xLW9fD8b', NULL, NULL, NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(754, '907afba9-9e8a-5212-a0db-11bbaeb9fc97', '서울', '서울특별시', NULL, '강남구', '강남예치과동물병원', '06092', '서울특별시 강남구 선릉로126길 6(삼성동)', '서울특별시 강남구 삼성동 9-5 201호', '02-517-5585', '322000001020210007', '2021-09-27', NULL, 'https://naver.me/F0z264LM', NULL, '영업시간: 화,수,목,금,토 09:30-18:30
매주 월,일요일 정기휴무
비고: https://www.yeahdentalanimalclinic.com/
https://pf.kakao.com/_gxhuAb
https://litt.ly/yeah_dental_animalclinic
https://blog.naver.com/yeah_dental_clinic
https://www.instagram.com/yeah_dental_animalclinic', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(755, 'b03af0a9-4261-57dc-b68f-cccca23f2a6d', '서울', '서울특별시', NULL, '강남구', '디아동물병원', '06325', '서울특별시 강남구 선릉로4길 13, 2층 (개포동)', '서울특별시 강남구 개포동 158-8', '02-572-2772', '322000001020210008', '2021-12-09', NULL, 'https://naver.me/FIfRgJjC', NULL, '영업시간: 월,화,수,목,금 10:00-19:30(접수마감 19:00)
토 10:00-18:00(접수마감 17:00)
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://blog.naver.com/diah2112
https://www.instagram.com/dia__grooming', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(756, 'd4f3ddf3-b8a4-5c4a-a570-dde0d8fee17b', '서울', '서울특별시', NULL, '강남구', '나리울 동물병원', '06346', '서울특별시 강남구 영동대로 22, 5동 2층 518~519호 (일원동, 디에이치 자이 개포)', '서울특별시 강남구 일원동 743 디에이치 자이 개포', '02-423-5755', '322000001020210009', '2021-12-31', NULL, 'https://naver.me/xa5AWQHl', NULL, '영업시간: 월,화,수,목,금 10:00-19:00(접수마감 18:30)
휴게시간 13:00-14:00
토 10:00-14:00(접수마감 13:30)
매주 일요일 정기휴무
비고: https://blog.naver.com/nariulanimalhospit
https://www.instagram.com/nariul_animal_clinic', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(757, '831f3577-9175-539a-a593-cf9667c0d2b7', '서울', '서울특별시', NULL, '강남구', '동물치과병원메이', '06240', '서울특별시 강남구 테헤란로8길 46, 2층 (역삼동)', '서울특별시 강남구 역삼동 827-67', '02-797-4408', '322000001020220002', '2022-04-27', NULL, 'https://naver.me/xnh11z9W', NULL, '영업시간: 월,화,수,금,토 09:00-18:00(접수마감 17:30)
휴게시간 13:00-14:00
매주 목,일요일 정기휴무
비고: https://may-dentalvet.co.kr/
https://blog.naver.com/vetdh
https://www.instagram.com/may_hospital', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(758, 'fc8a8ca7-04e5-56cd-bad1-f17ab31e505e', '서울', '서울특별시', NULL, '강남구', '도킹어바웃 동물병원', '06313', '서울특별시 강남구 논현로 18, 지수빌딩 2층 (개포동)', '서울특별시 강남구 개포동 1191-4 지수빌딩', '0507-1355-7592', '322000001020220003', '2022-05-30', NULL, 'https://naver.me/xeAtlolU', NULL, '영업시간: 월,화,수,목,금 10:00-19:00(접수마감 18:30)
휴게시간 13:00-14:00
토 10:00-14:00(접수마감 13:30)
매주 일요일 정기휴무
비고: https://talk.naver.com/profile/c/dogkingah
https://blog.naver.com/dogkingah
https://www.instagram.com/dogkingabout', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(759, 'e5aedaae-a967-5d9a-8335-a3707a226e6d', '서울', '서울특별시', NULL, '강남구', 'VIP동물의료센터 청담점', '06068', '서울특별시 강남구 삼성로133길 7, 베디베로스퀘어 2층 (청담동)', '서울특별시 강남구 청담동 46 베디베로스퀘어 2층', '02-511-7522', '322000001020230001', '2023-02-13', NULL, 'https://naver.me/FzSZuuPJ', NULL, '영업시간: 월,화,수,목,금,토,일 00:00-24:00
휴게시간 13:00-14:00
비고: https://www.vipah.co.kr/kr/
https://blog.naver.com/gkgurwhd20309
https://www.instagram.com/vip_amc
https://youtube.com/@vip0024?si=FTH0tlKmklBq8oRg', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(760, 'b56ee9dc-949f-5686-82fc-8b6ab30c3573', '서울', '서울특별시', NULL, '강남구', '라퓨클레르 동물피부클리닉', '06010', '서울특별시 강남구 압구정로 445, 5층 502호 (청담동)', '서울특별시 강남구 청담동 100-17 502호', '0507-1480-0937', '322000001020230002', '2023-02-22', NULL, 'https://naver.me/xSFaBH33', NULL, '영업시간: 월,화,수,목,금,토,일 10:00-19:00(접수마감 18:30)
비고: https://animalskinclinic.co.kr/animalskinclinic.html
https://blog.naver.com/la_peau_claire
https://www.instagram.com/la_peau_claire/
https://youtube.com/@la_peau_claire?si=yQbRkOL72oM2ybTA', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(761, 'ca43c3f0-ae8c-54e9-bd03-6c9e01683001', '서울', '서울특별시', NULL, '강남구', '동물치과병원 케어덴', '06024', '서울특별시 강남구 언주로 813, 3층 (신사동)', '서울특별시 강남구 신사동 627-21 3층', '0507-1431-7522', '322000001020230003', '2023-06-22', NULL, 'https://naver.me/xdpF0sDW', NULL, '영업시간: 화,수,금,토 09:30-18:30
휴게시간 13:00-14:00
매주 월,목,일요일 정기휴무
비고: http://careden.kr/
https://blog.naver.com/sumidental
https://www.instagram.com/care.den?igshid=NTc4MTIwNjQ2YQ%3D%3D', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(762, '46152216-8180-529a-9e08-20a69cd40ab4', '서울', '서울특별시', NULL, '강남구', '헤이든동물병원', '06310', '서울특별시 강남구 언주로7길 6, 101,102,103,113호 (개포동, 개포자이르네)', '서울특별시 강남구 개포동 1283 개포자이르네', '02-6207-5551', '322000001020230005', '2023-08-04', NULL, 'https://naver.me/5qDjKgVH', NULL, '영업시간: 월,화,수,목,금 09:30-20:00(접수마감 19:00)
토 09:30-18:00(접수마감 17:00)
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://blog.naver.com/heydenamc
https://www.instagram.com/heyden_ah/
https://youtube.com/@heyden2023?si=HAtJtAGfAK5mTOBq', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(763, '390c8bea-eb07-5101-ba13-fb6ef1ccab0e', '서울', '서울특별시', NULL, '강남구', '디아크동물병원', '06040', '서울특별시 강남구 논현로149길 35, 402호 (논현동)', '서울특별시 강남구 논현동 10-5 402호', '0507-1395-3492', '322000001020230006', '2023-09-08', NULL, 'https://naver.me/5dup81D4', NULL, '영업시간: 월,화,수,목,금 10:00-19:00
휴게시간 12:00-13:00
매주 토,일요일 정기휴무
비고: https://thearkah.co.kr/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(764, '4aa02375-f2b2-5984-84a3-2bb2559d434b', '서울', '서울특별시', NULL, '강남구', '청담고운피부과동물병원', '06013', '서울특별시 강남구 도산대로 537, RNF537 3층 (청담동)', '서울특별시 강남구 청담동 125-14 RNF537', '0507-1379-8875', '322000001020230007', '2023-09-26', NULL, 'https://naver.me/Fpxl2ZOP', NULL, '영업시간: 월 13:00-21:00(접수마감 20:10)
휴게시간 17:00-18:00
화,수,금,토 10:00-19:00(접수마감 18:10)
휴게시간 13:00-14:00
일 10:00-14:00(접수마감 13:10)
매주 목요일 정기휴무
비고: https://blog.naver.com/cdgoun
https://www.work24.go.kr/wk/a/i/1110/weSchEmpConsltRoomSvcInvite.do?currentPageNo=1&recordCountPerPage=10&regionCd=&siDo=&siDoNm=&gu=&guNm=&consltTgtSchClcd=A&schoolCdKorNm=&p=t2', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(765, '4a45f2fc-9280-5b89-a0ab-8f5546f13606', '서울', '서울특별시', NULL, '강남구', '그레이스 고양이 심장&치과병원', '06014', '서울특별시 강남구 선릉로152길 17, 아시아청담부띠끄 3층 301호 (청담동)', '서울특별시 강남구 청담동 88-37 아시아청담부띠끄 301호', '0507-1350-5974', '322000001020240001', '2024-04-15', NULL, 'https://naver.me/GaliYrXA', NULL, '영업시간: 월,화,수,목,금,토,일 09:30-20:30(접수마감 20:00)
비고: https://gracecat.co.kr/
https://pf.kakao.com/_wxfisn
https://blog.naver.com/grace_cat
https://www.instagram.com/the_grace_ah
https://youtube.com/@nyangshin?si=l5Us9geC44G6RZXd', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(766, 'dbf5567b-cf23-595c-80ff-b5776bb2eae8', '서울', '서울특별시', NULL, '강남구', '미르동물의료센터', '06325', '서울특별시 강남구 선릉로 48, 1층 101,102호 (개포동)', '서울특별시 강남구 개포동 168-11', '02-577-7533', '322000001020240002', '2024-05-07', NULL, 'https://naver.me/FmGvWJOR', NULL, '영업시간: 월,화,수,목,금,토,일 09:30-22:00(접수마감 21:30)
비고: https://blog.naver.com/mirramc
https://www.instagram.com/mirr_amc', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(767, '7e4c3f89-63f7-5e97-b9fd-d9cbe35f69ba', '서울', '서울특별시', NULL, '강남구', '청담 장튼튼내과동물병원', '06013', '서울특별시 강남구 도산대로 537, RNF537 5층 (청담동)', '서울특별시 강남구 청담동 125-14 RNF537', '0507-1418-7596', '322000001020240004', '2024-09-10', NULL, 'https://naver.me/5vcJUChP', NULL, '영업시간: 월 14:00-21:00(접수마감 20:30)
휴게시간 18:00-19:00
화,목,금,토 09:30-18:00(접수마감 17:30)
휴게시간 12:30-14:00
매주 수,일요일 정기휴무
비고: https://jangtntn.kr/
https://blog.naver.com/excellent4556
https://www.instagram.com/jangtntn_ah
https://youtube.com/channel/UCa7_ufrUjp0kqherGKK70ew?si=RWeZp1ZkzREVEGIN', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(768, 'd316c707-cf48-57d0-a5d7-a17b99ef7272', '서울', '서울특별시', NULL, '강남구', '도곡치유동물병원', '06257', '서울특별시 강남구 도곡로 189, 정금빌딩 1층 (역삼동)', '서울특별시 강남구 역삼동 798-20 정금빌딩', '0507-1476-7679', '322000001020240005', '2024-10-17', NULL, 'https://naver.me/FlZenCAx', NULL, '영업시간: 월,토 09:30-20:00
화,수,목,금 09:30-21:00
일 09:00-20:00
비고: https://dogokchiu.vercel.app/
https://blog.naver.com/chiu_amc
https://www.instagram.com/chiuamc
https://youtube.com/channel/UCjRjXf_Tcj3VYGBnHWA95JA?si=OJVmuVmq0rMLdIPB', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(769, 'c4c2eed9-7fc4-5bf5-915a-126c144bee38', '서울', '서울특별시', NULL, '강남구', '오즈동물병원', '06053', '서울특별시 강남구 논현로132길 37, 1층 (논현동)', '서울특별시 강남구 논현동 85-17', '02-6958-7515', '322000001020240006', '2024-11-08', NULL, 'https://naver.me/xRPulCTy', NULL, '영업시간: 월,화,목,금,토 10:30-19:00
휴게시간 13:00-14:00
매주 수,일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(770, '61204a7e-09e0-507a-ac30-707b55d18552', '서울', '서울특별시', NULL, '강남구', '도곡동행동물병원', '06269', '서울특별시 강남구 남부순환로363길 16, 1층 109,110호 (도곡동)', '서울특별시 강남구 도곡동 902-2', '02-573-1233', '322000001020240007', '2024-12-16', NULL, 'https://naver.me/574yWAo9', NULL, '영업시간: 월,화,수,목,금 09:30-19:00
토 10:00-16:00
매주 일요일 정기휴무
비고: https://pf.kakao.com/_xlxlGxjn
https://blog.naver.com/donghaengamc
https://www.instagram.com/vet_1233_', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(771, '513ad7e4-4c19-5ebd-9cd8-f724b074609d', '서울', '서울특별시', NULL, '강남구', '내과동물병원루미나', '06199', '서울특별시 강남구 선릉로 340, 대치 EM 프라자 105호 (대치동)', '서울특별시 강남구 대치동 908-20 대치 EM 프라자 105호', '0507-1474-8280', '322000001020250001', '2025-01-24', NULL, 'https://naver.me/GzE9FvO4', NULL, '영업시간: 화,수,목,금 10:00-19:30(접수마감 19:00)
토 10:00-18:30(접수마감 18:00)
휴게시간 13:00-14:00
일 10:00-14:00(접수마감 13:30)
매주 월요일 정기휴무
비고: https://blog.naver.com/luminar_internist
https://www.instagram.com/luminaramc/
https://youtube.com/@luminaramc?si=bdmTaXPHvujfsYp3', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(772, '5c22cb4b-7f09-5f21-b692-700d2bf345a4', '서울', '서울특별시', NULL, '강남구', '리디아동물병원 압구정본점', '06017', '서울특별시 강남구 압구정로46길 6 (신사동)', '서울특별시 강남구 신사동 639-6', '0507-1442-2432', '322000001020250003', '2025-03-24', NULL, 'https://naver.me/FIfDY4os', NULL, '영업시간: 월,화,수,목,금,토,일 09:30-19:30(접수마감 19:00)
비고: https://blog.naver.com/lydiavet', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(773, '44585195-7ca9-5a19-b66e-9d55fab05be5', '서울', '서울특별시', NULL, '강남구', '반려담동물병원', '06146', '서울특별시 강남구 봉은사로44길 61, 2층 (역삼동)', '서울특별시 강남구 역삼동 690-11 2층', '0507-1375-0802', '322000001020250004', '2025-06-12', NULL, 'https://naver.me/FTMjFj1v', NULL, '영업시간: 월,화,수,금,토,일 10:00-19:00(접수마감 18:30)
휴게시간 13:00-14:00
매주 목요일 정기휴무
비고: https://pf.kakao.com/_uzBrn
https://blog.naver.com/brdamah
https://www.instagram.com/banryodam_ah/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(774, '92a2557d-6750-5b98-b18b-dd70c6d12688', '서울', '서울특별시', NULL, '강남구', '24시온숲동물의료센터', '06230', '서울특별시 강남구 도곡로 241, 1,2층 (역삼동)', '서울특별시 강남구 역삼동 786-16', '02-6951-5324', '322000001020250005', '2025-08-11', NULL, 'https://naver.me/FYqa73cr', NULL, '영업시간: 월,화,수,목,금,토,일 00:00-24:00
비고: https://blog.naver.com/onsoop24
https://www.instagram.com/onsoop24', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(775, '2fe1782c-9232-5346-9b23-b50a4e5d9bea', '서울', '서울특별시', NULL, '강남구', '에르동물의료센터', '06222', '서울특별시 강남구 언주로 415, 유일 빌딩 1층 (역삼동)', '서울특별시 강남구 역삼동 721-37 유일 빌딩', '0507-1425-4302', '322000001020260001', '2026-01-15', NULL, 'https://naver.me/xjUyb4rv', NULL, '영업시간: 월,화,목,금,토,일 10:00-20:00(접수마감 19:30)
휴게시간 13:00-14:00
매주 수요일 정기휴무
비고: https://pf.kakao.com/_mwjAX
https://blog.naver.com/eramc247
https://www.instagram.com/eramc247', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(776, 'd9a1effc-b7dd-577e-8f4b-8c5b12087530', '서울', '서울특별시', NULL, '강남구', '퍼피즌동물병원', '06093', '서울특별시 강남구 선릉로 636, 키스톤빌딩 1층 (삼성동)', '서울특별시 강남구 삼성동 34-3 키스톤빌딩', '02-541-2651', '322000001020050004', '2005-02-25', NULL, 'https://naver.me/5yP3VzTX', NULL, '영업시간: 월,화,수,목,금,토 09:30-20:00
일 09:00-18:00', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(777, 'a4a93d32-274d-5a1e-b964-1114c5f2e75f', '서울', '서울특별시', NULL, '강남구', '논현동물병원', '06119', '서울특별시 강남구 강남대로118길 47, 1층 (논현동)', '서울특별시 강남구 논현동 181-8 1층', '02-3442-3785', '322000001020050008', '2005-04-14', NULL, 'https://naver.me/Fw7mPx35', NULL, '비고: https://blog.naver.com/nonhyeon3785', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(778, '5c35ab01-68c2-57a2-936a-ece19ac14fec', '서울', '서울특별시', NULL, '강남구', '고려종합동물병원', '06276', '서울특별시 강남구 선릉로 225, 도곡렉슬상가 507-2호 (도곡동)', '서울특별시 강남구 도곡동 527-3 도곡렉슬상가 507-2호', '02-575-7999', '322000001020060005', '2006-04-14', NULL, 'https://naver.me/FjbW8OyZ', NULL, '영업시간: 월,화,수,목,금 10:00-20:00
토 10:00-19:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(779, 'f7256056-adbf-5c82-855b-f1f5c3d8f13e', '서울', '서울특별시', NULL, '강남구', '예은동물의료센터', '06052', '서울특별시 강남구 학동로29길 5, 3,4,5,6층 (논현동)', '서울특별시 강남구 논현동 87-4', '0507-1372-5583', '322000001020090002', '2009-08-14', NULL, 'https://naver.me/5xjpCB3r', NULL, '영업시간: 월,화,수,목,금,토,일 00:00-24:00
휴게시간 14:00-14:30
비고: https://www.yeamc.com/
https://smartstore.naver.com/yeeunsd/products/5958944366
https://blog.naver.com/sdvm
https://www.instagram.com/yeeun.a.h/
https://youtube.com/@yeeun.a.h?si=ZasoBwvzMhLDV9gY', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(780, 'aedab880-a780-5c19-b357-1916cee207a1', '서울', '서울특별시', NULL, '강남구', '개포동물병원', '06329', '서울특별시 강남구 개포로 512 (개포동, 개포종합상가 1층)', '서울특별시 강남구 개포동 186-17 개포종합상가 1층', '02-3412-7582', '322000001020100005', '2010-03-10', NULL, 'https://naver.me/52RY4QU4', NULL, '영업시간: 월,화,수,목,금,토 10:00-20:00(접수마감 19:30)
휴게시간 12:00-13:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(781, '5ba786bc-d27f-502b-b2bb-eed74bd4c28e', '서울', '서울특별시', NULL, '강남구', '그레이스 고양이병원', '06014', '서울특별시 강남구 선릉로152길 17, 아시아청담부띠끄 3층 302호 (청담동)', '서울특별시 강남구 청담동 88-37 아시아청담부띠끄', '0507-1395-5569', '322000001020100006', '2010-03-11', NULL, 'https://naver.me/5MV7uIkr', NULL, '영업시간: 월,화,수,목,금,토,일 09:30-20:30(접수마감 20:00)
비고: https://gracecat.co.kr/
https://pf.kakao.com/_wxfisn
https://blog.naver.com/grace_cat
https://www.instagram.com/the_grace_ah
https://youtube.com/@nyangshin?si=gTEHgmH3nsRnb43d', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(782, 'd174956b-e5b4-5847-b2dd-b1e75e4cd94a', '서울', '서울특별시', NULL, '강남구', '충현동물병원', '06122', '서울특별시 강남구 논현로 621, 1~4층 (논현동)', '서울특별시 강남구 논현동 191-12 1~4층', '02-549-7582', '322000001020100010', '2010-06-29', NULL, 'https://naver.me/xMjGeuaB', NULL, NULL, NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(783, '809286b1-79f9-51e2-90b8-b76e984c4bca', '서울', '서울특별시', NULL, '강남구', '개포 한동물병원', '06314', '서울특별시 강남구 논현로10길 14 (개포동)', '서울특별시 강남구 개포동 1187-1', '02-575-7581', '322000001020100011', '2010-09-02', NULL, 'https://naver.me/GALqYHZn', NULL, '영업시간: 월,화,수,목,금 10:00-19:00
토 10:00-18:00
휴게시간 13:00-14:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(784, '5f74951c-f51e-5f19-801b-8262497e34c5', '서울', '서울특별시', NULL, '강남구', '일마레동물메디컬센터', '06075', '서울특별시 강남구 영동대로 708, 정화빌딩 4층 (청담동)', '서울특별시 강남구 청담동 132-19 정화빌딩', '02-3445-7275', '322000001020100012', '2010-09-08', NULL, 'https://naver.me/xv3kJ3sm', NULL, '영업시간: 화,수,목,금 10:00-14:00
매주 월,토,일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(785, 'ba962fd6-59b2-57ca-a757-6ba686767c3a', '서울', '서울특별시', NULL, '강남구', '강남동물병원', '06109', '서울특별시 강남구 봉은사로 205, 상하빌딩 1층 (논현동)', '서울특별시 강남구 논현동 234-26 상하빌딩 1층', '02-514-7582', '322000001020110009', '2011-06-28', NULL, 'https://naver.me/5Rhv59Tp', NULL, '영업시간: 월,화,수,목,금,토,일 09:00-20:00', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(786, 'd764e1f5-4f67-5911-b8d9-a04f21f96888', '서울', '서울특별시', NULL, '강남구', '중앙동물메디컬센터', '06081', '서울특별시 강남구 영동대로 630, 스타빌딩 (삼성동)', '서울특별시 강남구 삼성동 90-8 스타빌딩', '02-512-3331', '322000001020110010', '2011-07-27', NULL, 'https://naver.me/GSDNbh4p', NULL, '영업시간: 월,화,수,목,금,토 10:00-21:00
일 12:00-18:00
비고: https://jaamc.co.kr/
https://blog.naver.com/vzzhcr4284
https://youtube.com/@minivet_park?si=qftytQT8IMEg-p8T', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(787, '0f27cca3-3405-5180-a105-e728217cc13f', '서울', '서울특별시', NULL, '강남구', '스마트 동물병원', '06331', '서울특별시 강남구 영동대로3길 17, 208호 (개포동, 개포자이스퀘어 상가)', '서울특별시 강남구 개포동 1284 개포자이 스퀘어상가 208호', '02-554-7582', '322000001020110014', '2011-11-01', NULL, 'https://naver.me/5XJIC8zt', NULL, '영업시간: 월,화,수,목,금,토,일 10:00-20:00(접수마감 19:30)
휴게시간 13:00-14:00
비고: https://blog.naver.com/smart7582', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(788, '9f636026-836d-54ab-80a9-8d2dad6db2fb', '서울', '서울특별시', NULL, '강남구', '펫코도니아 동물의료센터', '06106', '서울특별시 강남구 언주로 627, 3층 (논현동)', '서울특별시 강남구 논현동 218-25', '02-512-2575', '322000001020120007', '2012-07-19', NULL, 'https://naver.me/FxF8EVZU', NULL, '영업시간: 월,화,수,목,금,토,일 10:00-21:00
비고: https://www.petkodonia.com/
https://blog.naver.com/polarispet
https://www.instagram.com/petkodonia
https://www.youtube.com/@petkodonia', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(789, '793ae8a8-1279-56ae-930b-9859fa020415', '서울', '서울특별시', NULL, '강남구', '와이즈24시동물병원', '06111', '서울특별시 강남구 학동로6길 7 (논현동)', '서울특별시 강남구 논현동 123-5', '0507-1408-8253', '322000001020120015', '2012-10-26', NULL, 'https://naver.me/Gn0PiZcV', NULL, '영업시간: 월,화,수,목,금 10:00-19:00(접수마감 18:00)
토 10:00-16:00(접수마감 15:00)
매주 일요일 정기휴무
비고: https://blog.naver.com/wise24ah
https://www.instagram.com/wise24_vet/
https://youtube.com/@wise_vet?si=FZVPfWnQZTeUtslL', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(790, '875fb538-4ed4-554d-93e6-fab1211e45ff', '서울', '서울특별시', NULL, '강남구', '고양이 병원 백산동물병원', '06223', '서울특별시 강남구 논현로86길 22, 2층 (역삼동)', '서울특별시 강남구 역삼동 725-15 2층', '1644-5653', '322000001020120016', '2012-11-15', '211-10-06239', 'https://naver.me/FDnCE26c', NULL, '영업시간: 월,화,수,목,금,토,일 00:00-24:00
휴게시간 11:30-13:00, 17:00-18:00
비고: https://www.thecatclinic.co.kr/
https://blog.naver.com/baeksan_cat
https://www.instagram.com/baeksan_fmc/
https://youtube.com/@baeksan_fmc?si=KpC63w7ojCOjP5yC', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(791, '60897d63-aafd-5733-bf83-296e2ddafa92', '서울', '서울특별시', NULL, '강남구', '래이동물의료센터', '06280', '서울특별시 강남구 남부순환로 2911-1 (대치동)', '서울특별시 강남구 대치동 649 1층', '02-556-7588', '322000001020120018', '2012-12-24', NULL, 'https://naver.me/GbDFjYio', NULL, '영업시간: 월,화,수,목,금,토,일 00:00-24:00
비고: http://www.rayvmc.co.kr/
https://blog.naver.com/vetjoe
https://www.instagram.com/rayvmc/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(792, '243eeec4-5c14-5e33-abff-0596f6d832ac', '서울', '서울특별시', NULL, '강남구', '24시청담우리동물병원', '06085', '서울특별시 강남구 삼성로 614 (삼성동)', '서울특별시 강남구 삼성동 70-6', '02-541-7515', '322000001020130003', '2013-05-13', NULL, 'https://naver.me/xhzCYnPn', NULL, '영업시간: 월,화,수,목,금,토,일 00:00-24:00
비고: https://www.chungdamah.co.kr/
https://blog.naver.com/cdwoori
https://www.instagram.com/5417515wr
https://www.facebook.com/cwamc', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(793, '5b3a3e8e-8bf9-596b-89f6-f1f5f42a51dc', '서울', '서울특별시', NULL, '강남구', '이안동물의학센터', '06014', '서울특별시 강남구 선릉로 806, 5층 (청담동)', '서울특별시 강남구 청담동 86 5층', '02-574-7533', '322000001020130008', '2013-08-18', NULL, 'https://naver.me/GBFHReIW', NULL, '영업시간: 월,화,수,목,금,토,일 09:00-21:00
비고: https://sites.google.com/ianvet.kr/ianvet?pli=1&authuser=0
https://blog.naver.com/iancenter1
https://www.instagram.com/ian_cheongdam
https://youtube.com/@ian_center?si=SEPDclWiHfR-t3ER', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(794, '1919ed79-e9ad-5841-99bc-08c899ad331b', '서울', '서울특별시', NULL, '강남구', '수정동물병원', '06356', '서울특별시 강남구 일원로14길 25, 상가동 102호 (일원동, 푸른마을아파트)', '서울특별시 강남구 일원동 719 푸른마을아파트 상가동 102호', '02-6053-6052', '322000001020140010', '2014-08-29', NULL, 'https://naver.me/5eUnskoR', NULL, '영업시간: 월,화,수,금 10:00-19:00
토 10:00-17:00
휴게시간 13:00-14:00
목 14:00-19:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(795, '90f3a8e5-ee02-5d6c-8440-edce808a9b6a', '서울', '서울특별시', NULL, '강남구', '이비치동물치과병원', '06062', '서울특별시 강남구 선릉로 756, 2층 (청담동, 대성빌딩)', '서울특별시 강남구 청담동 1-18 2층', '02-511-2842', '322000001020140011', '2014-12-26', NULL, 'https://naver.me/5CW44otC', NULL, '영업시간: 월,화,목,금,토 09:00-18:00
매주 화,일요일 정기휴무
비고: http://www.evichi.co.kr/
https://blog.naver.com/evichi
https://www.instagram.com/evichi_animal_dental_clinic', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(796, 'c703ef64-a112-5e0a-813e-6b5e03801305', '서울', '서울특별시', NULL, '강남구', '마더스동물병원', '06376', '서울특별시 강남구 헌릉로 569, 202-1호 (세곡동, 강남리더스프라자)', '서울특별시 강남구 세곡동 581 강남리더스프라자 202-1호', '02-445-7579', '322000001020150002', '2015-01-05', NULL, 'https://naver.me/xY4LMPGB', NULL, '영업시간: 월,화,수,목,토 10:00-19:00(접수마감 18:30)
휴게시간 12:30-13:30
금 10:00-13:00(접수마감 12:30)
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(797, '83d671db-c61b-5b5e-a888-3219ea1f4eb9', '서울', '서울특별시', NULL, '강남구', '도곡종합동물병원', '06219', '서울특별시 강남구 언주로 314, 105호 (역삼동)', '서울특별시 강남구 역삼동 761-18', '0507-1419-8875', '322000001020150003', '2015-01-14', NULL, 'https://naver.me/FtTximSu', NULL, '영업시간: 월,화,수,목,금, 10:00-19:00(접수마감 18:30)
토 10:00-17:00
매주 일요일, 매달 1째주 수요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(798, 'e895dd0a-0133-5abb-9be8-b6091626575b', '서울', '서울특별시', NULL, '강남구', '치료멍멍동물병원 신사본원', '06017', '서울특별시 강남구 언주로172길 11, 1층 (신사동)', '서울특별시 강남구 신사동 637-14', '02-545-0075', '322000001020150004', '2015-01-16', NULL, 'https://naver.me/IMy2Wuge', NULL, '영업시간: 월,화,수,목,금,토,일 00:00-24:00
휴게시간 13:00-14:00
비고: https://7500clinic.com/
https://blog.naver.com/7500ah
https://www.instagram.com/dvm7500', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(799, '5ab2c863-4d2b-5113-aca6-f29b77a5399b', '서울', '서울특별시', NULL, '강남구', '가로수동물병원', '06029', '서울특별시 강남구 압구정로 134, 1층 (신사동)', '서울특별시 강남구 신사동 549-1 1층', '0507-1427-7579', '322000001020150005', '2015-01-16', NULL, 'https://naver.me/5ZJMpewA', NULL, '영업시간: 월,화,수,목,금 10:00-19:00
토 10:00-18:00
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://blog.naver.com/garosuah', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(800, '66887883-0a64-5fd5-9361-d8ac0f15a5b3', '서울', '서울특별시', NULL, '강남구', '드림동물병원', '06225', '서울특별시 강남구 역삼로 233, 신성빌딩 1층 (역삼동)', '서울특별시 강남구 역삼동 732-27 신성빌딩 1층', '02-508-7583', '322000001020150006', '2015-01-22', NULL, 'https://naver.me/xSFayHoX', NULL, '영업시간: 월,화,수,목,금, 10:00-18:30(접수마감 12:30, 18:00)
휴게시간 13:00-14:00
토 10:00-15:00(접수마감 14:30)
매주 일요일 정기휴무
비고: https://blog.naver.com/ja2un20', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now);

INSERT INTO `_hospital_seoul_seed_1113` (`id`, `uuid`, `region`, `si`, `gun`, `gu`, `name`, `zip_code`, `road_address`, `lot_address`, `tel`, `mgmt_no`, `licensed_at`, `business_no`, `homepage_url`, `logo_url`, `remark`, `latitude`, `longitude`, `geohash`, `created_at`, `updated_at`) VALUES
(801, 'a17c8847-a845-5478-90ee-b7a637b6b97d', '서울', '서울특별시', NULL, '강남구', '힐스타동물병원', '06373', '서울특별시 강남구 자곡로 204-5, 강남 지웰홈스 108-109호 (자곡동)', '서울특별시 강남구 자곡동 662 강남 지웰홈스 108- 109호', '02-445-5022', '322000001020150008', '2015-02-17', '501-78-00026', 'https://naver.me/5PVDFtit', NULL, '영업시간: 월,화,수,목 10:00-19:00(접수마감 18:30)
금 10:00-17:00(접수마감 16:30)
토 08:00-16:00(접수마감 15:30)
휴게시간 12:30-13:30
매주 일요일 정기휴무
비고: https://blog.naver.com/hillstar22
https://www.instagram.com/hillstar22', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(802, '24554e1f-15d9-537c-a58f-132e52bde11a', '서울', '서울특별시', NULL, '강남구', '강남다온동물병원', '06261', '서울특별시 강남구 도곡로 174, 1,2층 (도곡동)', '서울특별시 강남구 도곡동 545-6 1층,2층', '0507-1404-1239', '322000001020150009', '2015-02-25', NULL, 'https://naver.me/Fio7yz0F', NULL, '영업시간: 월,화,수,목,금,토,일 10:00-19:00(접수마감 18:30)
비고: https://pf.kakao.com/_KxdRxnG
https://blog.naver.com/daon_vet
https://www.instagram.com/daon_vet', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(803, 'b7f5d898-d569-543f-81a9-25ea5cf2c925', '서울', '서울특별시', NULL, '강남구', '압구정웰동물병원', '06028', '서울특별시 강남구 압구정로 108 (신사동, 덕산빌딩 203호 )', '서울특별시 강남구 신사동 528-3 덕산빌딩 203호', '0507-1420-0275', '322000001020150010', '2015-05-29', NULL, 'https://naver.me/Fy2wuLHK', NULL, '영업시간: 월,화,수,목,금,토,일 10:00-20:00
휴게시간 13:00-14:00
비고: https://blog.naver.com/atylnb
https://www.instagram.com/apgujungwell/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(804, '41e23203-0cc8-5768-80db-c38a8d8f328d', '서울', '서울특별시', NULL, '강남구', '선릉동물병원', '06149', '서울특별시 강남구 선릉로 533, 연안이씨빌딩 1층 (역삼동)', '서울특별시 강남구 역삼동 694-11 연안이씨빌딩 1층', '0507-1491-1556', '322000001020150011', '2015-06-23', NULL, 'https://naver.me/xUw1qFPk', NULL, '영업시간: 월,화,수,목,금,토 09:30-21:00
매주 일요일 정기휴무
비고: https://www.instagram.com/slah5571555', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(805, '0f03633f-af25-5626-add1-23704c7f0fcc', '서울', '서울특별시', NULL, '강남구', '굿모닝동물병원', '06069', '서울특별시 강남구 학동로 413 (청담동, 청담빌딩)', '서울특별시 강남구 청담동 44-15', '0507-1417-5466', '322000001020150014', '2015-11-03', NULL, 'https://naver.me/xv3eGyDU', NULL, '영업시간: 월,금,토,일 10:00-19:00(접수마감 18:30)
휴게시간 12:30-14:00
화 10:00-15:00(접수마감 14:30)
휴게시간 12:30-13:30
매주 수,목요일 정기휴무
비고: https://blog.naver.com/goodmorningclinic', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(806, 'baad66ff-1e9d-5c5b-bb15-f328746ea80d', '서울', '서울특별시', NULL, '강남구', '개포별빛동물병원', '06307', '서울특별시 강남구 논현로 70, 1층 (개포동, 동성빌딩)', '서울특별시 강남구 개포동 1229-11 동성빌딩1층', '02-573-7582', '322000001020160001', '2016-01-07', NULL, 'https://naver.me/5gFlWbYQ', NULL, '영업시간: 월,화,수,목,금 09:00-19:00
토 10:00-19:00
휴게시간 12:00-13:00
일 13:00-18:00
비고: https://blog.naver.com/starlightah/224378454220', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(807, '0ada34a4-047c-5b74-9f6e-8f8e96e81359', '서울', '서울특별시', NULL, '강남구', '청담눈초롱안과동물병원', '06062', '서울특별시 강남구 도산대로 412, 남강빌딩 7층 (청담동)', '서울특별시 강남구 청담동 2-10 남강빌딩 7층', '02-512-7566', '322000001020160005', '2016-06-03', NULL, 'https://naver.me/G2EwOGWT', NULL, '영업시간: 월,화,수,목,금 10:00-19:00
토,일 09:30-18:30
휴게시간 13:00-14:00
비고: http://animaleyes.co.kr/
https://blog.naver.com/jsfeel20
https://www.instagram.com/chungdam_animaleyes
https://youtube.com/channel/UCLmFVy0ecmwfgtLRU581Y9A?si=0hCjAAcuaeNCjxpe', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(808, '6e48875d-59ca-51f6-84f6-e566851aa11a', '서울', '서울특별시', NULL, '강남구', '수서동물병원', '06362', '서울특별시 강남구 광평로 196, 1층 109호 (수서동, 제이스프라자)', '서울특별시 강남구 수서동 754 제이스프라자 109호', '02-459-5955', '322000001020160009', '2016-09-02', NULL, 'https://naver.me/59vr1d15', NULL, '영업시간: 월,화,수,목,금 10:00-20:00
토 10:00-18:00
매주 일요일, 매달 1,3번째 수요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(809, '75f520d9-3b15-5d26-aeba-6006d3ebbbc3', '서울', '서울특별시', NULL, '강남구', '압구정동물의료센터', '06023', '서울특별시 강남구 압구정로 226, 성수빌딩 103호 (신사동)', '서울특별시 강남구 신사동 617 성수빌딩', '0507-1470-7588', '322000001020160010', '2016-09-13', NULL, 'https://naver.me/xbAUhT73', NULL, '영업시간: 월,화,수,목,금 10:00-17:00
토,일 10:00-17:00
휴게시간 13:00-14:00
비고: https://blog.naver.com/5477588', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(810, '1f3aff1d-12f0-5734-8be2-8531a0a7f7b3', '서울', '서울특별시', NULL, '강남구', '그레이동물병원 강남점', '06292', '서울특별시 강남구 언주로30길 21, 104, 202호 (도곡동, 아카데미스위트)', '서울특별시 강남구 도곡동 467-7 아카데미스위트 에이동 104, 202호', '02-529-7587', '322000001020160014', '2016-12-16', NULL, 'https://naver.me/xBwiB4TU', NULL, '영업시간: 월,화,수,목,금 09:30-19:30(접수마감 18:30)
토 09:30-15:30(접수마감 14:30)
휴게시간 12:00-13:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(811, 'f843962b-6c23-5d0c-a0cb-4b6dbad0cbc8', '서울', '서울특별시', NULL, '강남구', '시그니처 동물의료센터', '06026', '서울특별시 강남구 도산대로 213 (신사동, 1층, 지하1층)', '서울특별시 강남구 신사동 587-13 1층 지하1층', '02-549-0275', '322000001020170001', '2017-01-06', NULL, 'https://naver.me/IGszr4rX', NULL, '영업시간: 월,화,수,목,금,토,일 00:00-24:00
비고: https://signatureamc.co.kr/
https://pf.kakao.com/_RxmxoQG
https://blog.naver.com/signatureamc
https://www.instagram.com/signatureamc', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(812, 'a1ec40f7-bd3d-599f-b58b-4a165e7c9edf', '서울', '서울특별시', NULL, '강남구', '대치수동물병원', '06284', '서울특별시 강남구 삼성로 212 (대치동, 은마상가 1층 B120, B121)', '서울특별시 강남구 대치동 316 1통2반 은마상가 1층 B120, B121 101동 801호', '02-539-3339', '322000001020170002', '2017-01-09', NULL, 'https://naver.me/xIFMjy12', NULL, '영업시간: 월,화,수,금 10:00-19:00(접수마감 18:30)
토 10:00-18:30(접수마감 18:00)
휴게시간 13:00-14:00
매주 목,일요일 정기휴무
비고: https://blog.naver.com/daechisooah', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(813, '8951d577-d2e4-5d78-98b6-722e3f4ccce6', '서울', '서울특별시', NULL, '송파구', '송파 바로 동물병원', '05809', '서울특별시 송파구 새말로 125, 어은회관 (문정동)', '서울특별시 송파구 문정동 85 어은회관', '0507-1418-8575', '323000001020160004', '2016-06-21', NULL, 'https://naver.me/GKUBMxYu', NULL, '영업시간: 월,화,수,목,금,토,일 00:00-24:00
휴게시간 13:00-14:00
비고: https://blog.naver.com/baroah
https://www.instagram.com/baroanimalhospital/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(814, '2f75e170-ff9d-5642-b0ea-82de67c67b8f', '서울', '서울특별시', NULL, '송파구', '송파스마일동물병원', '05807', '서울특별시 송파구 새말로5길 17 (문정동)', '서울특별시 송파구 문정동 57-3', '02-448-7588', '323000001020160005', '2016-06-29', NULL, 'https://naver.me/GUwqPqeH', NULL, '영업시간: 월,화,수,목,금,토,일 09:00-21:30(접수마감 21:25)
비고: https://smileah.kr/
https://blog.naver.com/drdnc', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(815, 'daabe514-4ebd-5603-95b1-24fdc047b42f', '서울', '서울특별시', NULL, '송파구', '마루동물병원', '05779', '서울특별시 송파구 양산로4길 13, 우토 파크빌딩 (거여동)', '서울특별시 송파구 거여동 290-3 우토 파크빌딩', '02-443-8898', '323000001020160006', '2016-09-09', NULL, 'https://naver.me/513tZt2b', NULL, '비고: https://blog.naver.com/marooah', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(816, 'e5d85bfe-4f78-5e4a-bdae-6edfadd0a2c2', '서울', '서울특별시', NULL, '송파구', '송파원 동물병원', '05662', '서울특별시 송파구 백제고분로 432, 2층 (송파동)', '서울특별시 송파구 송파동 135-2', '0507-1402-7571', '323000001020170001', '2017-08-14', NULL, 'https://naver.me/5N1X33yj', NULL, NULL, NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(817, 'f652d1a1-a82b-5dfb-899d-739d532417a8', '서울', '서울특별시', NULL, '송파구', '신천동물병원', '05566', '서울특별시 송파구 석촌호수로 108, 리치빌딩 1층 (잠실동)', '서울특별시 송파구 잠실동 242-4 리치빌딩 1층', '0507-1371-0975', '323000001020180001', '2018-02-12', NULL, 'https://naver.me/FsRXJUC6', NULL, '영업시간: 화,수,목,금,토,일 10:00-21:00
매주 월요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(818, '852de56f-0763-5336-ab82-f9ce45aca8d7', '서울', '서울특별시', NULL, '송파구', '송파데일리동물병원', '05841', '서울특별시 송파구 법원로 55, 송파아이파크 1층 E204호 (문정동)', '서울특별시 송파구 문정동 624 송파아이파크 1동 E204호', '0507-1496-7584', '323000001020180002', '2018-02-12', NULL, 'https://naver.me/5IStODe8', NULL, '영업시간: 월,화,수,목,금,토 10:00-20:30(접수마감 20:00)
일 10:00-16:00(접수마감 15:30)
휴게시간 12:00-13:00
비고: https://blog.naver.com/day12ah
https://www.instagram.com/day12ah', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(819, 'feb035e1-5616-511b-a8fa-4d74adbe74b0', '서울', '서울특별시', NULL, '송파구', '위례S동물의료센터', '05849', '서울특별시 송파구 위례광장로 200, 에스비트램스퀘어 203,204호 (장지동)', '서울특별시 송파구 장지동 881-5 에스비트램스퀘어 203,204호', '0507-1370-7578', '323000001020180005', '2018-04-13', NULL, 'https://naver.me/x0UgS0GJ', NULL, '영업시간: 월,화,수,금,토 10:00-19:00(접수마감 18:30)
휴게시간 13:00-14:00
매주 목,일요일 정기휴무
비고: https://pf.kakao.com/_zxjHxiC
https://blog.naver.com/snuamc
https://www.instagram.com/sanimalclinic/
https://www.tiktok.com/@snuamc?_r=1&_t=ZS-98mz5JVeNNM', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(820, '3a13b754-7c10-59a5-86ad-05cc4912bb1d', '서울', '서울특별시', NULL, '송파구', '닥터캣고양이병원', '05614', '서울특별시 송파구 백제고분로 293, 제우빌딩 2층 202호 (석촌동)', '서울특별시 송파구 석촌동 15 제우빌딩 2층 202호', '0507-1314-2575', '323000001020180006', '2018-07-02', NULL, 'https://naver.me/5qDGzq3p', NULL, '영업시간: 월,화,수,목,금,토 10:00-19:00
휴게시간 12:00-13:00
매주 일요일 정기휴무
비고: http://drcat.pet-mate.net/
https://blog.naver.com/drcatfh
https://www.instagram.com/drcatfh
https://www.facebook.com/drcatah', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(821, '840822ff-8cf9-5eb8-ae61-a94bc1ad61aa', '서울', '서울특별시', NULL, '송파구', '24시잠실베스트동물메디컬센터', '05612', '서울특별시 송파구 삼학사로 88, 금보 2층 (석촌동)', '서울특별시 송파구 석촌동 2-9 금보 2층', '0507-1479-7976', '323000001020180008', '2018-08-16', NULL, 'https://naver.me/FjbWeYfR', NULL, '영업시간: 월,화,수,목,금,토,일 00:00-24:00
비고: http://jsbestamc.allthemedi.com/ https://blog.naver.com/24bestamc 
https://www.instagram.com/24bestamc
https://youtube.com/@jamsilbest_amc?si=weZ5RnQ4wsPAE_R5', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(822, '5829b673-0ecd-5d60-9baa-b4d59536b432', '서울', '서울특별시', NULL, '송파구', '잠실갤러리아동물병원', '05553', '서울특별시 송파구 올림픽로 212, 지하1층 36-23, 36-24호 (잠실동, 갤러리아팰리스)', '서울특별시 송파구 잠실동 40 갤러리아팰리스 지하1층, 36-23, 36-24호', '0507-1323-1480', '323000001020180009', '2018-08-20', NULL, 'https://naver.me/xXnQC9iv', NULL, '영업시간: 월,화,목,금 10:00-19:00(접수마감 18:30)
토,일 10:00-17:00(접수마감 16:;30)
휴게시간 13:00-14:30
매주 수요일 정기휴무
비고: https://blog.naver.com/wellnesslw
https://www.instagram.com/jamsilgalleriaamc', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(823, '66142074-06c1-5336-854f-40897e853b0b', '서울', '서울특별시', NULL, '송파구', '24시샤인동물메디컬센터', '05550', '서울특별시 송파구 오금로 147 (방이동)', '서울특별시 송파구 방이동 108-7', '0507-1495-7775', '323000001020180010', '2018-11-13', '295-43-00473', 'https://naver.me/5KbHS6AM', NULL, '영업시간: 월,화,수,목,금,토,일 00:00-24:00
비고: https://shineamc.com/
https://blog.naver.com/shineamc
https://www.instagram.com/shineamc.official
https://youtube.com/@shineamc?si=L2J9y51c-eC6PHwW', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(824, '5faff5d7-3682-54db-b2d5-b52fced1fba0', '서울', '서울특별시', NULL, '송파구', '문정힐스동물병원', '05855', '서울특별시 송파구 법원로4길 10, 힐스테이트에코문정 상가동 1층 120,121호 (문정동)', '서울특별시 송파구 문정동 652-4 힐스테이트에코문정상가 1층 120,121호', '02-404-5852', '323000001020190001', '2019-02-20', '338-76-00201', 'https://naver.me/xf5vZZ1a', NULL, '영업시간: 월,화,수,목,금 10:00-19:30
토,일 10:00-18:00
비고: https://blog.naver.com/munjeonghills
https://www.instagram.com/munjeonghills', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(825, '966e5efe-1fac-57b3-a3bf-a6ed0078df7c', '서울', '서울특별시', NULL, '송파구', '헬리오동물병원', '05698', '서울특별시 송파구 송파대로 345, 3B동 28,29호 (가락동, 헬리오시티)', '서울특별시 송파구 가락동 913 헬리오시티', '02-2135-6575', '323000001020200001', '2020-02-12', NULL, 'https://naver.me/FvEIX2yv', NULL, '영업시간: 월,화,수,목,금 10:00-20:00(접수마감 19:00)
휴게시간 13:00-14:00
토 10:00-16:00(접수마감 15:00)
매주 일요일 정기휴무
비고: https://blog.naver.com/helioamc', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(826, '4b76d3b4-fbd9-5417-ae1f-e930621d748e', '서울', '서울특별시', NULL, '송파구', '채움동물의료센터', '05740', '서울특별시 송파구 동남로 282, 재상빌딩 1층 (오금동)', '서울특별시 송파구 오금동 151-1 재상빌딩', '0507-1351-6933', '323000001020200003', '2020-08-25', NULL, 'https://naver.me/5yPiuFS7', NULL, '영업시간: 월,화,수,목,금,토 09:30-21:00(접수마감 20:30)
일 09:30-19:00(접수마감 18:30)
휴게시간 13:00-14:00
비고: https://chaeumamc.co.kr/
https://pf.kakao.com/_vmzlK
https://blog.naver.com/PostList.naver?blogId=chaeum-amc&from=postList&categoryNo=23&parentCategoryNo=23', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(827, '26642179-ee6c-57cd-8007-f71ef8f1a0b6', '서울', '서울특별시', NULL, '송파구', '동물병원알루', '05855', '서울특별시 송파구 법원로4길 6, 문정아이파크 128-9호 (문정동)', '서울특별시 송파구 문정동 652-5 문정아이파크', '0507-1336-3270', '323000001020200004', '2020-09-15', NULL, 'https://naver.me/GSDbBgXA', NULL, '영업시간: 화,수,목,금,토 09:30-21:00(접수마감 20:00)
일 09:30-19:00(접수마감 18:00)
휴게시간 13:00-14:00
매주 월요일 정기휴무
비고: https://www.instagram.com/animalslikeus_alu', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(828, '8a0c1d57-d510-5614-8b6f-ebc38e1d1234', '서울', '서울특별시', NULL, '송파구', '도그마루 동물병원', '05566', '서울특별시 송파구 석촌호수로 104, 1층 (잠실동)', '서울특별시 송파구 잠실동 242-2', '1877-8536', '323000001020200005', '2020-11-18', NULL, 'https://naver.me/5vcHq3Kc', NULL, '영업시간: 월,화,수,목,금,토,일 10:00-20:00(접수마감 19:00)
휴게시간 13:00-14:00
비고: https://www.dogmaru.co.kr/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(829, 'f392a27a-8566-58d0-9a48-5d731b384460', '서울', '서울특별시', NULL, '송파구', '위례 별 동물의료센터', '05849', '서울특별시 송파구 위례광장로 230, 119,120호 (장지동, 위례2차아이파크)', '서울특별시 송파구 장지동 884 위례2차아이파크', '02-401-7579', '323000001020210001', '2021-08-24', NULL, 'https://naver.me/GHvq73e0', NULL, '영업시간: 월,수 09:10-21:50(접수마감 21:20)
화,목,금,토,일 09:05-22:00(접수마감 21:30)
휴게시간 13:00-14:00
비고: https://blog.naver.com/staramc01', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(830, '9af57e11-19fd-588d-a063-127e08e6af14', '서울', '서울특별시', NULL, '송파구', '엘동물병원', '05720', '서울특별시 송파구 중대로 320, 이화빌딩 1층 (오금동)', '서울특별시 송파구 오금동 95-1 이화빌딩', '0507-1435-2882', '323000001020210002', '2021-09-06', NULL, 'https://naver.me/xCBOuGVm', NULL, '영업시간: 월,화,수,목,금 10:30-18:30
휴게시간 13:00-14:00
토 10:30-15:30
휴게시간 13:00-13:30
매주 일요일 정기휴무
비고: https://blog.naver.com/thelah
https://www.instagram.com/l_animal_hospital', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(831, '86939e04-adbd-5505-8e30-8d866b2b6d4b', '서울', '서울특별시', NULL, '송파구', '송파 마리동물병원', '05642', '서울특별시 송파구 오금로 185, 금천빌딩 1층 (방이동)', '서울특별시 송파구 방이동 115-4 금천빌딩', '02-415-7555', '323000001020220001', '2022-01-25', NULL, 'https://naver.me/xeAPgk3H', NULL, '영업시간: 월,화,수,금 09:00-21:00(접수마감 20:30)
토,일 09:00-18:00(점수마감 17:30)
매주 목요일 정기휴무
비고: https://blog.naver.com/songpamariah
https://www.instagram.com/songpa_mari', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(832, 'f6ad82f7-03d8-5630-bf0a-1a45cec30e40', '서울', '서울특별시', NULL, '송파구', '라온펫동물병원', '05664', '서울특별시 송파구 가락로 169, 1층 102호 (송파동)', '서울특별시 송파구 송파동 122-7', '02-555-2272', '323000001020220002', '2022-01-25', NULL, 'https://naver.me/FfeXllGH', NULL, '영업시간: 월,화,수,목,금,토 10:00-19:00(접수마감 18:40)
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://blog.naver.com/raonpet', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(833, '49a124d2-9b7a-5954-bc19-a981da755669', '서울', '서울특별시', NULL, '송파구', '베를린동물치과센터', '05627', '서울특별시 송파구 백제고분로 506, 4층 (방이동, 올림픽타워빌)', '서울특별시 송파구 방이동 180-3 올림픽타워빌', '0507-1402-1494', '323000001020220003', '2022-03-31', NULL, 'https://naver.me/5D8t4Epe', NULL, '영업시간: 화,수,목,금,토 09:30-18:30
휴게시간 13:00-14:00
매주 월,일요일 정기휴무
비고: https://blog.naver.com/raonpet
https://www.instagram.com/berlinvet', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(834, '256ba975-a691-5430-af63-3ed10383bf5e', '서울', '서울특별시', NULL, '송파구', '한양동물병원', '05675', '서울특별시 송파구 가락로 162, 1층 (송파동)', '서울특별시 송파구 송파동 103-29', '02-420-9993', '323000001020220005', '2022-05-23', NULL, 'https://naver.me/5mIupyI5', NULL, '영업시간: 월,화,수,목,금 09:00-20:00
토 09:00-18:00
휴게시간 12:00-13:00
매주 일요일 정기휴무
비고: https://blog.naver.com/hyvet-22', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(835, '5941f26a-38a7-55dd-8656-37739861fca8', '서울', '서울특별시', NULL, '송파구', '잠실 동물병원', '05509', '서울특별시 송파구 올림픽로 329, 403호 (신천동)', '서울특별시 송파구 신천동 17-6', '0507-1347-7587', '323000001020220006', '2022-06-29', NULL, 'https://naver.me/xdp06HA3', NULL, '영업시간: 월,화,수,금 10:00-17:00(접수마감 16:30)
토 10:00-16:00(접수마감 15:30)
휴게시간 13:00-14:00
매주 목,일요일 정기휴무
비고: https://smartstore.naver.com/marium
https://blog.naver.com/dvmellykim
https://www.instagram.com/jamsil_ani', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(836, '385ca0ca-1450-5c98-9468-67d79ebab1ed', '서울', '서울특별시', NULL, '송파구', '24시 스탠다드 동물의료센터', '05790', '서울특별시 송파구 위례송파로 77, 2층 201호, 3층 303-310호 (거여동)', '서울특별시 송파구 거여동 605-4', '02-448-6400', '323000001020220007', '2022-07-05', NULL, 'https://naver.me/xFLu1UjK', NULL, '영업시간: 월,화,수,목,금,토,일 00:00-24:00
비고: https://blog.naver.com/24standardamc', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(837, '9ba8015a-da0a-5585-8ede-02f06e3a2942', '서울', '서울특별시', NULL, '송파구', '리베동물메디컬센터', '05581', '서울특별시 송파구 삼전로 56, 1~4층 (삼전동)', '서울특별시 송파구 삼전동 28-2', '0507-1448-7502', '323000001020220008', '2022-11-04', NULL, 'https://naver.me/xRhEOv9H', NULL, '영업시간: 월,화,수,목,금,토,일 00:00-24:00
비고: https://www.liebeamc.com/
https://pf.kakao.com/_uwdNT
https://blog.naver.com/cypet
https://www.instagram.com/liebeamc', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(838, '0ba4fcf2-30cd-5cbb-b682-6e63dceae905', '서울', '서울특별시', NULL, '송파구', '샤인아이안과동물병원', '05550', '서울특별시 송파구 오금로 147, 1층 (방이동)', '서울특별시 송파구 방이동 108-7', '0507-1470-7840', '323000001020230002', '2023-04-12', NULL, 'https://naver.me/FCA8293z', NULL, '영업시간: 화,수,목,금,토 09:30-18:30
휴게시간 13:00-14:00
매주 월,일요일 정기휴무
비고: https://shineamc.com/eye
https://blog.naver.com/shineamc
https://www.instagram.com/shineeyeamc
https://youtube.com/@shineamc?si=FbyAhQyIlJJXEOqn', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(839, '5bd24333-33ca-550a-ba28-802061b6ce3d', '서울', '서울특별시', NULL, '송파구', '바로슬동물병원', '05627', '서울특별시 송파구 백제고분로 506, 2층 (방이동, 올림픽타워빌)', '서울특별시 송파구 방이동 180-3 올림픽타워빌', '0507-1407-7599', '323000001020230003', '2023-06-27', NULL, 'https://naver.me/GoDEhENg', NULL, '영업시간: 월,화,수,금,토 09:30-19:00
휴게시간 13:00-13:00
매주 목,일요일 정기휴무
비고: https://blog.naver.com/baroseulah
https://www.instagram.com/baroseulah/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(840, '70a31936-2b1c-5114-900a-3940a89e4bc3', '서울', '서울특별시', NULL, '송파구', '석촌호수동물병원', '05611', '서울특별시 송파구 송파대로49길 52, 석촌호수 나인파크 A 1층 101호 (석촌동)', '서울특별시 송파구 석촌동 24-11 석촌호수 나인파크 A', '02-419-5959', '323000001020230004', '2023-08-21', NULL, 'https://naver.me/FO9z5b9T', NULL, '영업시간: 월,화,수,목,금,토 10:00-20:00
휴게시간 13:00-14:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(841, '229da6f0-bada-5389-8327-645dc1080892', '서울', '서울특별시', NULL, '송파구', '한걸음더 재활한방 동물병원', '05680', '서울특별시 송파구 백제고분로 294, 금산빌딩 1층 (석촌동)', '서울특별시 송파구 석촌동 235-2 금산빌딩', '02-423-2088', '323000001020230005', '2023-08-29', NULL, 'https://naver.me/FdCxu7hT', NULL, '영업시간: 화,수,목,금,토 10:00-19:00(접수마감 18:00)
휴게시간 13:00-14:00
매주 월,일요일 정기휴무
비고: http://www.onepawaway.co.kr/
https://pf.kakao.com/_csxiZG
https://blog.naver.com/onepawaway
https://www.instagram.com/onepawaway.vet
https://youtube.com/@onepawaway?si=Lz2DH8G3noRSFGBR', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(842, '1920f76a-2da8-581e-b76b-785e075b58e9', '서울', '서울특별시', NULL, '송파구', '올림픽동물의료센터', '05652', '서울특별시 송파구 양재대로 1164, 홍일빌딩 2층 1, 2호 (오금동)', '서울특별시 송파구 오금동 1 홍일빌딩', '0507-1430-5260', '323000001020230006', '2023-09-15', NULL, 'https://naver.me/Gip3K8Wc', NULL, '영업시간: 월,화,수,금 09:19:00(접수마감 18:30)
목 09:00-16:00(접수마감 15:30)
토 09:00-18:00(접수마감 17:30)
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://blog.naver.com/olympicamc
https://www.instagram.com/olympicamc', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(843, 'eadf8817-d4d1-5ada-a4a7-31b76b2f497c', '서울', '서울특별시', NULL, '송파구', '동물병원유피', '05690', '서울특별시 송파구 가락로 69, 푸른바둑교실 1층 (석촌동)', '서울특별시 송파구 석촌동 251-4 푸른바둑교실', '0507-1386-7587', '323000001020230008', '2023-10-24', NULL, 'https://naver.me/xpr1TyBB', NULL, '영업시간: 월,화,수,목,금,토 10:00-19:00(접수마감 18:40)
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://blog.naver.com/ahup2023', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(844, '01de9e6d-d78f-5e86-840c-94f05ded13f0', '서울', '서울특별시', NULL, '송파구', '잠실스무살의꿈동물병원', '05600', '서울특별시 송파구 석촌호수로 140, 잠실레이크타워 202, 203호 (삼전동)', '서울특별시 송파구 삼전동 22-2 잠실레이크타워', '02-423-2010', '323000001020230009', '2023-12-04', '569-10-02317', 'https://naver.me/Gq84S6Kz', NULL, '영업시간: 월,화,수,목,금, 10:00-19:00
토 10:00-17:00
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://20dream.co.kr/
https://blog.naver.com/20yearsdream
https://www.instagram.com/20_dreams_come_true', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(845, 'a5808b62-989b-5d84-968a-23f92bd40b7a', '서울', '서울특별시', NULL, '송파구', '리움동물의료센터', '05831', '서울특별시 송파구 동남로 115 (가락동)', '서울특별시 송파구 가락동 107-1', '0507-1378-7512', '323000001020240001', '2024-03-22', '510-38-02357', 'https://naver.me/x8tJkiAn', NULL, '영업시간: 월,화,수,목,금,토,일 00:00-24:00
휴게시간 13:00-14:00, 17:00-18:00
비고: https://lieumamc.co.kr/
https://pf.kakao.com/_hpQFG
https://blog.naver.com/lieum_amc
https://www.instagram.com/lieum_amc
https://youtube.com/channel/UCA1XNyQXmL8vScNPDsJtGyA?si=3nI70hLousg4q6jS', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(846, '2993f659-d914-5f63-b69b-474ef1362ea4', '서울', '서울특별시', NULL, '송파구', '리틀버드서울 버드앤주클리닉', '05818', '서울특별시 송파구 오금로 332, 다윤빌딩 2층 (가락동)', '서울특별시 송파구 가락동 160-3 다윤빌딩', '0507-1493-7597', '323000001020240002', '2024-03-28', NULL, 'https://naver.me/F9N4FBJW', NULL, '영업시간: 월,화,수,목,금,토,일 00:00-24:00
휴게시간 12:00-13:00', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(847, 'bf865a00-d885-50b2-b6d8-973e1f784298', '서울', '서울특별시', NULL, '송파구', '송파새날동물병원', '05784', '서울특별시 송파구 동남로 198, 1층 (가락동)', '서울특별시 송파구 가락동 193-6', '0507-1453-3377', '323000001020250001', '2025-01-08', NULL, 'https://naver.me/5uIRAlcn', NULL, '영업시간: 월,화,목,금 09:30-21:00
토,일 09:30-19:00
휴게시간 13:00-14:00
매주 수요일 정기휴무
비고: https://blog.naver.com/newdayamc
https://www.instagram.com/newdayamc', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(848, 'b4aa2d93-2615-5c22-ae98-8527854e10eb', '서울', '서울특별시', NULL, '송파구', '한수동물병원', '05800', '서울특별시 송파구 송이로 244, 1층 (문정동)', '서울특별시 송파구 문정동 115-12', '02-6478-7575', '323000001020250002', '2025-02-10', NULL, 'https://naver.me/5ZJFlLlh', NULL, '영업시간: 월,화,수,목,금,토 09:30-20:00(접수마감 12:30, 19:30)
휴게시간 13:00-14:00
일 09:30-14:00(접수마감 13:30)
비고: https://blog.naver.com/hansuamc
https://www.instagram.com/hansuamc25', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(849, 'd5ef0934-61db-5347-ab3b-e2e80f4f084f', '서울', '서울특별시', NULL, '송파구', '페토피아동물병원', '05643', '서울특별시 송파구 오금로 203, 남양빌딩 2층 (방이동)', '서울특별시 송파구 방이동 124-8 남양빌딩', '02-414-0075', '323000001020250003', '2025-02-13', NULL, 'https://naver.me/5XJgLf5E', NULL, '영업시간: 월,화,수,목,금,토,일 00:00-24:00
비고: https://blog.naver.com/petopi', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(850, '3a046cca-0a5f-5981-b7a3-2abab1eddc2c', '서울', '서울특별시', NULL, '송파구', '동감동물의료센터', '05767', '서울특별시 송파구 거마로 56, 상가동 지하1층 제1-3, 1-4호 (거여동, 송파시그니처롯데캐슬)', '서울특별시 송파구 거여동 697 송파시그니처롯데캐슬', '0507-1396-8580', '323000001020250004', '2025-05-02', NULL, 'https://naver.me/FMcIDADX', NULL, '영업시간: 월,화,수,목,금 10:00-19:30
토 10:00-17:00
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://blog.naver.com/dgamc
https://pf.kakao.com/_qTCBn
https://www.instagram.com/donggam_amc', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(851, 'a0ac2dbd-088d-56d4-841b-346986934a75', '서울', '서울특별시', NULL, '송파구', '소담동물병원', '05566', '서울특별시 송파구 삼전로 99, 대성빌딩 1층 (잠실동)', '서울특별시 송파구 잠실동 242-17 대성빌딩', '02-424-7582', '323000001020250005', '2025-06-17', NULL, 'https://naver.me/5v3oQSbn', NULL, '영업시간: 월,화,목,금 10:00-20:00(접수마감 19:30)
토,일 10:00-19:00(접수마감 18:30)
매주 수요일 정기휴무
비고: https://blog.naver.com/sodam2506
https://www.instagram.com/sodam2506/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(852, '78bd61ed-5d97-50ea-b5e4-feb23a818ed1', '서울', '서울특별시', NULL, '송파구', '정담동물병원', '05719', '서울특별시 송파구 중대로 105, 가락 ID TOWER 103호 (가락동)', '서울특별시 송파구 가락동 99-7 가락 ID TOWER 103호', '0507-1348-0227', '323000001020250007', '2025-07-14', NULL, 'https://naver.me/FlcJAydp', NULL, '영업시간: 월,화,목,금 10:00-19:00(접수마감 18:40)
수 13:00-20:00(접수마감 19:40)
토 10:00-17:00(접수마감 16:40)
매주 일요일 정기휴무
비고: https://jungdam-vet.co.kr/
https://www.instagram.com/jungdam_vet', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(853, 'c4b3816c-8321-5ad7-a063-a2c0d77ff6ac', '서울', '서울특별시', NULL, '송파구', '김선영외과동물병원', '05841', '서울특별시 송파구 새말로 62, 송파 푸르지오시티 상가동 220호, 221호 (문정동)', '서울특별시 송파구 문정동 620 송파 푸르지오시티 상가동 220호, 221호', '0507-1495-7507', '323000001020250008', '2025-08-27', '593-07-03250', 'https://naver.me/GwSU56TK', NULL, '영업시간: 화,수,목,금,토 10:00-19:00(접수마감 18:00)
휴게시간 13:00-14:00
매주 월,일요일 정기휴무
비고: https://www.vetssun.kr/
https://pf.kakao.com/_GDvvn
https://blog.naver.com/vetssuny
https://www.instagram.com/ksy_asc', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(854, '81b6b7ae-9683-5efa-a95f-97bff7614451', '서울', '서울특별시', NULL, '송파구', '닥터M동물메디컬센터', '05707', '서울특별시 송파구 송이로14길 11, 심쿵빌딩 101호 (가락동)', '서울특별시 송파구 가락동 70-10 심쿵빌딩 101호', '010-8165-2510', '323000001020250009', '2025-08-28', NULL, 'https://naver.me/xfYDJ4vC', NULL, '영업시간: 월,화,수,목,금 10:00-19:00(접수마감 18:30)
토 10:00-17:00(접수마감 16:30)
휴게시간 13:00-14:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(855, 'f4ed6283-2e4b-5844-b2b0-44e2451ec00f', '서울', '서울특별시', NULL, '송파구', '송파올리브동물병원', '05768', '서울특별시 송파구 오금로 543, 서평프라자 201호 (거여동)', '서울특별시 송파구 거여동 35 서평프라자 201호', '02-2135-8275', '323000001020250010', '2025-08-28', NULL, 'https://naver.me/5u9txOip', NULL, '영업시간: 월,화,수,목,금,토,일 09:30-19:30(접수마감 19:00)
휴게시간 13:00-14:00
비고: http://oliveah.kr/
https://blog.naver.com/olive_ah
https://www.instagram.com/olive_ah_', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(856, '44d8ded3-d2bf-51fe-86e9-a6005b767dc7', '서울', '서울특별시', NULL, '송파구', '위례따숨동물병원', '05852', '서울특별시 송파구 위례광장로 136, 3동 C112호 (장지동, 위례아이파크)', '서울특별시 송파구 장지동 894 위례아이파크 3동 C112호', '0507-1368-8825', '323000001020250011', '2025-09-12', NULL, 'https://naver.me/xF2nJT1D', NULL, '영업시간: 월,화,수,목,금,토 10:00-19:00(접수마감 18:30)
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://www.ttasoomvet.com/
https://blog.naver.com/ttasoomcare
https://www.instagram.com/ttasoom_vet/
https://youtube.com/@ttasoomvetclinic?si=AJm6WFJL3ve4aj90', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(857, '5cac4bac-f570-5357-ab2a-2e0b90606893', '서울', '서울특별시', NULL, '송파구', '한국영양전문동물병원', '05855', '서울특별시 송파구 법원로4길 6, 문정 아이파크 214호 (문정동)', '서울특별시 송파구 문정동 652-5 문정 아이파크 214호', '02-6952-8275', '323000001020250012', '2025-10-13', NULL, 'https://naver.me/xPUGoz7I', NULL, '영업시간: 수,목,금,토,일 10:00-19:00
매주 월,화요일 정기휴무
비고: https://blog.naver.com/kvnc1', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(858, 'afefca6a-5bc3-503c-8231-7b7c9134c3c4', '서울', '서울특별시', NULL, '송파구', '잠실로그동물의료센터', '05544', '서울특별시 송파구 올림픽로 366, 201호 (방이동, 파라다이스빌잠실)', '서울특별시 송파구 방이동 40 파라다이스빌잠실 201호', '0507-1379-5315', '323000001020250013', '2025-12-31', NULL, 'https://naver.me/G6QUwcCj', NULL, '영업시간: 월,화,수,목,금,토 10:00-22:00(접수마감 21:30)
일 10:00-20:00(접수마감 19:30)
비고: https://blog.naver.com/hugamc25
https://www.instagram.com/jamsil_logamc', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(859, 'ff28723e-f557-5418-804f-9d1b62447497', '서울', '서울특별시', NULL, '송파구', '잠실바른눈안과동물병원', '05603', '서울특별시 송파구 삼학사로 67, 상구빌딩 2층 (삼전동)', '서울특별시 송파구 삼전동 132-6 상구빌딩 2층', '02-2039-2119', '323000001020260001', '2026-01-07', NULL, 'https://naver.me/GdljY1AO', NULL, '영업시간: 화,수,목,금,토,일 09:30-18:00
휴게시간 12:30-13:30
매주 월요일 정기휴무
비고: http://animaleyeclinic.co.kr/
https://blog.naver.com/baruneyeah
https://www.instagram.com/barun_eye_ah', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(860, '68e7cc13-fd6f-5285-8999-d5287c37565f', '서울', '서울특별시', NULL, '송파구', '에버펫동물병원', '05770', '서울특별시 송파구 오금로 422, 연암빌딩 1층 (가락동)', '서울특별시 송파구 가락동 175-14 연암빌딩', '02-409-7533', '323000001020040001', '2004-02-03', NULL, 'https://naver.me/xl0pwjvB', NULL, '영업시간: 월,화,수,목,금 09:30-19:30
토 09:30-19:00
일 10:00-19:00
비고: https://www.instagram.com/everpet1', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(861, 'aedb5f46-bf1e-5d50-ac8e-a275c841db71', '서울', '서울특별시', NULL, '송파구', '송이종합동물병원', '05671', '서울특별시 송파구 가락로 210, 1층 101호 (송파동)', '서울특별시 송파구 송파동 146-6', '02-415-7114', '323000001020040004', '2004-10-13', NULL, 'https://naver.me/GrmFFE60', NULL, '영업시간: 월,화,수,목,금 09:00-20:00(접수마감 19:30)
토,dlf 09:00-19:00(접수마감 18:30)
휴게시간 13:00-14:00
비고: https://blog.naver.com/songeanimalclinic
https://www.instagram.com/song_e_amc', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(862, '6e5f68a6-d4df-53f4-9d56-65db6b1f74ac', '서울', '서울특별시', NULL, '송파구', '이재풍동물병원', '05660', '서울특별시 송파구 오금로35길 44 (오금동)', '서울특별시 송파구 오금동 39-1', '02-404-6123', '323000001019900002', '1990-08-08', NULL, 'https://naver.me/FdC5seKJ', NULL, NULL, NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(863, '70da0d37-7f44-5a4d-9b91-7acac1a03c95', '서울', '서울특별시', NULL, '송파구', '영국동물병원', '05783', '서울특별시 송파구 동남로18길 23, 무영빌딩 (가락동)', '서울특별시 송파구 가락동 190-6 무영빌딩', '0507-1465-7005', '323000001019910001', '1991-02-18', NULL, 'https://naver.me/Gjyq8uU4', NULL, '영업시간: 월,화,수,목,금 09:30-19:00
토 09:30-18:00
휴게시간 12:30-13:30
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(864, 'f72aa5ae-dcc1-5c6e-a76f-e69b9c11ff63', '서울', '서울특별시', NULL, '송파구', '희망동물병원', '05556', '서울특별시 송파구 올림픽로 88, 올림픽타워 101호 (잠실동)', '서울특별시 송파구 잠실동 175-12 올림픽타워 101호', '0507-1418-7592', '323000001019910002', '1991-03-30', NULL, 'https://naver.me/xExYIyEt', NULL, '영업시간: 월,화,수,목,금,토 10:00-18:00
휴게시간 12:00-13:00
매주 일요일 정기휴무
비고: https://blog.naver.com/hope19900', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(865, '1c6bfed0-0ba1-5b2a-bb01-594479802cde', '서울', '서울특별시', NULL, '송파구', '노아동물병원', '05772', '서울특별시 송파구 오금로 498 (거여동)', '서울특별시 송파구 거여동 562-4', '02-401-0075', '323000001019910003', '1991-04-26', NULL, 'https://naver.me/FBeISIWn', NULL, '영업시간: 월,화,수,목,금 10:00-18:00
토 10:00-16:00
휴게시간 12:00-13:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(866, 'abed6459-960e-563f-8bd8-d17e6385201b', '서울', '서울특별시', NULL, '송파구', '오주동물병원', '05735', '서울특별시 송파구 마천로 264, 흥일빌딩 (거여동)', '서울특별시 송파구 거여동 133-77 흥일빌딩', '02-443-8083', '323000001019930001', '1993-07-13', NULL, 'https://naver.me/GRoB2t0L', NULL, NULL, NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(867, '2fcee02c-68af-5016-953b-ad0379e43370', '서울', '서울특별시', NULL, '송파구', '김민재동물병원', '05730', '서울특별시 송파구 동남로 318 (오금동)', '서울특별시 송파구 오금동 120-7', '02-443-8973', '323000001019940001', '1994-06-29', NULL, 'https://naver.me/5l7hgvwU', NULL, '영업시간: 월,화,수,목,금 10:30-18:00
토 10:30-17:00
휴게시간 12:30-13:30
매주 일요일 정기휴무
비고: https://blog.naver.com/kmjhkn0075', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(868, '27b76a50-fdf2-540d-9e56-bc247d608d6f', '서울', '서울특별시', NULL, '송파구', '위드펫 종합동물병원', '05568', '서울특별시 송파구 백제고분로 161, 성선빌딩 (잠실동)', '서울특별시 송파구 잠실동 234-17 성선빌딩', '02-2202-0075', '323000001019970001', '1997-03-15', NULL, 'https://naver.me/xyTGBYWm', NULL, '영업시간: 화,수,목,금 09:00-19:00(접수마감 18:30)
토,일 09:00-18:00(접수마감 17:30)
휴게시간 13:00-14:00
매주 월요일 정기휴무
비고: https://blog.naver.com/withpetah
https://www.instagram.com/withpetah', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(869, '589786f8-4e64-5dc1-b9cf-2d78ac1700ed', '서울', '서울특별시', NULL, '송파구', '가락동물병원', '05645', '서울특별시 송파구 오금로 247, 건양빌딩 (방이동)', '서울특별시 송파구 방이동 226-7 건양빌딩', '02-413-0075', '323000001019990001', '1999-01-08', NULL, 'https://naver.me/5135E9gR', NULL, '영업시간: 월,화,수,목,금 09:30-19:00
토 09:30-17:00
휴게시간 12:30-13:30
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(870, '9db6038e-ebc1-53f5-959f-a8bf9ebfcc98', '서울', '서울특별시', NULL, '송파구', '하트동물메디컬센터', '05603', '서울특별시 송파구 삼학사로 75, 신일빌딩 (삼전동)', '서울특별시 송파구 삼전동 132-12 신일빌딩', '0507-1448-2955', '323000001019990006', '1999-07-13', NULL, 'https://naver.me/GahMmiTf', NULL, '영업시간: 화,수,목,금,토 12:00-17:00(접수마감 16:30)
매주 월,일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(871, '8e8037d0-9dce-5f04-b2fe-6a8cbe0cdcd8', '서울', '서울특별시', NULL, '송파구', '송파동물의료센터', '05676', '서울특별시 송파구 송파대로 378 (송파동)', '서울특별시 송파구 송파동 97-14', '02-424-3662', '323000001020010001', '2001-06-21', NULL, 'https://naver.me/xOxn65VO', NULL, '영업시간: 월,수,목,금,토,일 09:00-22:00
화 09:00-20:00
휴게시간 13:00-14:00
비고: https://blog.naver.com/kangdvm', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(872, '97549162-33a9-5eba-9286-710397cd395a', '서울', '서울특별시', NULL, '송파구', '동물의왕국동물병원', '05767', '서울특별시 송파구 거마로 56, 121호 (거여동, 송파시그니처롯데캐슬)', '서울특별시 송파구 거여동 697 송파시그니처롯데캐슬', '02-406-4814', '323000001020020001', '2002-02-15', NULL, 'https://naver.me/GYC6Z7I5', NULL, '영업시간: 월,화,수,목,금 10:00-20:00
토 10:00-19:00
휴게시간 13:00-13:30
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(873, '45181c53-f4de-5de6-819c-9967d567d2d8', '서울', '서울특별시', NULL, '송파구', '늘푸른종합동물병원', '05657', '서울특별시 송파구 마천로5길 16, 우일빌딩 (오금동)', '서울특별시 송파구 오금동 17-2 우일빌딩', '02-449-0101', '323000001020020003', '2002-05-01', NULL, 'https://naver.me/54Lq15x6', NULL, NULL, NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(874, '06af0591-d282-57b2-98bb-d03c74441d9e', '서울', '서울특별시', NULL, '송파구', '25시동물의료센터', '05606', '서울특별시 송파구 삼전로 80, 남관빌딩 (삼전동)', '서울특별시 송파구 삼전동 5-3 남관빌딩', '02-419-1351', '323000001020020007', '2002-09-16', NULL, 'https://naver.me/IMyGqeAa', NULL, '영업시간: 월,화,수,목,금,토,일 00:00-24:00
휴게시간 13:00-14:00
비고: https://blog.naver.com/jamsil25h', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(875, '606fe26d-7f2b-58e2-893c-489fca6ea94e', '서울', '서울특별시', NULL, '송파구', '잠실종합동물병원', '05668', '서울특별시 송파구 송파대로 388, 창영빌딩 (송파동)', '서울특별시 송파구 송파동 96-6 창영빌딩', '02-415-7585', '323000001020020008', '2002-09-16', NULL, 'https://naver.me/G4W8yh3c', NULL, '영업시간: 월,화,수,목,금,토 10:00-19:00(접수마감 18:30)
휴게시간 13:00-14:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(876, 'c9731601-84ee-5f19-83e8-4f95f9dcd61e', '서울', '서울특별시', NULL, '송파구', '씨밀레동물병원', '05537', '서울특별시 송파구 올림픽로47길 20, 웅산빌딩 (풍납동)', '서울특별시 송파구 풍납동 403-9 웅산빌딩', '02-470-7905', '323000001020040005', '2004-11-22', NULL, 'https://naver.me/513o3lDO', NULL, '영업시간: 월,화,수,목,금 10:00-19:00(접수마감 18:30)
휴게시간 13:00-14:00
토 10:00-15:30(접수마감 15:00)
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(877, '90a32796-76ab-53f7-9eaf-d4959ea45670', '서울', '서울특별시', NULL, '송파구', '호수동물병원', '05618', '서울특별시 송파구 오금로 126, 105호 (송파동, 레이크 해모로)', '서울특별시 송파구 송파동 58-4 레이크 해모로 105호', '02-413-7514', '323000001020060001', '2006-01-25', NULL, 'https://naver.me/5wWFbEc3', NULL, '영업시간: 월,화,수,목,금 09:30-19:00
토 10:00-17:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(878, 'cc610f32-075f-5cd3-93a1-cb1dc1d69d68', '서울', '서울특별시', NULL, '송파구', '잠실 준 25시 동물병원', '05600', '서울특별시 송파구 석촌호수로 138, 유시에셋 105호 (삼전동)', '서울특별시 송파구 삼전동 22-1 유시에셋', '02-415-7580', '323000001020070004', '2007-03-16', NULL, 'https://naver.me/GOPm7Xgl', NULL, '영업시간: 월,화,수,목,금,토 10:00-19:00(접수마감 18:40)
매주 일요일 정기휴무
비고: https://blog.naver.com/vetjoon', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(879, 'dabba24b-8d0a-5fbc-ad40-5bd2e8b56708', '서울', '서울특별시', NULL, '송파구', '쿨독동물병원', '05712', '서울특별시 송파구 중대로9길 48, MOXENHOUSE (가락동)', '서울특별시 송파구 가락동 87-1 MOXENHOUSE', '02-408-5400', '323000001020070005', '2007-05-17', NULL, 'https://naver.me/GEXPi00T', NULL, '영업시간: 월,화,수,목,금 10:00-19:00
토 10:00-18:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(880, 'ef78aaad-907c-5315-accc-b3776bd5529f', '서울', '서울특별시', NULL, '송파구', '더샵동물메디컬센터', '05510', '서울특별시 송파구 올림픽로35가길 9, 상가동 2층 207호 (신천동, 잠실 푸르지오 월드마크)', '서울특별시 송파구 신천동 11-4 잠실 푸르지오 월드마크 상가 207호', '0507-1326-7512', '323000001020080002', '2008-03-07', NULL, 'https://naver.me/xpr5J3jF', NULL, '영업시간: 월,화,수,목,금 10:00-19:00(접수마감 18:30)
토,일 10:00-18:00(접수마감 17:30)
비고: https://blog.naver.com/thesharpah', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(881, '7c7c0877-1791-5143-aaba-02f534c52832', '서울', '서울특별시', NULL, '송파구', '두리동물병원', '05747', '서울특별시 송파구 성내천로 229, 1층 (마천동)', '서울특별시 송파구 마천동 161-2', '02-449-8575', '323000001020090002', '2009-03-24', NULL, 'https://naver.me/F3Tfgu2f', NULL, '영업시간: 월,화,수,목,금 10:30-19:00(접수마감 18:30)
휴게시간 13:00-14:00
토 10:30-14:00(접수마감 13:30)
매주 일요일 정기휴무
비고: https://blog.naver.com/dooriah2009
https://www.instagram.com/doori_8575/
https://www.instagram.com/doorigrooming/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(882, '2db8cd7e-740c-5547-b0a6-a65109f56111', '서울', '서울특별시', NULL, '송파구', '리오동물병원', '05507', '서울특별시 송파구 올림픽로 435, 상가동 1층 36호 (신천동, 파크리오)', '서울특별시 송파구 신천동 17 파크리오상가 36호', '02-415-7579', '323000001020090006', '2009-07-14', NULL, 'https://naver.me/5cheNKrt', NULL, '영업시간: 월,화,수,목,금 10:00-19:30(접수마감 19:00)
토 10:00-17:30(접수마감 17:00)
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(883, '9ec5c45c-cecc-56f2-aa48-59328fc8b71f', '서울', '서울특별시', NULL, '송파구', '에코동물병원', '05826', '서울특별시 송파구 동남로 161, 1,2층 (가락동, 현대빌리지)', '서울특별시 송파구 가락동 137-3 현대빌리지', '02-443-2222', '323000001020090009', '2009-12-02', NULL, 'https://naver.me/I55aQRGP', NULL, '영업시간: 월,화,수,목,금 09:00-19:00
토,일 09:00-18:00
비고: https://www.ecoanimal.co.kr/
https://link.inpock.co.kr/ecoanimal
https://blog.naver.com/ecoanimal
https://www.instagram.com/eco_animal_hospital
https://youtube.com/@eco_animal?si=qVXNaWIXeQrdIQt0', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(884, '1f969271-0d1f-5f99-b1a5-0a8f30d632c3', '서울', '서울특별시', NULL, '송파구', '스킨앤이어 동물병원', '05637', '서울특별시 송파구 위례성대로 102, 2층 202호 (방이동, 태평양파크빌라트)', '서울특별시 송파구 방이동 181 태평양파크빌라트', '02-417-3021', '323000001020100003', '2010-07-16', NULL, 'https://naver.me/54LqgjGj', NULL, '영업시간: 월,화,수,금 09:30-18:30(접수마감 18:00)
휴게시간 13:00-14:00
목 14:00-20:00(접수마감 19:30)
토 09:00-15:00(접수마감 14:30)
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(885, 'd0ad418a-b57d-5184-91e4-113c9bbb15a9', '서울', '서울특별시', NULL, '송파구', '연동물병원', '05501', '서울특별시 송파구 올림픽로 119, 잠실파인애플상가 A동 2층 9,10호 (잠실동)', '서울특별시 송파구 잠실동 19-9 잠실파인애플상가 A동 2층 9,10호', '02-423-8280', '323000001020110001', '2011-01-07', NULL, 'https://naver.me/FZ2xiEaY', NULL, '영업시간: 월,화,목,금 10:00-18:00
토 10:00-15:00
매주 수,일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(886, 'f987b296-ff88-5a43-be53-285a4da54bc0', '서울', '서울특별시', NULL, '송파구', '유앤동물의료원', '05657', '서울특별시 송파구 양재대로 1148, 왕천빌딩 1층 (오금동)', '서울특별시 송파구 오금동 17 왕천빌딩 1층', '0507-1463-7608', '323000001020110010', '2011-10-12', NULL, 'https://naver.me/xa5AWkXP', NULL, '영업시간: 화,수,목,금,토,일 10:00-19:30(접수마감 19:00)
휴게시간 12:00-13:00
매주 월요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(887, 'cf132ab7-fb50-5ba9-89ed-500780400ecf', '서울', '서울특별시', NULL, '송파구', '이룸 동물병원', '05679', '서울특별시 송파구 삼학사로 34, 달성빌딩 (석촌동)', '서울특별시 송파구 석촌동 217 달성빌딩', '02-419-7580', '323000001020120004', '2012-04-16', NULL, 'https://naver.me/xrSMGYOA', NULL, '영업시간: 월,화,수,목,금,토 10:15-19:00(접수마감 18:30)
휴게시간 13:00-14:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(888, '09b29b45-a453-57b2-8486-d3f06d307cbd', '서울', '서울특별시', NULL, '송파구', '리센츠스타동물병원', '05502', '서울특별시 송파구 올림픽로 145, 리센츠 상가동 1층 C13,C14호 (잠실동)', '서울특별시 송파구 잠실동 22-6 리센츠상가 1층 C13,C14호', '02-419-1010', '323000001020120007', '2012-08-14', NULL, 'https://naver.me/5JpwHaAf', NULL, '영업시간: 월,화,수,목,금 10:00-18:30(접수마감 18:10)
토 10:00-16:00(접수마감 15:40)
휴게시간 12:30-13:30
매주 일요일 정기휴무
비고: https://blog.naver.com/ricenzstar', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(889, '7f998b48-6cf5-5fe3-9b89-98027ca946dd', '서울', '서울특별시', NULL, '송파구', '24시잠실ON동물의료센터', '05556', '서울특별시 송파구 올림픽로 76, J타워 202호 (잠실동)', '서울특별시 송파구 잠실동 175-6 J타워 202호', '02-418-0724', '323000001020130001', '2013-05-15', NULL, 'https://naver.me/FfeoYhJe', NULL, '영업시간: 월,화,수,목,금,토,일 00:00-24:00
비고: http://24onamc.com/
https://blog.naver.com/onvet
https://www.instagram.com/24onamc/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(890, '403fe42e-31d4-5258-8092-3dd60d37c296', '서울', '서울특별시', NULL, '송파구', '석촌동물병원', '05616', '서울특별시 송파구 송파대로 441, 청호빌딩 1층 2호 (석촌동)', '서울특별시 송파구 석촌동 174-12 청호빌딩 1층 2호', '02-414-7975', '323000001020130004', '2013-12-31', NULL, 'https://naver.me/502gBxlb', NULL, '영업시간: 월,화,수,금 10:30-19:30
토 10:30-18:30
휴게시간 13:00-14:00
일 10:30-13:30
매주 목요일 정기휴무
비고: https://blog.naver.com/kmhcvt', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(891, '47d8f885-e203-5cf8-a2e8-cb58ce431b38', '서울', '서울특별시', NULL, '송파구', '라임동물병원 송파방이점', '05634', '서울특별시 송파구 가락로 258, 세림빌딩 1층 (방이동)', '서울특별시 송파구 방이동 135-1 세림빌딩 1층', '0507-1384-7582', '323000001020140001', '2014-03-27', NULL, 'https://naver.me/Fcmfcf4c', NULL, '영업시간: 월,화,수,목,금 09:00-20:30
토,일 09:00-18:00
휴게시간 12:30-13:30
비고: https://blog.naver.com/lime_animalclinic', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(892, '5212e29b-f19d-58c2-b908-514cf9ffe4cd', '서울', '서울특별시', NULL, '송파구', '24시잠실베스트동물메디컬센터', '05612', '서울특별시 송파구 삼학사로 88, 금보 1층 (석촌동)', '서울특별시 송파구 석촌동 2-9 금보 1층', '0507-1479-7976', '323000001020140002', '2014-05-21', NULL, 'https://naver.me/FjbWeYfR', NULL, '영업시간: 월,화,수,목,금,토,일 00:00-24:00
비고: https://blog.naver.com/24bestamc
https://www.instagram.com/24bestamc
https://youtube.com/@jamsilbest_amc?si=YH7y4bjLS7kaNzXc', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(893, '1a5c4dfd-4c09-5e7c-82de-56ddad70f1e0', '서울', '서울특별시', NULL, '송파구', '문정탑동물병원', '05796', '서울특별시 송파구 송이로 186, 상가동 1호 (문정동, 성해아파트)', '서울특별시 송파구 문정동 4-2 성해아파트상가 1층', '02-431-0275', '323000001020140003', '2014-06-11', NULL, 'https://naver.me/xjgSNqkI', NULL, '영업시간: 월,화,수,목,금 10:30-19:00
휴게시간 12:00-13:00
토 10:00-15:00
매주 일요일 정기휴무
비고: https://blog.naver.com/mjtopah', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(894, 'b20d551b-6582-5c30-a064-999a8e98fa85', '서울', '서울특별시', NULL, '송파구', '행복한우리아이동물병원', '05600', '서울특별시 송파구 석촌호수로 146, 1층 (삼전동)', '서울특별시 송파구 삼전동 22-6 1층', '02-424-7552', '323000001020140004', '2014-09-01', NULL, 'https://naver.me/GL8q0JuR', NULL, '영업시간: 월,화,수,목,금,토 09:30-19:30(접수마감 19:00)
휴게시간 14:00-14:30
매주 일요일 정기휴무
비고: https://blog.naver.com/dnfldkdlah', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(895, 'd9129881-cf47-5214-8c1c-a9cecc2aa20e', '서울', '서울특별시', NULL, '송파구', '꿈이크는동물병원', '05570', '서울특별시 송파구 백제고분로 115, 그린빌딩 1층 (잠실동)', '서울특별시 송파구 잠실동 222-6 그린빌딩 1층', '0507-1416-7580', '323000001020140006', '2014-12-15', NULL, 'https://naver.me/FTXQJbzV', NULL, '영업시간: 월,화,수,금 10:00-20:00
토 10:00-19:00
휴게시간 13:00-14:00
목 14:00-20:00
매주 일요일 정기휴무
비고: https://blog.naver.com/rokvet
https://www.instagram.com/the_dream_ah', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(896, '30e77b88-0807-5dfa-8c00-be5914ea6770', '서울', '서울특별시', NULL, '송파구', '온마음동물메디컬센터', '05744', '서울특별시 송파구 오금로 473, 정림빌딩 1층 (거여동)', '서울특별시 송파구 거여동 20-5 정림빌딩 1층', '02-449-0075', '323000001020150001', '2015-06-12', NULL, 'https://naver.me/5D8M2x1W', NULL, '영업시간: 월,화,수,목,금 09:00-21:00(접수마감 20:30)
토 09:00-20:00(접수마감 19:30)
일 10:00-20:00(접수마감 19:30)
비고: https://blog.naver.com/beingamc', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(897, 'b157617c-f789-549c-8c72-2faf61e6c841', '서울', '서울특별시', NULL, '송파구', '키다리 동물병원', '05841', '서울특별시 송파구 새말로 62, 송파 푸르지오시티 110호 (문정동)', '서울특별시 송파구 문정동 620 송파 푸르지오시티', '02-6401-1512', '323000001020150006', '2015-12-02', NULL, 'https://naver.me/5KbiJedv', NULL, '영업시간: 월,화,수,금 10:00-20:00
토 10:00-18:00
매주 목,일요일 정기휴무
비고: https://blog.naver.com/scarface928', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(898, '65f5508b-8121-5917-b504-ead96c5cc30f', '서울', '서울특별시', NULL, '송파구', '아스펜동물의료센터', '05508', '서울특별시 송파구 올림픽로35길 45, 잠실래미안아이파크상가 306~307호 (신천동)', '서울특별시 송파구 신천동 20-4', '02-6953-3339', '323000001020260002', '2026-02-27', NULL, 'https://naver.me/5zXr93PB', NULL, '영업시간: 월,화,목,금,토 09:30-18:30
매주 수,일요일 정기휴무
비고: https://blog.naver.com/aspen_amc
https://www.instagram.com/aspen_amc/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(899, 'd1518275-4233-5621-868c-b95cc7277b18', '서울', '서울특별시', NULL, '강동구', '늘 동물의료센터', '05285', '서울특별시 강동구 상일로12길 89, 102~105호 (상일동, 리엔타운)', '서울특별시 강동구 상일동 528 리엔타운', '0507-1427-7575', '324000001020260001', '2026-04-17', NULL, 'https://naver.me/G0pVcpqg', NULL, '영업시간: 월,화,수,목,금,토,일 09:30-22:00(접수마감 21:30)
비고: https://www.neulamc.co.kr/
https://pf.kakao.com/_XxmxgxlX
https://blog.naver.com/neulamc
https://www.instagram.com/neulamc', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(900, '3026389b-c26b-50cc-b515-5e0bd6017bf1', '서울', '서울특별시', NULL, '강동구', '정동물병원', '05319', '서울특별시 강동구 상암로 64 (천호동)', '서울 강동구 천호동 289-35', '02-474-7588', '324000001020050007', '2005-08-11', NULL, 'https://naver.me/5Q3S7c3n', NULL, '영업시간: 월,화,수,목,금 10:00-19:00(접수마감 18:30)
토 10:00-15:30(접수마감 15:00)
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now);

INSERT INTO `_hospital_seoul_seed_1113` (`id`, `uuid`, `region`, `si`, `gun`, `gu`, `name`, `zip_code`, `road_address`, `lot_address`, `tel`, `mgmt_no`, `licensed_at`, `business_no`, `homepage_url`, `logo_url`, `remark`, `latitude`, `longitude`, `geohash`, `created_at`, `updated_at`) VALUES
(901, '802f89b0-bc29-5f0f-8ef8-cbe0854d1a46', '서울', '서울특별시', NULL, '강동구', '시온동물병원', '05336', '서울특별시 강동구 천호대로 1057 (천호동)', '서울 강동구 천호동 451-20', '02-476-8275', '324000001020070004', '2007-10-12', NULL, 'https://naver.me/FzSZhJRA', NULL, '영업시간: 월,화,수,목,금 10:00-19:00(접수마감 11:30, 18:30)
토 10:00-18:00(접수마감 11:30, 17:30)
휴게시간 12:00-13:30
매주 일요일 정기휴무
비고: https://blog.naver.com/zion_ah', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(902, '6de00807-957f-5ea2-8125-97004fcf5c4b', '서울', '서울특별시', NULL, '강동구', '늘사랑동물병원', '05257', '서울특별시 강동구 고덕로 162, 101호 (명일동)', '서울 강동구 명일동 305-3', '02-442-2223', '324000001020080003', '2008-08-12', NULL, 'https://naver.me/F0z9vqA0', NULL, '영업시간: 월,화,수,목,금 09:30-20:00
토 09:30-19:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(903, '13908e75-db88-5b2f-b3dd-c2ab650a546f', '서울', '서울특별시', NULL, '강동구', '성내동물병원', '05388', '서울특별시 강동구 풍성로 145 (성내동)', '서울 강동구 성내동 509-5', '02-484-5252', '324000001020100001', '2010-04-30', NULL, 'https://naver.me/xxYMn0Qy', NULL, '영업시간: 월,화,수,목,금 10:00-21:00
토,일 10:00-20:30
비고: https://blog.naver.com/baklan1236', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(904, 'b652f383-99c1-575c-9ec8-6f5c4c5cb5ae', '서울', '서울특별시', NULL, '강동구', '석동물병원', '05407', '서울특별시 강동구 성안로 16, 경도빌딩 1층 (성내동)', '서울특별시 강동구 성내동 446-20 경도빌딩', '02-475-7501', '324000001020130002', '2013-03-08', NULL, 'https://naver.me/5chRyYMS', NULL, '영업시간: 월,화,수,금 09:30-19:00(접수마감 18:30)
목 10:00-19:00(접수마감 18:30)
토 09:30-16:00(접수마감 15:30)
휴게시간 12:00-13:00
매주 일요일 정기휴무
비고: https://blog.naver.com/dvmseok', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(905, '7be48fbe-d33e-55c6-8ef8-6d11aed5d406', '서울', '서울특별시', NULL, '강동구', '미드미동물의료센터', '05295', '서울특별시 강동구 양재대로 1588 (명일동, 연우빌딩)', '서울특별시 강동구 명일동 345-20 연우빌딩', '02-6497-7582', '324000001020130003', '2013-05-08', NULL, 'https://naver.me/GzE6Ypd5', NULL, '영업시간: 월,화,수,목,금 10:00-20:00
토 10:00-19:30
일 10:00-17:00
휴게시간 13:00-14:00
비고: https://blog.naver.com/midmiamc
https://www.instagram.com/midmiamc', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(906, 'f56e959b-434b-56b4-9c3d-510459bb0aa9', '서울', '서울특별시', NULL, '강동구', 'Dr.주 동물병원', '05372', '서울특별시 강동구 양재대로 1376 (둔촌동, 광안빌딩)', '서울특별시 강동구 둔촌동 517-4', '02-470-0030', '324000001020140002', '2014-04-29', NULL, 'https://naver.me/GyYnzeq4', NULL, '영업시간: 월,화,수,목,금 10:00-18:15(접수마감 18:00)
토 09:30-14:15(접수마감 14:00)
휴게시간 12:00-13:00
매주 일요일 정기휴무
비고: https://blog.naver.com/bestoda', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(907, '61022f23-9af8-5b2a-9d0a-77e1158957e5', '서울', '서울특별시', NULL, '강동구', '내품에동물병원', '05373', '서울특별시 강동구 천호대로 1120 (성내동, 엘아이지건영리가 주상복합)', '서울특별시 강동구 성내동 244-12 엘아이지건영리가 주상복합', '02-477-1775', '324000001020140003', '2014-05-26', NULL, 'https://naver.me/F9N4sQyF', NULL, '영업시간: 월,화,수,목,금,토 10:00-21:00
일 10:00-18:00
비고: https://blog.naver.com/mylovehug', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(908, '4974bff7-c13b-5785-a57c-05c5ac2049bd', '서울', '서울특별시', NULL, '강동구', '가람동물병원', '05399', '서울특별시 강동구 성내로 36, 예원빌딩 (성내동)', '서울특별시 강동구 성내동 550-2 예원빌딩', '02-484-5502', '324000001020150003', '2015-05-18', NULL, 'https://naver.me/F5D3ODbA', NULL, '영업시간: 월,화,수,목,금 09:30-20:00
토 09:30-18:00
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://blog.naver.com/garamah2015
https://www.instagram.com/garamah5502/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(909, 'eb0987d9-3a9e-50bd-812f-1f5906b81eee', '서울', '서울특별시', NULL, '강동구', '고덕24시동물병원', '05269', '서울특별시 강동구 동남로 877, 1층 106호 (명일동, 한화오벨리스크스위트)', '서울 강동구 명일동 48-17', '0507-1463-8278', '324000001020150004', '2015-06-02', NULL, 'https://naver.me/5vciUKYC', NULL, '영업시간: 월,수 10:00-22:00
화 10:00-19:00
휴게시간 13:00-14:00
목,금,토,일 10:00-다음날 10:00
휴게시간 13:00-14:00, 22:00-24:00
비고: https://www.instagram.com/koduk24_ah/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(910, 'cd5f08b9-f7f5-543a-83d9-f687f6ca8160', '서울', '서울특별시', NULL, '강동구', '스마트동물병원 강동암사점', '05255', '서울특별시 강동구 고덕로 110 (암사동)', '서울 강동구 암사동 452-31', '0507-1402-8875', '324000001020150005', '2015-06-30', NULL, 'https://naver.me/FO9l7Vy9', NULL, '영업시간: 월,화,수,목,금 10:00-20:00
토 10:00-18:00
매주 일요일 정기휴무
비고: https://blog.naver.com/smart7582', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(911, 'fe94551c-3995-5956-a300-1769e4fba580', '서울', '서울특별시', NULL, '강동구', '방주동물의료센터', '05408', '서울특별시 강동구 양재대로 1299, 1층 (성내동)', '서울특별시 강동구 성내동 449-13', '02-476-3927', '324000001020160002', '2016-06-16', NULL, 'https://naver.me/xKEkyrET', NULL, '영업시간: 월,화,수,목,금 10:00-19:30(접수마감 19:10)
토 10:00-19:00(접수마감 18:40)
매주 일요일 정기휴무
비고: https://blog.naver.com/bangzoo_animals', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(912, 'c80b77e3-fb81-5dca-be5a-6b016b4b75e3', '서울', '서울특별시', NULL, '강동구', '올바른동물병원', '05241', '서울특별시 강동구 올림픽로 787, 1층 (암사동, 태성프라자)', '서울특별시 강동구 암사동 503-23', '0507-1421-1661', '324000001020160004', '2016-10-27', NULL, 'https://naver.me/xa5qwhVU', NULL, '영업시간: 월,화,수,목,금 10:00-20:00
토 10:00-18:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(913, 'd266f454-8f19-5b39-94f8-88771d241c49', '서울', '서울특별시', NULL, '강동구', '닥터표동물병원', '05391', '서울특별시 강동구 올림픽로 566, 1층 (성내동)', '서울특별시 강동구 성내동 322-7 1층', '0507-1407-4063', '324000001020160005', '2016-12-29', NULL, 'https://naver.me/5N1Xa4Ln', NULL, '영업시간: 월,화,수,목,금,토 10:00-19:00(접수마감 18:00)
매주 일요일 정기휴무
비고: https://www.instagram.com/grim_716', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(914, '0b5841e6-15a8-5588-b84c-4b6c3a9aaa66', '서울', '서울특별시', NULL, '강동구', '고래힐동물병원', '05229', '서울특별시 강동구 아리수로50길 50 (고덕동, 래미안힐스테이트고덕 상가 2층 212,213호)', '서울특별시 강동구 고덕동 688 래미안힐스테이트고덕 상가 2층 212,213호', '0507-1447-5515', '324000001020170001', '2017-07-21', NULL, 'https://naver.me/G8sF4yYw', NULL, '영업시간: 월,화,수,목,금,토 10:00-21:00
일 10:00-18:00
비고: https://blog.naver.com/goraehillah', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(915, '9cfb026d-c0d5-5c05-b1b6-1c8a02c6d76e', '서울', '서울특별시', NULL, '강동구', '강동24시SKY동물의료센터', '05373', '서울특별시 강동구 천호대로 1122 (성내동)', '서울특별시 강동구 성내동 244-2', '02-472-7579', '324000001020170002', '2017-07-26', NULL, 'https://naver.me/I55zPQQI', NULL, '영업시간: 월,화,수,목,금,토,일 00:00-24:00
비고: https://blog.naver.com/skyamc_gd
https://blog.naver.com/skyamc_4gd', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(916, '3f30999b-d67d-5a47-b958-582153a36161', '서울', '서울특별시', NULL, '강동구', '돌봄 동물병원', '05236', '서울특별시 강동구 고덕로 133, 2층 (암사동, 강동롯데캐슬퍼스트아파트)', '서울특별시 강동구 암사동 414-18', '0507-1398-2775', '324000001020170003', '2017-08-14', NULL, 'https://naver.me/x7nxrHbp', NULL, '영업시간: 월,화,수,목,금 10:00-20:00(접수마감 19:30)
토 10:00-17:00(접수마감 16:30)
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://blog.naver.com/dolbomkd', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(917, '0e762767-ce48-5809-8aa5-aaf7f1958216', '서울', '서울특별시', NULL, '강동구', '안단테동물의료센터', '05306', '서울특별시 강동구 양재대로 1603, 약제빌딩 1층 (천호동)', '서울특별시 강동구 천호동 25-15 약제빌딩', '0507-1408-7591', '324000001020170004', '2017-10-10', NULL, 'https://naver.me/5dui9ixh', NULL, '영업시간: 월,화,수,목,금 10:00-20:00
토,일 10:00-17:00
휴게시간 13:00-14:00
비고: https://www.andanteamc.com/ https://blog.naver.com/andanteah
https://www.instagram.com/andanteah/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(918, 'b2d30149-2cf9-5a75-b060-b39e96e78bf8', '서울', '서울특별시', NULL, '강동구', '동물병원 공감', '05306', '서울특별시 강동구 양재대로 1609, 조희빌딩 1층 (천호동)', '서울특별시 강동구 천호동 25-6 조희빌딩', '0507-1419-7975', '324000001020180002', '2018-04-30', NULL, 'https://naver.me/FMceRdHi', NULL, '영업시간: 월,화,수,목,금 10:00-20:00(접수마감 19:30)
일 11:00-20:00(접수마감 19:30)
휴게시간 12:00-13:00
매주 토요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(919, '441118e0-d109-5cd6-9d39-48bbb45265d9', '서울', '서울특별시', NULL, '강동구', '김태화종합동물병원', '05361', '서울특별시 강동구 천호대로 1186, 원경빌딩 102호 (둔촌동)', '서울특별시 강동구 둔촌동 53 원경빌딩', '02-486-4252', '324000001020180004', '2018-07-26', NULL, 'https://naver.me/GeUXK1kK', NULL, '영업시간: 월,화,수,목,금 10:00-19:00(접수마감 18:30)
토 10:00-17:00(접수마감 16:30)
휴게시간 13:00-14:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(920, '81e877f7-a9ce-529a-b7e8-6b737e6dc152', '서울', '서울특별시', NULL, '강동구', '사랑동물병원', '05303', '서울특별시 강동구 천중로49길 4 (길동)', '서울특별시 강동구 길동 345-5', '0507-1322-1750', '324000001020180005', '2018-07-30', NULL, 'https://naver.me/xcny484i', NULL, '영업시간: 월,화,목,금 10:00-19:00(접수마감 18:30)
수 10:00-20:30(접수마감 20:00)
토 10:00-16:00(접수마감 15:30)
휴게시간 13:00-14:00
비고: https://blog.naver.com/drdhk', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(921, 'ddb841df-f7b1-5341-ba5b-4ce267e20d4a', '서울', '서울특별시', NULL, '강동구', '아프리카동물병원', '05211', '서울특별시 강동구 아리수로 421, MIDC빌딩 101호 (강일동)', '서울특별시 강동구 강일동 679-2 MIDC빌딩', '02-426-7722', '324000001020190001', '2019-03-29', NULL, 'https://naver.me/FJbCQaD0', NULL, '영업시간: 월,화,수,목,금 09:30-19:00
토 10:00-17:30
휴게시간 12:30-13:30
매주 일요일 정기휴무
비고: https://blog.naver.com/giafrica', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(922, '5fc40ce5-ca26-54d6-885f-14b362c981eb', '서울', '서울특별시', NULL, '강동구', '펫트리동물의료센터', '05353', '서울특별시 강동구 양재대로 1453, 베스트올 1층 (길동)', '서울특별시 강동구 길동 413-46 베스트올', '0507-1310-5775', '324000001020200001', '2020-02-07', NULL, 'https://naver.me/GUwqyQKl', NULL, '영업시간: 월,화,수,목,금,토 10:00-20:30
일 10:00-18:30
휴게시간 12:30-14:00
비고: https://blog.naver.com/petreeah
https://www.instagram.com/petree_ah', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(923, '04c2578e-d248-5e1f-96ac-f89fc959525f', '서울', '서울특별시', NULL, '강동구', '도담동물병원 강동', '05222', '서울특별시 강동구 상일로 153, 1층 (고덕동)', '서울특별시 강동구 고덕동 172-9', '0507-1393-7512', '324000001020200003', '2020-05-12', NULL, 'https://naver.me/FtTh7lDr', NULL, '영업시간: 월,화,수,목,금,토 10:00-20:00(접수마감 19:30)
휴게시간 12:00-13:00
매주 일요일 정기휴무
비고: https://blog.naver.com/whycort76
https://www.instagram.com/dodam.ah', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(924, 'b37d72a4-b505-5995-a384-426c46b61a11', '서울', '서울특별시', NULL, '강동구', '메이플동물의료센터', '05415', '서울특별시 강동구 아리수로93나길 60, 골드프라자 202-203호 (강일동)', '서울특별시 강동구 강일동 75-10 골드프라자 202-203호', '0507-1486-7979', '324000001020210001', '2021-05-17', NULL, 'https://naver.me/5Fm1gF5V', NULL, '영업시간: 월,화,수,목,금,토 09:30-18:30
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://blog.naver.com/mapleamc
https://www.instagram.com/mapleamc', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(925, '6f54df60-7eb1-516f-b9dc-3efcb1709652', '서울', '서울특별시', NULL, '강동구', '24시 로얄동물메디컬센터 강동', '05356', '서울특별시 강동구 천호대로 1171, 지하1층,2층,3층 (길동)', '서울특별시 강동구 길동 236-7', '02-457-0075', '324000001020210002', '2021-06-21', NULL, 'https://naver.me/GUwS2M8r', NULL, '영업시간: 월,화,수,목,금,토,일 00:00-24:00
비고: https://royalamcgd.com/
https://blog.naver.com/seoulamc0075
https://www.instagram.com/ramcgd', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(926, 'ce38a8d2-4f89-538f-9b5d-67e7e83c04b1', '서울', '서울특별시', NULL, '강동구', '고덕 동물의료센터', '05222', '서울특별시 강동구 고덕로 399, 209호 (고덕동, 고덕센트럴푸르지오)', '서울특별시 강동구 고덕동 210-1 고덕센트럴푸르지오 209호', '02-441-7585', '324000001020210005', '2021-11-09', NULL, 'https://naver.me/xprZAq9x', NULL, '영업시간: 월,화,수,목,금 10:00-20:00(접수마감 19:30)
토 10:00-18:00(접수마감 17:30)
매주 일요일 정기휴무
비고: https://blog.naver.com/godeokamc
https://www.instagram.com/godeokamc', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(927, 'edaa22fe-8116-531b-8c33-ea3bcb554a0d', '서울', '서울특별시', NULL, '강동구', '24시 더파크동물의료센터', '05399', '서울특별시 강동구 성내로 48, 씨네월드 1층 (성내동)', '서울특별시 강동구 성내동 549-1 씨네월드', '02-6949-2475', '324000001020220001', '2022-06-30', NULL, 'https://naver.me/xbAU8p8A', NULL, '영업시간: 월,화,수,목,금,토,일 00:00-24:00
비고: https://blog.naver.com/24thepark24
https://www.instagram.com/24theparkamc', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(928, 'f9c5e480-9fc6-51f1-8ef6-daa7c0068e98', '서울', '서울특별시', NULL, '강동구', '양지가축동물병원', '05350', '서울특별시 강동구 천호대로191길 6(길동)', '서울특별시 강동구 길동 402-10', '02-478-2208', '324000001020220002', '2022-10-12', NULL, 'https://naver.me/xLWmnTPi', NULL, '영업시간: 월,화,수,목,금 10:00-18:00
토 10:00-16:00
휴게시간 13:00-14:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(929, '08d67e79-a53d-545e-a2f0-6d0cffb7eac7', '서울', '서울특별시', NULL, '강동구', '강동 아이안동물의료센터', '05269', '서울특별시 강동구 고덕로 262, 고덕역 효성해링턴 타워 더퍼스트 122,123호 (명일동)', '서울특별시 강동구 명일동 46-2 고덕역 효성해링턴 타워 더퍼스트 123호', '0507-1354-2203', '324000001020220003', '2022-10-24', NULL, 'https://naver.me/xv3G8Hf6', NULL, '영업시간: 월,화,목,금,토 10:00-19:00
수 10:00-18:00
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://www.aianamc.co.kr/
https://blog.naver.com/aianamc
https://www.instagram.com/aian_amc', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(930, 'b60f07e8-993c-5e16-bdc9-33bcd7b0d393', '서울', '서울특별시', NULL, '강동구', '피카소동물병원', '05222', '서울특별시 강동구 고덕로83길 32, 2층 (고덕동)', '서울특별시 강동구 고덕동 191-3', '02-3427-6419', '324000001020230001', '2023-03-07', NULL, 'https://naver.me/xP8fmO5c', NULL, '영업시간: 월,화,수,목,금,토 09:30-20:00
매주 일요일 정기휴무
비고: https://blog.naver.com/picasso_amc
https://www.instagram.com/picasso_amc', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(931, '9e554fdb-c9ee-5576-a34f-4f2d4c28595d', '서울', '서울특별시', NULL, '강동구', '상일쓰담쓰담동물병원', '05282', '서울특별시 강동구 구천면로 670, 2층 (상일동)', '서울특별시 강동구 상일동 226', '0507-1368-8309', '324000001020230002', '2023-09-25', NULL, 'https://naver.me/GJTJuauh', NULL, '영업시간: 월,화,수,목 09:30-19:30(접수마감 19:00)
금 09:30-20:30(접수마감 20:00)
토 09:30-16:30(접수마감 16:00)
매주 일요일 정기휴무
비고: https://blog.naver.com/ssdssd1983
https://www.instagram.com/ssdamssdam_animal', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(932, 'bf32b1cb-0004-5ee7-9c76-95a9518a700e', '서울', '서울특별시', NULL, '강동구', '구민동물병원', '05314', '서울특별시 강동구 양재대로127길 31, 1층 (천호동)', '서울특별시 강동구 천호동 43-3', '0507-1437-1945', '324000001020240001', '2024-03-13', NULL, 'https://naver.me/xVBSjv7a', NULL, '영업시간: 월,화,수,목,금 11:00-18:00
토 11:00-16:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(933, 'a6e51a48-04b2-59f1-8e78-d31f3b56f464', '서울', '서울특별시', NULL, '강동구', '프라임 동물의료센터', '05251', '서울특별시 강동구 올림픽로 820, 서연빌딩 1층 (암사동)', '서울특별시 강동구 암사동 462-3 서연빌딩', '0507-1484-8983', '324000001020240002', '2024-04-15', NULL, 'https://naver.me/xprE1woK', NULL, '영업시간: 월,화,수,목,금,토 10:00-20:00
일 10:00-19:00
휴게시간 13:00-14:00
비고: https://blog.naver.com/hwanghj88
https://www.instagram.com/pamc_gangdong/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(934, 'f252651a-b42e-5377-915a-8327b88e57d2', '서울', '서울특별시', NULL, '강동구', '루리동물병원', '05224', '서울특별시 강동구 고덕로 353, 고덕그라시움(제1상가) 1층 제비104호 (고덕동)', '서울특별시 강동구 고덕동 693 고덕그라시움(제1상가)', '02-2088-1010', '324000001020240003', '2024-05-09', NULL, 'https://naver.me/I55Yalpc', NULL, '영업시간: 월,화,목,금 10:00-20:00(접수마감 19:45)
토,일 10:00-18:00(접수마감 17:45)
휴게시간 13:00-14:00
매주 수요일 정기휴무
비고: https://blog.naver.com/luliamc', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(935, '5d88c763-bc90-556f-9e7f-71d18cd05e6e', '서울', '서울특별시', NULL, '강동구', '강동큰숲동물병원', '05372', '서울특별시 강동구 양재대로 1384, 미림빌딩 1층 7,8,9호 (둔촌동)', '서울특별시 강동구 둔촌동 517 미림빌딩', '02-6958-7975', '324000001020240004', '2024-06-13', NULL, 'https://naver.me/xxY29aTB', NULL, '영업시간: 월,화,목,금 10:00-20:00(접수마감 19:30)
토 10:00-17:00(접수마감 16:30)
휴게시간 13:00-14:00
매주 수,일요일 정기휴무
비고: https://pf.kakao.com/_xmNdHG
https://blog.naver.com/bigforest_vet
https://www.instagram.com/bigforestvet', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(936, '08bd1527-6aee-5947-bd01-5877b9a3f385', '서울', '서울특별시', NULL, '강동구', '베베동물병원', '05326', '서울특별시 강동구 올림픽로78길 60, 2동 206호 (천호동)', '서울특별시 강동구 천호동 423-200', '02-475-7579', '324000001020240006', '2024-12-26', NULL, 'https://naver.me/Fw7EgpMI', NULL, '영업시간: 월,화,수,목,금 10:00-20:00
휴게시간 13:00-14:00
토 10:00-17:00
휴게시간 13:00-13:40
매주 일요일 정기휴무
비고: https://pf.kakao.com/_NCbTn
https://blog.naver.com/bebe-ah
https://www.instagram.com/bebe_ah7579', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(937, '83e59ab1-db55-5716-a95a-a3e9c3903720', '서울', '서울특별시', NULL, '강동구', '모여라동물병원', '05276', '서울특별시 강동구 고덕로80길 99, 제B동 1층 제B103호 (상일동, 고덕센트럴 IPARK)', '서울특별시 강동구 상일동 513 고덕센트럴 IPARK', '02-427-1173', '324000001020250001', '2025-01-10', NULL, 'https://naver.me/xWTylmUv', NULL, '영업시간: 월,화,수,목,금,토 10:00-20:00
일 10:00-18:00
휴게시간 13:00-14:00
매달 1,3번째주 일요일 정기휴무
비고: https://www.instagram.com/moyeora_vet
https://www.instagram.com/groomer._.nuri', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(938, '27879d7f-c435-5757-9ded-fa78481aa605', '서울', '서울특별시', NULL, '강동구', '포레온동물병원', '05409', '서울특별시 강동구 양재대로 1360, 포레온스테이션5 2층 2029호 (둔촌동)', '서울특별시 강동구 둔촌동 170-1 포레온스테이션5', '0507-1307-8835', '324000001020250002', '2025-02-18', NULL, 'https://naver.me/xAFvplco', NULL, '영업시간: 월,목,금 10:00-22:00(접수마감 21:30)
화,수 10:00-19:00(접수마감 18:30)
토,일 10:00-18:00(접수마감 17:30)
휴게시간 13:00-14:00
비고: https://pf.kakao.com/_pgExjn
https://blog.naver.com/foreon_ah
https://www.instagram.com/foreon_ah', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(939, '4f0d1a64-45a5-52ee-86f5-a599053ee77a', '서울', '서울특별시', NULL, '강동구', '아나동물메디컬센터', '05326', '서울특별시 강동구 올림픽로78길 60, B101동 16호 (천호동, 강동 밀레니얼 중흥S-클래스)', '서울특별시 강동구 천호동 423-200 강동 밀레니얼 중흥S-클래스', '0507-1439-3526', '324000001020250003', '2025-05-30', NULL, 'https://naver.me/GsoJxY2M', NULL, '영업시간: 수,목,금,토,일 10:00-20:00(접수마감 12:30, 19:30)
휴게시간 13:00-14:00
매주 월,화요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(940, 'e6e4e9db-b02a-54bd-81c5-4abea44b6e02', '서울', '서울특별시', NULL, '강동구', '미사랑동물병원', '05253', '서울특별시 강동구 고덕로14길 61, 1층 (암사동)', '서울특별시 강동구 암사동 469-2', '010-7253-7582', '324000001020250004', '2025-06-30', NULL, 'https://naver.me/FXwNr8JM', NULL, '비고: https://www.instagram.com/misaranghp', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(941, '4dda08f1-6d41-5e5c-be72-2e75cb867de4', '서울', '서울특별시', NULL, '강동구', '서울알레르기동물병원', '05307', '서울특별시 강동구 양재대로 1581, 1층 (천호동)', '서울특별시 강동구 천호동 34-8', '02-2039-8075', '324000001020250005', '2025-09-29', NULL, 'https://naver.me/5YSFjorL', NULL, '영업시간: 월,화,수,목,금 09:30-18:30(접수마감 18:00)
휴게시간 13:30-14:00
토 09:30-13:30(접수마감 13:00)
매주 일요일 정기휴무
비고: http://seoulallergy.co.kr/
https://blog.naver.com/primitian22
https://www.instagram.com/seoul_allergy/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(942, '2ee06863-6def-5711-b751-09b174340c91', '서울', '서울특별시', NULL, '강동구', '암사동물병원', '05241', '서울특별시 강동구 올림픽로 793, 내호빌딩 1층 (암사동)', '서울특별시 강동구 암사동 503-22 내호빌딩', '02-3426-5079', '324000001019910001', '1991-06-19', NULL, 'https://naver.me/GJTI93fb', NULL, '영업시간: 화,수,목,금 09:30-20:00
토 09:30-19:00
휴게시간 13:00-14:00
매주 월,일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(943, '16b34bc9-e487-5c6b-88ef-5de671cc6cc5', '서울', '서울특별시', NULL, '강동구', 'GD동물병원', '05283', '서울특별시 강동구 상일로 13, 1,2층 (상일동)', '서울특별시 강동구 상일동 341-2', '0507-1419-8822', '324000001019960001', '1996-05-13', NULL, 'https://naver.me/IxsgpVce', NULL, '영업시간: 월,화,수,목,금 10:00-19:30(접수마감 19:00)
토 10:00-16:00(접수마감 15:30)
휴게시간 12:30-13:30
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(944, 'a01b4bf8-1795-5b09-835c-4c07e7af7ac8', '서울', '서울특별시', NULL, '강동구', '길종합동물병원', '05350', '서울특별시 강동구 천호대로 1199, 1층 104호 (길동)', '서울특별시 강동구 길동 151', '02-484-0075', '324000001019990002', '1999-06-29', NULL, 'https://naver.me/xHg5066s', NULL, '영업시간: 월,화,수,목,금 10:00-18:30(접수마감 18:00)
토 10:00-15:30(접수마감 15:00)
휴게시간 12:30-13:30
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(945, '2c8f6ab2-3bf2-5af3-a891-5e042bac4c59', '서울', '서울특별시', NULL, '강동구', '세종동물병원', '05326', '서울특별시 강동구 구천면로 237 (천호동)', '서울특별시 강동구 천호동 397-27 24통1반', '02-484-8414', '324000001019990003', '1999-09-14', NULL, 'https://naver.me/xJi7fWmf', NULL, NULL, NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(946, 'f23d0c63-3887-54be-99cf-c50e93a6188d', '서울', '서울특별시', NULL, '강동구', '가나동물병원', '05237', '서울특별시 강동구 고덕로 101 (암사동)', '서울특별시 강동구 암사동 451-12 5통8반', '02-441-8588', '324000001020000002', '2000-05-31', NULL, 'https://naver.me/FKGdUEng', NULL, NULL, NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(947, '729c915f-c721-5711-af3f-5fd5ff5bb15f', '서울', '서울특별시', NULL, '강동구', '다래동물병원', '05320', '서울특별시 강동구 구천면로 289 (천호동)', '서울특별시 강동구 천호동 294-23', '02-474-0117', '324000001020010002', '2001-04-13', NULL, 'https://naver.me/Gubv02LM', NULL, '영업시간: 월,화,수,목,금,토 10:30-17:30
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: http://www.vetclinic.co.kr/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(948, '97175699-e741-5977-8080-446add55777f', '서울', '서울특별시', NULL, '강동구', '쥬라기동물병원', '05245', '서울특별시 강동구 올림픽로 703 (천호동)', '서울특별시 강동구 천호동 333-38', '02-488-7463', '324000001020020001', '2002-07-09', NULL, 'https://naver.me/GalkJjHh', NULL, '영업시간: 월,화,수,목,금 10:00-19:00
토 10:00-17:00
휴게시간 13:00-14:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(949, 'd7883e22-a367-557e-bb59-af8ea1e863c3', '서울', '서울특별시', NULL, '강동구', '사랑이있는동물병원', '05293', '서울특별시 강동구 구천면로 446 (명일동)', '서울특별시 강동구 명일동 329-1', '02-428-7893', '324000001020020003', '2002-10-30', NULL, 'https://naver.me/GT4iWmXF', NULL, '영업시간: 월,화,수,목,금 10:00-18:00(접수마감 17:30)
토 10:00-16:00(접수마감 15:30)
매주 일요일 정기휴무
비고: https://blog.naver.com/kycyh07', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(950, '4f035f2e-2a65-5c27-8c07-6ab72529204e', '서울', '서울특별시', NULL, '강동구', '두루동물병원', '05271', '서울특별시 강동구 구천면로 498-1 (명일동)', '서울특별시 강동구 명일동 249-6', '02-442-7772', '324000001020030001', '2003-05-30', NULL, 'https://naver.me/xBwWLysf', NULL, '영업시간: 월,화,수,목,금 10:00-20:00
토 10:00-18:00
휴게시간 12:00-13:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(951, 'cb3100d6-c628-50b0-8486-2490c383b29c', '서울', '서울특별시', NULL, '강동구', '강동동물병원', '05316', '서울특별시 강동구 양재대로121길 13, 101동 102호 (천호동, 동인씨엘로)', '서울특별시 강동구 천호동 52-15 동인씨엘로', '02-472-7343', '324000001020030002', '2003-06-07', NULL, 'https://naver.me/xv32G99H', NULL, '영업시간: 월,화,수,목,금,토 10:00-20:00
일 15:00-19:00', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(952, 'b17f1436-0b59-543f-b286-bcd954e660ab', '서울', '서울특별시', NULL, '강동구', '둔촌동물병원', '05376', '서울특별시 강동구 양재대로 1385 (성내동)', '서울특별시 강동구 성내동 415-1', '02-474-5100', '324000001020030003', '2003-06-07', NULL, 'https://naver.me/5wW6rEDB', NULL, '영업시간: 월,화,수,목,금 10:00-18:30
토 10:00-16:00
휴게시간 12:50-13:30
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(953, 'ca02e6f3-2249-5f73-8eb9-b6b1ae9ba3f7', '서울', '서울특별시', NULL, '강동구', '해태동물병원', '05269', '서울특별시 강동구 동남로73길 26 (명일동)', '서울특별시 강동구 명일동 47-12', '02-427-5685', '324000001020030005', '2003-06-07', NULL, 'https://naver.me/GMmSGLaY', NULL, '영업시간: 월,화,수,목,금,토 10:00-20:00
휴게시간 13:00-14:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(954, 'bd068f77-20bc-55de-b58e-b9553efb3804', '서울', '서울특별시', NULL, '강동구', '씨에이치동물병원', '05309', '서울특별시 강동구 구천면로 322 (천호동)', '서울특별시 강동구 천호동 233-145 19통4반', '0507-1358-7510', '324000001020030009', '2003-03-07', NULL, 'https://naver.me/FTXIdY13', NULL, '영업시간: 월,화,수,목,금 10:00-19:30
토 10:00-16:30
휴게시간 12:30-13:30
매주 일요일 정기휴무
비고: https://blog.naver.com/chlea', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(955, '82b088d7-7f18-5314-8c57-9d7c2deaee10', '서울', '서울특별시', NULL, '강동구', '열린종합동물병원', '05343', '서울특별시 강동구 양재대로 1508(길동)', '서울특별시 강동구 길동 348-5', '02-487-7575', '324000001020040003', '2004-04-13', NULL, 'https://naver.me/FA2eqCzv', NULL, '영업시간: 월,화,수,목,금 10:00-20:00(접수마감 19:00)
토 10:00-17:00(접수마감 16:00)
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(956, '60a39509-aabd-5103-8da1-7c1ce8a3e8e3', '서울', '서울특별시', NULL, '강동구', '박형우동물병원', '05391', '서울특별시 강동구 올림픽로 568, EMK빌딩 2층 (성내동)', '서울특별시 강동구 성내동 322-6 EMK빌딩', '02-488-8275', '324000001020040005', '2004-05-31', NULL, 'https://naver.me/xtgogZS6', NULL, '영업시간: 월,화,수,금,토 10:00-20:00
매주 목,일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now);
START TRANSACTION;
SET @hospital_seed_id_base = (SELECT COALESCE(MAX(`id`), 0) FROM `hospital`);
INSERT INTO `hospital` (`id`, `uuid`, `region`, `si`, `gun`, `gu`, `name`, `zip_code`, `road_address`, `lot_address`, `tel`, `mgmt_no`, `licensed_at`, `business_no`, `homepage_url`, `logo_url`, `remark`, `latitude`, `longitude`, `geohash`, `created_at`, `updated_at`)
SELECT (@hospital_seed_id_base + s.`id`), s.`uuid`, s.`region`, s.`si`, s.`gun`, s.`gu`, s.`name`, s.`zip_code`, s.`road_address`, s.`lot_address`, s.`tel`, s.`mgmt_no`, s.`licensed_at`, s.`business_no`, s.`homepage_url`, s.`logo_url`, s.`remark`, s.`latitude`, s.`longitude`, s.`geohash`, s.`created_at`, s.`updated_at`
FROM `_hospital_seoul_seed_1113` AS s
WHERE NOT EXISTS (
    SELECT 1 FROM `hospital` AS h
    WHERE h.`uuid` = s.`uuid` OR h.`mgmt_no` = s.`mgmt_no`
)
ORDER BY s.`id`;
SELECT ROW_COUNT() AS inserted_hospital_count;
COMMIT;
DROP TEMPORARY TABLE `_hospital_seoul_seed_1113`;
