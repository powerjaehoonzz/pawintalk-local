-- 원본 파일: 유니온클래스_전국동물병원 목록 - 경기1110.xlsx - 인천.csv
-- 인천 동물병원 hospital 시드 (MySQL 8.x / MariaDB, UTF-8)
-- 첨부 DDL로 hospital 테이블을 먼저 생성한 뒤 선택한 데이터베이스에서 실행하십시오.
-- 259건. 기존 uuid 또는 mgmt_no와 일치하는 행은 변경하지 않고 건너뜁니다.
-- id는 실행 시 MAX(id) + CSV No로 배정합니다. AUTO_INCREMENT는 필요하지 않습니다.
-- uuid는 고정 namespace와 관리번호로 만든 UUIDv5입니다.
-- region=인천, si=인천광역시, 군은 gun에, 구는 gu에 주소 원문을 기준으로 저장합니다.
-- 원본 주소의 행정구역 표기는 외부 검증 없이 보존했습니다.
-- No 216 권역 더블은 지번주소를 근거로 인천으로 보완했습니다.
-- No 216 도로명주소의 병원명은 remark로 이동하고 road_address=NULL로 처리했습니다.
-- 링크는 지도/플레이스 링크도 포함한 원본 URL입니다. homepage_url에 그대로 저장합니다.
-- tel=원본 첫 번호. 추가 전화번호/영업시간/비고는 remark에 저장합니다.
-- 우편번호는 앞자리 0을 포함한 문자열로 보존합니다. 좌표/지오해시는 원본에 없어 NULL입니다.
-- 수의사/소속 관계는 계정·면허 등 필수 정보 부족으로 만들지 않습니다.
-- 서치 일자와 소속 수의사 원문은 hospital_unmapped_source.csv에 보존했습니다.
-- created_at/updated_at은 실행 시각입니다. 인허가일과 구분됩니다.
-- 단일 실행자 전제: 실행 중 hospital에 다른 쓰기 작업을 하지 마십시오.
-- 트랜잭션 원자성은 hospital이 InnoDB일 때 보장됩니다.
-- 오류 발생 시 클라이언트에서 중단하고 ROLLBACK 하십시오(mysql --force 사용 금지).
-- 재실행 시 기존 행을 업데이트하지 않습니다. 원본 내용 변경은 별도 갱신이 필요합니다.

use svc_clinic;

SET NAMES utf8mb4;
DROP TEMPORARY TABLE IF EXISTS `_hospital_incheon_seed_1110`;
CREATE TEMPORARY TABLE `_hospital_incheon_seed_1110` LIKE `hospital`;
SET @hospital_seed_now = CURRENT_TIMESTAMP;
INSERT INTO `_hospital_incheon_seed_1110` (`id`, `uuid`, `region`, `si`, `gun`, `gu`, `name`, `zip_code`, `road_address`, `lot_address`, `tel`, `mgmt_no`, `licensed_at`, `business_no`, `homepage_url`, `logo_url`, `remark`, `latitude`, `longitude`, `geohash`, `created_at`, `updated_at`) VALUES
(1, '51265b4b-309a-5789-a559-09663dfbd937', '인천', '인천광역시', NULL, '영종구', '숨빛동물병원', '23242', '인천광역시 영종구 영종대로 190, 더 예스 스카이 2층 201호 (운서동)', '인천광역시 영종구 운서동 3088-7 더 예스 스카이', '032-751-9963', '349100001020260002', '2026-02-05', NULL, 'https://naver.me/5xaPoCGY', NULL, '영업시간: 월,금 09:45-20:30(접수마감 20:20)
화,수,목 09:45-18:30(접수마감 18:20)
일 09:45-17:00(접수마감 16:50)
휴게시간 13:00-14:00
매주 토요일 정기휴무
비고: https://soombitvc.com/
https://blog.naver.com/soombitvc', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(2, '4c17e762-e798-573d-ad55-3ae8a8027cfd', '인천', '인천광역시', NULL, '중구', '한양한방동물병원', '22318', '인천광역시 중구 우현로90번길 27, 1층 (용동)', '인천광역시 중구 용동 133', '032-761-6560', '349000001020010003', '2001-10-17', NULL, 'https://naver.me/5EUZPbj2', NULL, '영업시간: 수,목,금,토 10:00-17:00(접수마감 16:30)
휴게시간 12:00-14:00
매주 월,화,일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(3, '5ada7c8f-8b94-5ea7-beae-2fdbae592fa7', '인천', '인천광역시', NULL, '중구', '현대동물병원', '22329', '인천광역시 중구 제물량로 60-1 (신흥동3가)', '인천광역시 중구 신흥동3가 6-11', '032-885-7578', '349000001020050003', '2005-06-09', NULL, 'https://naver.me/FSwAH9OU', NULL, '영업시간: 월,화,수,목,금 10:00-19:00
휴게시간 13:00-14:00
토 10:00-17:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(4, '134d467e-eb40-53c0-b48e-f8cfc9e76c42', '인천', '인천광역시', NULL, '중구', '참동물병원', '22322', '인천광역시 중구 우현로 51 (내동)', '인천광역시 중구 내동 209-42', '032-772-7533', '349000001020070001', '2007-02-27', NULL, 'https://naver.me/FNtpzWAs', NULL, NULL, NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(5, '8f9206e0-b2b6-5941-aaa8-d443850a8120', '인천', '인천광역시', NULL, '영종구', '신공항동물병원', '23249', '인천광역시 영종구 운남동로3번길 9, 1층 (운남동)', '인천광역시 영종구 운남동 1570-2', '032-751-4598', '349100001020040001', '2004-01-14', NULL, 'https://naver.me/55rjUziu', NULL, '영업시간: 월,화,수,목,금 10:00-18:00
토 10:00-16:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(6, '55da1791-74e1-56f5-ab9a-0b2250a42c42', '인천', '인천광역시', NULL, '영종구', '하늘동물병원', '23211', '인천광역시 영종구 영종대로 90 (운서동,시에로빌 103호)', '인천광역시 영종구 운서동 2789-2 시에로빌 103호', '0507-1455-8280', '349100001020120001', '2012-03-16', NULL, 'https://naver.me/FsRI1qjv', NULL, '영업시간: 월,화,수,목,금 10:00-19:00(접수마감 12:30, 18:30)
휴게시간 13:00-14:00
토 10:00-14:00(접수마감 13:30)
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(7, '1a37c327-f404-547c-80e1-0dff8e45a13f', '인천', '인천광역시', NULL, '영종구', '위드펫동물병원', '23311', '인천광역시 영종구 하늘달빛로 90-27, 동오프라자 2층 207호 (중산동)', '인천광역시 영종구 중산동 1876-8', '032-751-7502', '349100001020140001', '2014-07-16', NULL, 'https://naver.me/Fw7mMbPi', NULL, '영업시간: 월,화,수,목,금,토 10:00-20:00(접수마감 19:00)
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://www.instagram.com/withpet1/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(8, '1b68ac99-88da-5367-9be6-24b566ed6664', '인천', '인천광역시', NULL, '영종구', '숲속동물병원', '23303', '인천광역시 영종구 자연대로 40, 109호 (중산동, 비젼프라자II)', '인천광역시 영종구 중산동 1886-20', '032-752-4575', '349100001020170001', '2017-05-24', NULL, 'https://naver.me/5nex24mK', NULL, '영업시간: 월,화,수,금,토 10:00-19:30(접수마감 18:30)
휴게시간 13:00-14:00
일 10:00-13:30(접수마감 12:30)
매주 목요일 정기휴무
비고: https://blog.naver.com/cindys73', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(9, '783e3daf-cffa-51d6-9fca-e9d7a04c43ea', '인천', '인천광역시', NULL, '영종구', '리라동물병원', '23303', '인천광역시 영종구 하늘중앙로195번길 20, 1층 104호 (중산동)', '인천광역시 영종구 중산동 1884-2', '032-710-5015', '349100001020210001', '2021-11-10', NULL, 'https://naver.me/5CWc3i0e', NULL, '영업시간: 월,화,수,목,금 10:00-19:00
휴게시간 13:00-14:00
토 10:00-16:00
매주 일요일 정기휴무
비고: https://blog.naver.com/lilaamc
https://www.instagram.com/lila_animalhospital', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(10, '4983b705-c065-5129-93cf-ef717e8a5722', '인천', '인천광역시', NULL, '영종구', '영종H동물의료센터', '23311', '인천광역시 영종구 자연대로 47, 스타타워2 101호 (중산동)', '인천광역시 영종구 중산동 1873-3', '032-752-7515', '349100001020220001', '2022-01-20', NULL, 'https://naver.me/x3j7taa7', NULL, '영업시간: 월,화,수,목,금,토,일 11:00-21:00(접수마감 20:00)
휴게시간 13:00-14:00
비고: https://blog.naver.com/yjhamc22
https://www.instagram.com/yjhamc23', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(11, 'a58362f0-b714-5742-8837-b6df303b41de', '인천', '인천광역시', NULL, '영종구', '우주동물병원', '23247', '인천광역시 영종구 영종대로327번길 17, 101호 (운서동)', '인천광역시 영종구 운서동 2929-4', '032-721-7475', '349100001020240002', '2024-02-22', NULL, 'https://naver.me/FV7YmlYD', NULL, '영업시간: 월,화,수,목,금 10:00-20:00
토 10:00-18:00
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://blog.naver.com/woojooah
https://www.instagram.com/woojooah', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(12, 'e65279ca-c6d8-5a58-a084-07875c580aff', '인천', '인천광역시', NULL, '영종구', '24시이은동물의료센터', '23303', '인천광역시 영종구 하늘중앙로195번길 14, 이은스퀘어 3층 303호 (중산동)', '인천광역시 영종구 중산동 1884-1 이은스퀘어', '0507-1342-6753', '349100001020260001', '2026-01-20', NULL, 'https://naver.me/5f5lcKKR', NULL, '영업시간: 월,화,수,목,금,토,일 00:00-24:00
휴게시간 13:00-14:00, 21:00-22:00
비고: https://blog.naver.com/24eunamc
https://www.instagram.com/24_eun_ah/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(13, '407724ff-bf5b-5d86-a890-bb54f259096a', '인천', '인천광역시', NULL, '제물포구', '경동동물병원', '22321', '인천광역시 제물포구 개항로 68', '인천광역시 제물포구 경동 240-60', '032-765-9988', '349000001019940001', '1994-08-16', NULL, 'https://naver.me/FfewzGAS', NULL, NULL, NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(14, '7dbbc887-3df6-571f-8d8d-00b7255bc9cf', '인천', '인천광역시', NULL, '제물포구', '참동물병원', '22322', '인천광역시 제물포구 우현로 51 (내동)', '인천광역시 제물포구 내동 209-42', '032-772-7533', '350100001020071001', '2007-02-27', NULL, 'https://naver.me/FNtpzWAs', NULL, NULL, NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(15, '23a556f6-5b02-509a-bbc2-aff5f479db8b', '인천', '인천광역시', NULL, '제물포구', '송림동물병원', '22545', '인천광역시 제물포구 송림로 113, 송영빌딩 2층 (송림동)', '인천광역시 제물포구 송림동 49-13 송영빌딩', '032-772-8275', '350100001020110001', '2011-03-21', NULL, 'https://naver.me/FLyAONF7', NULL, '영업시간: 월,화,수,목,금,토 10:00-18:00(접수마감 17:30)
일 10:00-16:00(접수마감 15:30)
휴게시간 12:30-13:30
비고: https://blog.naver.com/zoozoovet', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(16, 'ee839384-74c0-5a1e-95d8-9c4dd6a62920', '인천', '인천광역시', NULL, '제물포구', '동산동물병원', '22558', '인천광역시 제물포구 동산로 78 (송림동)', '인천광역시 제물포구 송림동 60-30', '032-763-7833', '350100001020140001', '2014-01-02', NULL, 'https://naver.me/GJTWGeZQ', NULL, NULL, NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(17, '07341124-2bde-5291-b5a6-553ec92b71a5', '인천', '인천광역시', NULL, '제물포구', '인천종합동물병원', '22551', '인천광역시 제물포구 솔빛로 2, 1층 (송현동)', '인천광역시 제물포구 송현동 99-15', '032-765-0112', '350100001020210001', '2021-04-15', NULL, 'https://naver.me/Fnm09WoP', NULL, '영업시간: 월,화,수,목,금 10:30-19:00(접수마감 18:30)
휴게시간 13:00-14:00
토 10:30-15:00(접수마감 14:30)
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(18, '2cdb4c64-9c46-5099-98b2-82b34b7cef3a', '인천', '인천광역시', NULL, '제물포구', '경동동물병원', '22321', '인천광역시 제물포구 개항로 68 (경동)', '인천광역시 제물포구 경동 240-60', '032-765-9988', '350100001019941001', '1994-08-16', NULL, 'https://naver.me/FfewzGAS', NULL, NULL, NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(19, '5b51246b-7290-589e-b15b-801f61174fe4', '인천', '인천광역시', NULL, '제물포구', '한양한방동물병원', '22318', '인천광역시 제물포구 우현로90번길 27, 1층 (용동)', '인천광역시 제물포구 용동 133', '032-761-6560', '350100001020011003', '2001-10-17', NULL, 'https://naver.me/5EUZPbj2', NULL, '영업시간: 수,목,금,토 10:00-17:00(접수마감 16:30)
휴게시간 12:00-14:00
매주 월,화,일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(20, '6f819fb3-5d43-5923-aa92-e35e5f550430', '인천', '인천광역시', NULL, '제물포구', '현대동물병원', '22329', '인천광역시 제물포구 제물량로 60-1 (신흥동3가)', '인천광역시 제물포구 신흥동3가 6-11', '032-885-7578', '350100001020051003', '2005-06-09', NULL, 'https://naver.me/FSwAH9OU', NULL, '영업시간: 월,화,수,목,금 10:00-19:00
휴게시간 13:00-14:00
토 10:00-17:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(21, 'ba588424-12bf-5546-90db-0693b50dfa78', '인천', '인천광역시', NULL, '미추홀구', '중앙동물병원약품', '22141', '인천광역시 미추홀구 경인로 417-1 (주안동)', '인천광역시 미추홀구 주안동 72-11', '032-425-3100', '351000001019880001', '1988-11-26', NULL, 'https://naver.me/x8tpUN1h', NULL, '영업시간: 월,화,수,목,금 09:00-18:10
토 09:00-17:00
일 10:00-16:00', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(22, '77e45597-ffb7-5bb0-932a-2b71f27151a1', '인천', '인천광역시', NULL, '미추홀구', '새빛동물의료센터', '22188', '인천광역시 미추홀구 독배로317번길 15, 205,206호 (용현동)', '인천광역시 미추홀구 용현동 665-9', '0507-1375-7583', '351050001020260002', '2026-08-31', '563-13-02872', 'https://naver.me/IMZKhbcX', NULL, '영업시간: 월,화,수,목,금,토 09:30-20:00(접수마감 19:30)
일 09:30-18:00(접수마감 17:30)
휴게시간 13:00-14:00
비고: http://newlight2026.com/landing.php
https://blog.naver.com/newlight_amc
https://www.instagram.com/newlight_amc_2026/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(23, '19ae1065-9a40-591b-914c-d8614ed59acb', '인천', '인천광역시', NULL, '미추홀구', '안상수동물병원', '22186', '인천광역시 미추홀구 낙섬중로 53, 1층 (용현동)', '인천광역시 미추홀구 용현동 622-149', '0507-1342-1537', '351000001019920001', '1992-11-07', NULL, 'https://naver.me/GcteqYbu', NULL, '영업시간: 월,화,수,목,금 09:30-19:00
휴게시간 13:00-14:00
토 09:30-15:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(24, '500bb7c9-ad9e-5e28-b284-003a101c8c87', '인천', '인천광역시', NULL, '미추홀구', '24시건국본동물병원', '22227', '인천광역시 미추홀구 인하로 287, 2층 (주안동)', '인천광역시 미추홀구 주안동 1464-22', '0507-1376-0117', '351000001020030001', '2003-03-04', NULL, 'https://naver.me/x0UWfJHS', NULL, '영업시간: 월,화,목,금,토,일 09:30-20:00(접수마감 19:00)
매주 수요일 정기휴무
추가 전화번호: 032-864-0075
비고: https://blog.naver.com/kvet95', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(25, 'cf95a9b5-8b74-5b2d-9762-44eab29e978b', '인천', '인천광역시', NULL, '미추홀구', '지오동물병원', '22210', '인천광역시 미추홀구 소성로 121 (학익동)', '인천광역시 미추홀구 학익동 437-31', '032-872-7582', '351000001020030006', '2010-05-03', NULL, 'https://naver.me/xk1lruuR', NULL, '영업시간: 월,화,수,목,금 10:00-19:00
토 10:00-16:00
휴게시간 13:00-14:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(26, 'eba3441e-b21a-5c21-98aa-f0edbb541fa5', '인천', '인천광역시', NULL, '미추홀구', '온누리동물병원', '22182', '인천광역시 미추홀구 인주대로 168 (용현동)', '인천광역시 미추홀구 용현동 146-275', '032-866-5725', '351000001020040002', '2004-04-10', NULL, 'https://naver.me/58NlgKQY', NULL, '영업시간: 월,화,수,목,금 09:00-16:00
휴게시간 12:00-13:00
토 09:00-12:30
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(27, '6790b246-8d1e-5884-8b23-0869640d5633', '인천', '인천광역시', NULL, '미추홀구', '아라종합동물병원', '22132', '인천광역시 미추홀구 주안로 73 (주안동)', '인천광역시 미추홀구 주안동 241-9', '032-886-0079', '351000001020040003', '2004-06-17', NULL, 'https://naver.me/FdCaQZj2', NULL, '영업시간: 월,화,수,목,금 09:00-19:30
토 09:00-17:00
매주 일요일 정기휴무
비고: https://cafe.daum.net/ARAamc', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(28, '4b81749b-0648-5859-a7bd-031b4f67f185', '인천', '인천광역시', NULL, '미추홀구', '주안동물병원', '22128', '인천광역시 미추홀구 석정로 400 (주안동)', '인천광역시 미추홀구 주안동 24-2', '0507-1330-0095', '351000001020070001', '2007-05-08', NULL, 'https://naver.me/5Q3Y61tc', NULL, '영업시간: 월,화,수,목,금 10:00-19:00
토 10:00-18:00
휴게시간 12:00-13:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(29, '38f8a68d-c94c-5941-9cef-143671518d69', '인천', '인천광역시', NULL, '미추홀구', '삼성종합동물병원', '22157', '인천광역시 미추홀구 인주대로 277 (주안동)', '인천광역시 미추홀구 주안동 678-6', '0507-1472-2529', '351000001020070004', '2007-11-19', NULL, 'https://naver.me/ID3uof8h', NULL, '영업시간: 월,화,수,목,금 10:00-19:00(접수마감 18:30)
토 10:00-18:00(접수마감 17:30)
휴게시간 13:00-14:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(30, 'a2b14f75-15da-5db8-81a4-dc4624f92244', '인천', '인천광역시', NULL, '미추홀구', '아나파동물병원', '22154', '인천광역시 미추홀구 경인로 354 (주안동)', '인천광역시 미추홀구 주안동 505-3', '032-876-7585', '351000001020110001', '2011-03-04', NULL, 'https://naver.me/GubcOw5n', NULL, '영업시간: 월,화,수,목,금 10:00-19:30(접수마감 19:00)
토 10:00-17:30(접수마감 17:00)
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://blog.naver.com/vetman119', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(31, 'f69764f3-8842-5679-aa6c-da7d898233c2', '인천', '인천광역시', NULL, '미추홀구', '페트로동물병원용현분원', '22186', '인천광역시 미추홀구 토금중로 36 (용현동)', '인천광역시 미추홀구 용현동 621-68', '032-203-0072', '351000001020120001', '2012-02-06', NULL, 'https://naver.me/FvERzrf1', NULL, '영업시간: 월,화,수,목,금 10:00-19:30(접수마감 19:00)
토 10:00-17:00(접수마감 16:30)
휴게시간 13:00-14:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(32, 'fd035c7a-7885-55dd-b7cb-658510f31f9c', '인천', '인천광역시', NULL, '미추홀구', '브라운동물병원', '22178', '인천광역시 미추홀구 독배로432번길 3, 1층 (숭의동)', '인천광역시 미추홀구 숭의동 293-19 1층', '032-889-7582', '351000001020130001', '2013-01-15', NULL, 'https://naver.me/xFLaAwMU', NULL, '영업시간: 월,화,수,목,금 09:30-18:30(접수마감 18:00)
토 09:30-16:30(접수마감 16:00)
휴게시간 12:30-14:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(33, '7f875eb4-7360-5e03-9828-b033e8aad4b1', '인천', '인천광역시', NULL, '미추홀구', '아이러브펫 동물병원', '22194', '인천광역시 미추홀구 학익로80번길 11, B동 2층 208호 (학익동, 시티오씨엘 3단지)', NULL, '032-875-7566', '351000001020130004', '2013-10-29', NULL, 'https://naver.me/xxY0JvtE', NULL, '영업시간: 월,화,수,목,금 10:00-19:00
토 10:00-17:30
일 11:00-17:30
휴게시간 13:00-14:00', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(34, '42ca791d-db5c-5d00-a5b0-6473882f21dd', '인천', '인천광역시', NULL, '미추홀구', '학익동물병원', '22202', '인천광역시 미추홀구 한나루로 379 (학익동, 제중빌딩)', '인천광역시 미추홀구 학익동 214-4', '032-868-2626', '351000001020160001', '2016-02-29', NULL, 'https://naver.me/FDn7RZta', NULL, '영업시간: 월,화,수,목,금 10:00-20:00
토,일 10:00-18:00', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(35, 'b0a7dc14-4ea7-500e-b376-4951ef633a84', '인천', '인천광역시', NULL, '미추홀구', '바른동물병원', '22202', '인천광역시 미추홀구 소성로 136 (학익동)', '인천광역시 미추홀구 학익동 260-22', '0507-1408-8907', '351000001020160002', '2016-07-22', NULL, 'https://naver.me/GCvZowPw', NULL, '영업시간: 월,화,수,목,금,토 10:00-19:00
휴게시간 12:30-13:30
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(36, 'd0249011-b5e7-5f7f-a4f1-82423eedb568', '인천', '인천광역시', NULL, '미추홀구', '하인츠동물병원', '22188', '인천광역시 미추홀구 독배로 305, 201호 (용현동)', '인천광역시 미추홀구 용현동 604-5 이한프라자', '032-204-7707', '351000001020170001', '2017-11-14', '223-17-00673', 'https://naver.me/GhbqLFyT', NULL, '영업시간: 월,화,수,목,금 10:00-18:30
토 10:00-17:30
일 10:00-16:30
휴게시간 13:00-14:00
비고: http://www.xn--2q1b33lz8aq6u5xae60atvm.com/
https://blog.naver.com/heinz-ah
https://www.instagram.com/heinz__ah/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(37, '63ada37b-502f-57c2-bd11-51c570fc0cf4', '인천', '인천광역시', NULL, '미추홀구', '펫홈종합동물병원', '22151', '인천광역시 미추홀구 미추홀대로 620, 1층 (주안동)', '인천광역시 미추홀구 주안동 1471-11', '032-427-7588', '351000001020180001', '2018-05-28', NULL, 'https://naver.me/IMyTPBJC', NULL, '영업시간: 월,화,수,목,금,토,일 10:00-20:00
휴게시간 12:30-13:30', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(38, 'c293de55-02c2-5640-b958-7422aed8f8e4', '인천', '인천광역시', NULL, '미추홀구', '노아동물병원', '22114', '인천광역시 미추홀구 숙골로 90, 도화프라자 201호 (도화동)', '인천광역시 미추홀구 도화동 1006-8 도화프라자', '032-874-2202', '351050001020180001', '2018-10-11', NULL, 'https://naver.me/FiopS01Q', NULL, '영업시간: 월,목,금,토 10:00-18:00(접수마감 17:30)
화 10:00-21:00(접수마감 20:30)
휴게시간 13:00-14:00
수 10:00-15:00(접수마감 14:30)
매주 일요일 정기휴무
비고: https://cafe.naver.com/noahanimalhospital
https://www.instagram.com/noahah_icn', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(39, '50ee1f72-5b3f-543d-892d-df34674c9e0d', '인천', '인천광역시', NULL, '미추홀구', '사랑애동물메디컬센터', '22149', '인천광역시 미추홀구 경인로 428, 1층 (주안동)', '인천광역시 미추홀구 주안동 302-1 삼성생명빌딩', '0507-1343-0120', '351050001020190001', '2019-05-20', NULL, 'https://naver.me/FvEDmTNh', NULL, '영업시간: 월,화,수,목,금,토 10:00-20:00
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://blog.naver.com/loveamc119', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(40, '658e605f-ee6c-524c-837d-6d0a76fdc8a7', '인천', '인천광역시', NULL, '미추홀구', '주안동물메디컬센터', '22227', '인천광역시 미추홀구 미추홀대로 594, 동경프라자 1층 (주안동)', '인천광역시 미추홀구 주안동 1467 동경프라자', '0507-1477-7589', '351050001020190002', '2019-06-26', NULL, 'https://naver.me/5apTW2QP', NULL, '영업시간: 월,화,수,목,금 10:00-19:00(접수마감 18:30)
토,일 10:00-18:00(접수마감 17:30)
휴게시간 12:30-13:30
비고: https://blog.naver.com/sydney_7588
https://www.instagram.com/zooan_amc/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(41, '6bcaf22d-d819-5051-be00-28f22955b68f', '인천', '인천광역시', NULL, '미추홀구', '24시포인트동물의료센터', '22187', '인천광역시 미추홀구 낙섬중로 78 (용현동)', '인천광역시 미추홀구 용현동 577-42', '032-882-8275', '351050001020200001', '2020-10-26', NULL, 'https://naver.me/xoHiswCP', NULL, '영업시간: 월,화,수,목,금,토,일 00:00-24:00
휴게시간 13:00-14:00
비고: http://pointamc.com/
https://blog.naver.com/pointamc
https://www.instagram.com/pointamc', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(42, 'b8a008bf-12fd-5cf4-ae4e-b3a92dfa23f3', '인천', '인천광역시', NULL, '미추홀구', '24시퍼스트동물의료센터', '22143', '인천광역시 미추홀구 경원대로 890, 101,111호 (주안동, 보미 리즌빌)', '인천광역시 미추홀구 주안동 929-16 보미 리즌빌', '0507-1438-6333', '351050001020210001', '2021-10-25', '326-21-01468', 'https://naver.me/xRhD6Qed', NULL, '영업시간: 월,화,수,목,금,토,일 00:00-24:00
비고: https://blog.naver.com/24-first', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(43, 'a5e62dfb-2ea1-5a22-a9e1-e806b53b3531', '인천', '인천광역시', NULL, '미추홀구', '으뜸동물의료센터', '22148', '인천광역시 미추홀구 미추홀대로 662, 1층, 지하1층 (주안동)', '인천광역시 미추홀구 주안동 465-2', '0507-1368-4904', '351050001020220001', '2022-08-08', '814-22-01545', 'https://naver.me/FV7Qk2l3', NULL, '영업시간: 월,화,수,목,금,토,일 10:00-21:00(접수마감 20:30)
비고: https://blog.naver.com/prologue/PrologueList.naver?blogId=uttomah
https://www.instagram.com/uttom.ah
https://pf.kakao.com/_fwWqxj', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(44, '232f6d1a-1b21-50d5-b938-ccef5269ebd3', '인천', '인천광역시', NULL, '미추홀구', '서울든든동물병원 인천', '22237', '인천광역시 미추홀구 소성로294번길 17-32, 로얄캐슬 상가 105-106호 (문학동)', NULL, '032-432-8575', '351050001020240001', '2024-08-02', NULL, 'https://naver.me/xUwW21Fq', NULL, '영업시간: 화,수,목,금,토 10:00-19:00(접수마감 18:30)
일 09:00-19:00(접수마감 18:30)
휴게시간 13:00-14:00
매주 월요일 정기휴무
비고: https://blog.naver.com/parkkies
https://www.instagram.com/seouldeundeunanimalhospital/
https://pf.kakao.com/_JzPxoG', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(45, 'a554de05-e96b-5b36-9211-2b7c0d9929d6', '인천', '인천광역시', NULL, '미추홀구', '스마트동물병원', '22164', '인천광역시 미추홀구 경인로 154, 하람엘스퀘어 2층 (숭의동)', '인천광역시 미추홀구 숭의동 1-5 하람엘스퀘어', '0507-1372-5540', '351050001020240002', '2024-11-06', NULL, 'https://naver.me/Fmf4PqCt', NULL, '영업시간: 월,화,수,목,금,토,일 11:00-20:30(접수마감 20:00)
휴게시간 14:00-15:00
비고: https://pf.kakao.com/_xiPqun
https://blog.naver.com/smart-ah
https://www.instagram.com/smart__amc/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(46, '3aec2b69-3599-534e-980e-707036d3afe0', '인천', '인천광역시', NULL, '미추홀구', '온동물병원', '22224', '인천광역시 미추홀구 소성로 150, 우성메디토피아 103호 (학익동)', '인천광역시 미추홀구 학익동 255-13 우성메디토피아', '0507-1369-7582', '351050001020260001', '2026-03-18', NULL, 'https://naver.me/GbyibUUQ', NULL, '영업시간: 월,화,수,목,금 09:30-20:00
토 09:30-18:00
휴게시간 12:30-13:30
일 10:00-15:00
비고: https://cafe.naver.com/onanimalclinic', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(47, 'a01bcacc-386e-5797-9f0b-d18cddcbbca3', '인천', '인천광역시', NULL, '미추홀구', '한국동물병원', '22190', '인천광역시 미추홀구 낙섬중로 25 (용현동)', '인천광역시 미추홀구 용현동 627-399', '032-887-2952', '351000001019890002', '1989-12-28', NULL, 'https://naver.me/xOxoGXzw', NULL, NULL, NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(48, '49e70718-2c8a-5249-acf0-9482204184b4', '인천', '인천광역시', NULL, '연수구', '아롬동물암센터', '21998', '인천광역시 연수구 하모니로 124, 송도타운 302호 (송도동)', '인천광역시 연수구 송도동 8-19 302호', '0507-1311-4518', '352000001020260001', '2026-03-17', NULL, 'https://naver.me/IFEeOLPS', NULL, '영업시간: 화,수,목,금,토 10:00-19:00
휴게시간 13:00-14:00
매주 월,일요일 정기휴무
비고: https://aromamc.co.kr/
https://blog.naver.com/aromanimalcc', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(49, '72e2cf4e-e4bf-5410-9c17-d8b7a1094610', '인천', '인천광역시', NULL, '연수구', '연수동물메디컬센터', '21929', '인천광역시 연수구 샘말로7번길 9 (연수동)', '인천광역시 연수구 연수동 600-3', '032-817-5182', '352000001020190003', '2019-08-08', NULL, 'https://naver.me/xZVZjDZ9', NULL, '영업시간: 월,화,수,목,금,토,일 00:00-24:00
휴게시간 12:00-13:00
비고: https://ysamc.co.kr/
https://blog.naver.com/yeonsuamc06
https://www.instagram.com/yeonsu_amc/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(50, 'a462b7e5-8768-55c9-8bf0-9b6a3ffcc799', '인천', '인천광역시', NULL, '연수구', '포시즌 송도동물병원', '22007', '인천광역시 연수구 아트센터대로 198, 주유소 3동 2층 (송도동)', '인천광역시 연수구 송도동 30-18 주유소 3동 2층호', '0507-1343-7570', '352000001020190004', '2019-09-20', NULL, 'https://naver.me/FnmZEO1f', NULL, '영업시간: 월,화,수,목,금,토 10:00-20:00(접수마감 19:30)
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://pf.kakao.com/_avxfqs
https://blog.naver.com/chung757582
https://www.instagram.com/fssdah', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(51, 'b12d0e5c-7c65-5e6f-90a7-6199598710e6', '인천', '인천광역시', NULL, '연수구', '청아동물병원', '21916', '인천광역시 연수구 용담로 11, 시대아파트 상가동 1층 118호 (청학동)', '인천광역시 연수구 청학동 451 시대아파트 상가동 1층 118호', '032-710-7217', '352000001020220001', '2022-05-18', NULL, 'https://naver.me/GhbgOvYQ', NULL, '영업시간: 월,화,수,금,토 09:30-19:00(접수마감 18:30)
목 09:30-15:00(접수마감 14:30)
휴게시간 12:00-13:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(52, '24d375ce-15d1-5581-aacb-fc732a224b23', '인천', '인천광역시', NULL, '연수구', '플러스동물병원', '21982', '인천광역시 연수구 송도과학로27번길 15, 104동 104,105호 (송도동, 송도아메리칸타운아이파크)', '인천광역시 연수구 송도동 155 송도아메리칸타운아이파크 104동 104,105호', '032-816-2588', '352000001020220002', '2022-06-03', NULL, 'https://naver.me/FjbWg0ho', NULL, '영업시간: 월,화,수,금,토 10:00-19:00
일 10:00-18:00
휴게시간 13:00-14:00
매주 목요일 정기휴무
비고: https://blog.naver.com/sdplusah', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(53, '8b6d222e-72da-5120-a1b4-7642385a21a7', '인천', '인천광역시', NULL, '연수구', '모두애동물병원', '22020', '인천광역시 연수구 센트럴로 415, 힐스테이트 송도 더테라스 판매시설S동 170호 (송도동)', '인천광역시 연수구 송도동 316 힐스테이트 송도 더테라스 판매시설S동 170호', '0507-1455-7576', '352000001020200004', '2020-12-16', NULL, 'https://naver.me/FuzCe0MC', NULL, '영업시간: 월,화,수,목,금 10:00-20:00
토 10:00-18:00
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://blog.naver.com/justicealive123456
https://www.instagram.com/ALL_LOVEANIMAL/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(54, '93553b87-ff3a-52ed-b48f-e98e938316ec', '인천', '인천광역시', NULL, '연수구', '바른동물병원', '22018', '인천광역시 연수구 랜드마크로 68, 판매시설동 1층 8호 (송도동, 랜드마크시티센트럴더샵)', '인천광역시 연수구 송도동 311 랜드마크시티센트럴더샵 판매시설동 1층 8호', '032-330-7522', '352000001020200005', '2020-12-16', NULL, 'https://naver.me/5ZJFcZcL', NULL, '영업시간: 월,화,수,목,금 10:00-19:30
토 10:00-18:00
휴게시간 12:30-13:30
매주 일요일 정기휴무
비고: https://blog.naver.com/zodd1203
https://www.instagram.com/bareundogncat', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(55, 'e9ec68d5-4dbf-565f-b672-bf8790898ab5', '인천', '인천광역시', NULL, '연수구', '토비동물병원', '22003', '인천광역시 연수구 아트센터대로 131, 커낼워크D2 SUMMER 211호 (송도동)', '인천광역시 연수구 송도동 19-1 커낼워크D2 SUMMER 211호', '032-710-3175', '352000001020210001', '2021-11-02', NULL, 'https://naver.me/GBF1L41w', NULL, '영업시간: 월,수,금,토 10:00-19:00
화 10:00-20:00
휴게시간 12:30-13:30
매주 목,일요일 정기휴무
비고: https://blog.naver.com/tobee1175
https://www.instagram.com/tobi_1175
https://www.instagram.com/tobee_petgrooming', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(56, '822af1c1-cd5e-5645-a5da-5d6f063aecd8', '인천', '인천광역시', NULL, '연수구', '송도클로버동물병원', '22011', '인천광역시 연수구 하모니로178번길 22, 220호 (송도동)', '인천광역시 연수구 송도동 10-7 220호', '0507-1350-8119', '352000001020210002', '2021-11-10', NULL, 'https://naver.me/GeUsUqzY', NULL, '영업시간: 월,화,수,목,금,토 10:00-19:00(접수마감 18:30)
휴게시간 12:30-13:30
매주 일요일 정기휴무
비고: https://blog.naver.com/ah_clover
https://www.instagram.com/ah_clover_songdo', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(57, 'eebd3145-26c5-5193-937d-cbc019459225', '인천', '인천광역시', NULL, '연수구', '송도아이본동물의료센터', '21944', '인천광역시 연수구 능허대로 271, 1,2층 (동춘동)', '인천광역시 연수구 동춘동 816-4 1,2층', '0507-1379-7586', '352000001020220004', '2022-06-09', NULL, 'https://naver.me/GfCk9OIO', NULL, '영업시간: 월,화,수,목,금,토,일 00:00-24:00
휴게시간 13:00-14:00
비고: http://eyeboneamc.com/
https://blog.naver.com/eye_bone
https://www.instagram.com/eyebone_songdo_ah/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(58, '6a2ef4b7-187c-541c-bd60-fe7803b2be50', '인천', '인천광역시', NULL, '연수구', '투게더 동물병원', '22009', '인천광역시 연수구 인천타워대로197번길 16, 리치센트럴 2층 237호 (송도동)', '인천광역시 연수구 송도동 96 리치센트럴 2층 237호', '0507-1492-7580', '352000001020220005', '2022-07-07', NULL, 'https://naver.me/GCvfUoMY', NULL, '영업시간: 월,화,목,금 10:00-19:00(접수마감 18:30)
토 10:00-18:00(접수마감 17:30)
휴게시간 13:00-14:00
수,일 10:00-14:00(접수마감 13:30)
비고: https://pf.kakao.com/_cxdPQb
https://blog.naver.com/parkyjarmi
https://www.instagram.com/together_animal_hospital/
https://youtube.com/@together_pet_story?si=EOcuTqh47fu1y_lp', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(59, '90fd1476-cb7e-5441-a9d5-4dbbd206571f', '인천', '인천광역시', NULL, '연수구', '케어동물병원', '22001', '인천광역시 연수구 컨벤시아대로42번길 20, 303동 122, 123호 (송도동, 송도 더 프라우 3단지)', '인천광역시 연수구 송도동 15-10 송도 더 프라우 3단지', '032-833-4875', '352000001020230001', '2023-01-03', NULL, 'https://naver.me/5YF0p9su', NULL, '영업시간: 월,화,수,목,금,토 10:00-20:00
일 10:00-18:00
휴게시간 12:30-13:30
비고: https://blog.naver.com/care_ah
https://www.instagram.com/songdo_care', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(60, 'f85e345e-f55a-5c6e-9b11-5a6a2173f467', '인천', '인천광역시', NULL, '연수구', '24시 송도 온 동물의료센터', '22004', '인천광역시 연수구 인천타워대로180번길 11, B동 213호 (송도동, 더샵송도센트럴파크Ⅲ)', '인천광역시 연수구 송도동 92 더샵송도센트럴파크Ⅲ', '0507-1472-7591', '352000001020230002', '2023-04-26', NULL, 'https://naver.me/GkRWGenZ', NULL, '영업시간: 월,화,수,목,금,토,일 00:00-24:00
비고: https://blog.naver.com/24hsdonamc', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(61, 'd4042670-cb70-52ab-a5e7-05c882253a3f', '인천', '인천광역시', NULL, '연수구', '호랑이동물병원', '21986', '인천광역시 연수구 송도문화로28번길 28, 205동 110호 (송도동, 송도글로벌캠퍼스푸르지오)', '인천광역시 연수구 송도동 190-2 송도글로벌캠퍼스푸르지오 205동 110호', '0507-1479-7522', '352000001020230003', '2023-08-01', NULL, 'https://naver.me/5jJ1PNkR', NULL, '영업시간: 월,화,목,금 09:00-19:00(접수마감 18:30)
토,일 09:00-16:00(접수마감 15:30)
휴게시간 13:00-14:00
매주 수요일 정기휴무
비고: https://blog.naver.com/horangeevet
https://www.instagram.com/horangee_vet', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(62, 'e675e926-fd2e-56fa-87b1-daac4824abec', '인천', '인천광역시', NULL, '연수구', '아인동물의료센터', '22002', '인천광역시 연수구 해돋이로 160-4, 301,302,303호 (송도동)', '인천광역시 연수구 송도동 21-53 301-3호', '0507-1356-7595', '352000001020230004', '2023-09-06', NULL, 'https://naver.me/GL81cJ58', NULL, '영업시간: 월,화,수,목,금,토,일 00:00-24:00
비고: https://www.ainamc.com/
https://blog.naver.com/ainamc1
https://www.instagram.com/ain_amc', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(63, 'e78d5582-4556-57bc-975e-8d702bb172e7', '인천', '인천광역시', NULL, '연수구', '24시연희동물의료센터', '21926', '인천광역시 연수구 청능대로 93, 이리옴프라자 301동 1호 (청학동)', '인천광역시 연수구 청학동 503-4 이리옴프라자', '0507-1493-8093', '352000001020230005', '2023-12-18', NULL, 'https://naver.me/x8tneXhy', NULL, '영업시간: 월,화,수,목,금,토,일 00:00-24:00
비고: https://pf.kakao.com/_mTzxfG
https://blog.naver.com/yhamc24
https://www.instagram.com/yhamc24/
https://youtube.com/@24yhamc?si=m08wfFGxK_52ipDS', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(64, '5a9bc429-a4ef-5181-ac09-e4a0b8c14a97', '인천', '인천광역시', NULL, '연수구', '아빠동물병원', '22026', '인천광역시 연수구 아카데미로 442, 106호 (송도동, 힐스테이트 레이크 송도3차)', '인천광역시 연수구 송도동 397-5 힐스테이트 레이크 송도3차', '0507-1392-4642', '352000001020240001', '2024-04-26', NULL, 'https://naver.me/xyTMIAI1', NULL, '영업시간: 월 10:00-10:00
휴게시간 13:00-14:00, 19:00-20:30
화 10:00-03:00
수,목,금,토,일 10:00-20:00
휴게시간 13:00-14:00
비고: https://blog.naver.com/fatherah
https://www.instagram.com/father__ah/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(65, '877b3358-2a73-5ffa-bfc3-9ce8892869d5', '인천', '인천광역시', NULL, '연수구', '인천동물심장내과', '22004', '인천광역시 연수구 인천타워대로180번길 11, A동 210호 (송도동, 더샵송도센트럴파크Ⅲ)', '인천광역시 연수구 송도동 92 더샵송도센트럴파크Ⅲ', '0507-1358-6886', '352000001020240002', '2024-07-01', '768-34-01342', 'https://naver.me/FzSAuq5y', NULL, '영업시간: 화,수,목,금,토 10:00-19:00
휴게시간 13:00-14:00
매주 월,일요일 정기휴무
비고: https://icheartclinic.co.kr/
https://blog.naver.com/ic_heartclinic
https://www.instagram.com/ic_heartclinic', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(66, '13248d12-03b6-5f7e-9a2d-4bb7eb386798', '인천', '인천광역시', NULL, '연수구', '우리아이동물병원', '22007', '인천광역시 연수구 인천타워대로 365, B동 2층 219호 (송도동, 힐스테이트 송도 더스카이)', '인천광역시 연수구 송도동 30-2 힐스테이트 송도 더스카이', '0507-1377-7555', '352000001020240003', '2024-07-09', NULL, 'https://naver.me/FcmNK2FU', NULL, '영업시간: 월,화,수,목,금,토 10:00-20:00(접수마감 19:30)
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://blog.naver.com/dvmjjang
https://www.instagram.com/jangujin39?igsh=MWR5dHp3ZXA5d210eA%3D%3D', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(67, '7e666a3b-b294-50fc-8927-32e1499ff585', '인천', '인천광역시', NULL, '연수구', '초이스외과동물병원', '22007', '인천광역시 연수구 인천타워대로 365, B동 201,202호 (송도동, 힐스테이트 송도 더스카이)', '인천광역시 연수구 송도동 30-2 힐스테이트 송도 더스카이', '032-713-9000', '352000001020240004', '2024-08-23', NULL, 'https://naver.me/5XJEl59e', NULL, '영업시간: 화,수,목,금,토 10:00-19:30(접수마감 19:00)
휴게시간 13:00-14:00
매주 월,일요일 정기휴무
비고: https://blog.naver.com/choi9594
https://blog.naver.com/choice_vsc', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(68, '991e1972-56ca-55f0-a3aa-29d5db497a03', '인천', '인천광역시', NULL, '연수구', '노성남 동물병원', '21957', '인천광역시 연수구 독배로 55(옥련동)', '인천광역시 연수구 옥련동 196', '032-833-1770', '352000001020050001', '2005-03-09', NULL, 'https://naver.me/GgWIQnK0', NULL, '영업시간: 월,화,목,금 10:00-19:00
토 10:00-18:00
휴게시간 13:00-14:00
수 10:00-13:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(69, 'f7c748c3-358b-5c4d-858a-b3958c3e638b', '인천', '인천광역시', NULL, '연수구', '주주동물병원', '21997', '인천광역시 연수구 해돋이로 107, E동 10,11호 (송도동, 송도더샵퍼스트월드)', '인천광역시 연수구 송도동 4-1 송도더샵퍼스트월드 E동 10,11호', '032-858-7582', '352000001020070002', '2007-04-16', NULL, 'https://naver.me/FxF8EmnQ', NULL, '영업시간: 월,화,수,목,금 10:00-20:00(접수마감 19:30)
토 10:00-18:00(접수마감 17:30)
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://blog.naver.com/whitearms', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(70, '864ade6e-abcb-515a-aebd-d1737559828a', '인천', '인천광역시', NULL, '연수구', '퍼피클럽동물병원', '21913', '인천광역시 연수구 함박로 74-1(연수동)', '인천광역시 연수구 연수동 522-3', '032-821-8275', '352000001020090001', '2009-04-06', NULL, 'https://naver.me/xIeaernY', NULL, '영업시간: 월,화,수,목,금 09:30-19:30
토 09:30-17:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(71, 'cbc1b15b-9f9a-5de9-86fa-2d310e21b6b0', '인천', '인천광역시', NULL, '연수구', '동물사랑동물병원', '21911', '인천광역시 연수구 학나래로6번길 34, 민선빌딩 2층 (선학동)', '인천광역시 연수구 선학동 407-9 민선빌딩', '032-816-5457', '352000001019960001', '1996-07-26', NULL, 'https://naver.me/5ISjSZE4', NULL, NULL, NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(72, '24625ca4-feb6-507b-8ace-708974df6008', '인천', '인천광역시', NULL, '연수구', '이광수동물병원', '21972', '인천광역시 연수구 앵고개로 260, 맘모스빌딩 (동춘동)', '인천광역시 연수구 동춘동 936-6 맘모스빌딩', '032-812-8275', '352000001019990001', '1999-04-28', NULL, 'https://naver.me/52Rfc9c1', NULL, '영업시간: 월,화,수,목,금 10:00-19:00(접수마감 18:45)
토 10:00-15:00(접수마감 14:45)
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(73, 'cedec2af-43a6-5772-b56d-bbce669a9588', '인천', '인천광역시', NULL, '연수구', '아프리카동물병원', '21954', '인천광역시 연수구 비류대로 194, 1층 (옥련동)', '인천광역시 연수구 옥련동 304-12', '032-833-7575', '352000001019990002', '1999-04-23', NULL, 'https://naver.me/FV7ISPjP', NULL, NULL, NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(74, '09fba844-8f4e-5aae-818f-d340ce4c0964', '인천', '인천광역시', NULL, '연수구', '송도종합동물병원', '21954', '인천광역시 연수구 한나루로 185, 청학만신당 1층 101,102호 (옥련동)', '인천광역시 연수구 옥련동 336-8 청학만신당', '032-832-7588', '352000001020030002', '2003-11-27', NULL, 'https://naver.me/FIfDf6BP', NULL, '영업시간: 월,화,목,금 11:00-20:00
토,일 12:00-18:00
매주 수요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(75, '971413a9-3743-5140-a124-4d54f987e475', '인천', '인천광역시', NULL, '연수구', '24시송도오케이동물의료센터', '22007', '인천광역시 연수구 인천타워대로 365, B동 301~306호 (송도동, 힐스테이트 송도 더스카이)', '인천광역시 연수구 송도동 30-2 힐스테이트 송도 더스카이', '0507-1489-7975', '352000001020200002', '2020-10-14', NULL, 'https://naver.me/FzSiPPqq', NULL, '영업시간: 월,화,수,목,금,토,일 00:00-24:00
비고: https://okayamc.com/
https://blog.naver.com/okay24amc', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(76, '064682ca-615e-5036-a450-2a397ae604d1', '인천', '인천광역시', NULL, '연수구', '웰니스클리닉동물병원 연수점', '21975', '인천광역시 연수구 경원대로 184, 이마트 1층 (동춘동)', '인천광역시 연수구 동춘동 926-9 이마트', '032-821-0975', '352000001020090002', '2009-05-08', NULL, 'https://naver.me/Gn0JYK9R', NULL, '영업시간: 월,화,수,목,금,토,일 10:00-20:30
매달 2,4번째 일요일 정기휴무
비고: https://blog.naver.com/wellnessclinic', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(77, 'a7ce721c-e907-5fb0-9194-f7a0ba2eeb0d', '인천', '인천광역시', NULL, '연수구', '프라자동물병원', '21994', '인천광역시 연수구 신송로 122, 송도프라자 117호 (송도동)', '인천광역시 연수구 송도동 2-6 송도프라자 117호', '032-851-5575', '352000001020090004', '2009-06-03', NULL, 'https://naver.me/GCvZIyIp', NULL, '영업시간: 월,화,수,목,금 09:30-19:30
토 09:30-16:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(78, '8ed233f2-6f52-5918-8222-e42bcbab87e8', '인천', '인천광역시', NULL, '연수구', '센트럴동물병원', '22003', '인천광역시 연수구 센트럴로 194, C동 128호 (송도동, 더샵센트럴파크2차상가)', '인천광역시 연수구 송도동 23-4 더샵센트럴파크2차상가 C동 128호', '032-815-7582', '352000001020130001', '2013-04-08', NULL, 'https://naver.me/xq3qzmf8', NULL, '영업시간: 월,화,수,목,금 10:00-20:00(접수마감 19:30)
토,일 10:00-17:00(접수마감 16:30)
휴게시간 12:00-13:00
비고: https://blog.naver.com/central7582', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(79, 'bfd17e86-4b29-51c0-9489-10300e0b0f61', '인천', '인천광역시', NULL, '연수구', '송도건국동물병원', '21986', '인천광역시 연수구 송도문화로28번길 28, 상가 203동 207호 (송도동, 송도글로벌캠퍼스푸르지오)', '인천광역시 연수구 송도동 190-2 송도글로벌캠퍼스푸르지오 상가 203동 207호', '0507-1330-2253', '352000001020150001', '2015-01-22', NULL, 'https://naver.me/GWelZpOD', NULL, '영업시간: 월,화,수,목,금 10:00-18:30
토 10:00-17:00
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://pf.kakao.com/_xlxlBdb
https://blog.naver.com/ugetsu
https://www.instagram.com/sdku_animalclinic', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(80, '70d1ec02-5bc6-5b31-9d02-1ab9629ddf34', '인천', '인천광역시', NULL, '연수구', '24시송도힐동물메디컬센터', '21994', '인천광역시 연수구 컨벤시아대로 55, 상가동 107호 (송도동, 이안아파트)', '인천광역시 연수구 송도동 2-3 이안아파트 상가동 107호', '032-834-7275', '352000001020150002', '2015-03-09', '768-08-00010', 'https://naver.me/xExY73EK', NULL, '영업시간: 월 10:00-24:00
화,수,목,금 00:00-24:00
토 00:00-22:00
일 10:00-22:00
비고: https://blog.naver.com/vet810
https://www.instagram.com/heal_a.m.c
https://youtube.com/@amcheal3000?si=B_N5M9jGGcQJXh26', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(81, '0d1f4255-0e2e-5835-9771-5b0728d3686d', '인천', '인천광역시', NULL, '연수구', '따뜻한동물병원', '21929', '인천광역시 연수구 용담로 145 (연수동)', '인천광역시 연수구 연수동 624-7', '032-811-7553', '352000001020160001', '2016-02-25', NULL, 'https://naver.me/GoDGXhAb', NULL, '영업시간: 월,수,목 10:00-19:00
화,금 10:30-19:00
토 10:00-18:00
휴게시간 12:00-13:00
매주 일요일 정기휴무
비고: https://blog.naver.com/warmamc
https://www.instagram.com/warmamc', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(82, '724d7b3e-7190-5655-b18f-19b60526f0c7', '인천', '인천광역시', NULL, '연수구', '웰동물병원', '21926', '인천광역시 연수구 먼우금로 189 (청학동, 소망글로벌)', '인천광역시 연수구 청학동 503-3 소망글로벌 109호', '032-819-2852', '352000001020160002', '2016-05-11', NULL, 'https://naver.me/xiqlmXQu', NULL, '영업시간: 월,화,수,목,금 10:00-19:00(접수마감 18:40)
토 10:00-17:00(접수마감 16:40)
휴게시간 12:00-13:00
매주 일요일 정기휴무
비고: https://blog.naver.com/8192852', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(83, 'fd001ae2-ee0d-5e08-8558-7b1b42070554', '인천', '인천광역시', NULL, '연수구', '미라클 동물병원', '22002', '인천광역시 연수구 컨벤시아대로 100, 602동 143, 144호 (송도동, 현대힐스테이트)', '인천광역시 연수구 송도동 21-65 현대힐스테이트 602동 143호', '0507-1408-1175', '352000001020160003', '2016-06-20', NULL, 'https://naver.me/G1w3wlv0', NULL, '영업시간: 월,화,수,목,금 10:00-20:00
휴게시간 12:00-13:00
토 10:00-18:00
매주 일요일 정기휴무
비고: https://blog.naver.com/miracleah
https://www.instagram.com/miracle_animal_hospital', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(84, '6db1f719-a32e-51db-ab85-c163b12fc1a4', '인천', '인천광역시', NULL, '연수구', '디오동물병원', '21982', '인천광역시 연수구 송도과학로27번길 55, 상가 A동 216호 (송도동, 롯데캐슬캠퍼스타운)', '인천광역시 연수구 송도동 149 롯데캐슬캠퍼스타운 상가 A동', '032-815-8275', '352000001020160004', '2016-06-23', NULL, 'https://naver.me/F1rPlwkW', NULL, '영업시간: 화,수,목,금 10:00-20:00
토 10:00-18:00
휴게시간 14:00-15:00
매주 월,일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(85, '5dd9dc2e-a94d-58b8-bbdf-26749a4682b3', '인천', '인천광역시', NULL, '연수구', '드림동물병원', '21972', '인천광역시 연수구 먼우금로 88, 105호 (동춘동, 상산빌딩)', '인천광역시 연수구 동춘동 937-11 상산빌딩 105호', '032-822-7588', '352000001020160005', '2016-09-27', NULL, 'https://naver.me/xExEwNuy', NULL, '영업시간: 월,화,수,목,금 10:00-19:00(접수마감 18:45)
휴게시간 13:00-14:00
토 10:00-15:00(접수마감 14:45)
매주 일요일 정기휴무
비고: https://blog.naver.com/dream_ac', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(86, '7f4bb612-cba5-51df-81de-a51eca3b5103', '인천', '인천광역시', NULL, '연수구', 'ACE동물병원', '22003', '인천광역시 연수구 센트럴로 160, C동 152, 153호 (송도동, 송도센트럴파크푸르지오)', '인천광역시 연수구 송도동 23-5 송도센트럴파크푸르지오', '0507-1438-7584', '352000001020160007', '2016-12-26', NULL, 'https://naver.me/xoHM3aGi', NULL, '영업시간: 월,화,수,목,금 09:40-19:30(접수마감 18:30)
토 09:40-17:00(접수마감 16:00)
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://blog.naver.com/aceamc', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(87, '0973c3ec-8cdf-508c-93c0-09c2839d2e43', '인천', '인천광역시', NULL, '연수구', '그루동물병원', '21925', '인천광역시 연수구 새말로96번길 30, 이강빌딩 101호 (연수동)', '인천광역시 연수구 연수동 569-9 이강빌딩 101호', '032-818-1020', '352000001020170001', '2017-08-10', NULL, 'https://naver.me/xUwsw5mG', NULL, '영업시간: 월,화,목,금 10:00-19:00(접수마감 18:30)
토 10:00-17:00(접수마감 16:30)
휴게시간 13:00-14:00
매주 수,일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(88, 'fb8587a6-61e3-54fa-a5f0-a0d84b67443d', '인천', '인천광역시', NULL, '연수구', '베리떼동물병원', '22002', '인천광역시 연수구 신송로 157-15, 207호 (송도동)', '인천광역시 연수구 송도동 21-41 207호', '0507-1425-4575', '352000001020170002', '2017-09-05', '852-16-00630', 'https://naver.me/xs3Kds15', NULL, '영업시간: 화,수,목 10:00-20:00(접수마감 19:15)
금,토 10:00-19:00(접수마감 18:15)
휴게시간 13:00-14:00
매주 월,일요일 정기휴무
비고: https://blog.naver.com/veriteamc
https://www.instagram.com/veriteamc', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(89, 'cf6e6153-8a89-57fa-9d44-73b76f990877', '인천', '인천광역시', NULL, '연수구', '닥터정동물병원', '22009', '인천광역시 연수구 컨벤시아대로230번길 42, 송도아라플라자 202호 (송도동)', '인천광역시 연수구 송도동 98-2 송도아라플라자', '032-721-7582', '352000001020180002', '2018-01-16', NULL, 'https://naver.me/Fk7w4JTD', NULL, '영업시간: 월,화,수,목,금 09:30-19:30(접수마감 18:30)
토 09:30-17:00(접수마감 16:00)
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://blog.naver.com/1004dolbom', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(90, '7c8f6255-f747-556a-8128-adcefbc2998d', '인천', '인천광역시', NULL, '연수구', '인천광역시 야생동물구조관리센터', '22014', '인천광역시 연수구 송도국제대로372번길 21, 자연학습관 (송도동)', '인천광역시 연수구 송도동 13-20 자연학습관', '032-858-9704', '352000001020180003', '2018-02-23', NULL, 'https://naver.me/FK5e9Z0D', NULL, '영업시간: 월,화,수,목,금 09:00-18:00
매주 토,일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(91, 'efbf2dda-675c-52c6-afe1-4fdfe25279be', '인천', '인천광역시', NULL, '연수구', '아름다운동물병원', '21995', '인천광역시 연수구 해돋이로 114, 서운프라자 2층 (송도동)', '인천광역시 연수구 송도동 3-29 서운프라자', '032-834-7583', '352000001020180004', '2018-06-27', NULL, 'https://naver.me/F2ZkPUWr', NULL, '영업시간: 화,수,목,금,토,일 10:00-20:00(접수마감 19:30)
휴게시간 13:00-14:00
매주 월요일 정기휴무
비고: https://beautifulanimalhospital.com/
https://blog.naver.com/ar7583
https://www.instagram.com/beautiful_animal_hospital/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(92, '42f23e10-80c7-5e93-84a3-fee1be4e58a4', '인천', '인천광역시', NULL, '연수구', '라파엘동물병원', '22002', '인천광역시 연수구 신송로 165-19, 2층 201,202호 (송도동)', '인천광역시 연수구 송도동 21-24', '0507-1318-0975', '352000001020190001', '2019-03-25', NULL, 'https://naver.me/F74P4LgY', NULL, '영업시간: 월,화,수,목,금 09:30-20:00
토 09:30-18:00
일 10:30-17:00
휴게시간 12:30-13:30
비고: http://raphaelah.com/
https://blog.naver.com/800adv
https://www.instagram.com/raphael_ah_/
https://youtube.com/@raphaelah?si=T3UHlZ6r3r1XwI6f', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(93, '3f2a3d2f-2ed8-5cee-b68c-11225a741c53', '인천', '인천광역시', NULL, '남동구', '만수무강동물의료센터', '21543', '인천광역시 남동구 백범로 187, 삼성디지털 2층 (만수동)', '인천광역시 남동구 만수동 875 삼성디지털', '0507-1490-8288', '353000001020260001', '2026-08-05', NULL, 'https://naver.me/Fns3CQQ6', NULL, '영업시간: 월,화,수,목,금,토,일 09:30-22:00(접수마감 21:20)
휴게시간 13:00-14:00
비고: https://blog.naver.com/msmgamc
https://www.instagram.com/msmgamc', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(94, 'a00dc6ec-8ff2-5b28-bfeb-f97d6c7c2a14', '인천', '인천광역시', NULL, '남동구', '이봄동물병원', '21561', '인천광역시 남동구 구월로 212, 힐캐슬프라자 203, 204호 (구월동)', '인천광역시 남동구 구월동 23 힐캐슬프라자', '032-710-6675', '353000001020260002', '2026-08-19', NULL, 'https://naver.me/5390WJJN', NULL, '영업시간: 월,화,수,목,금 10:00-19:00(접수마감 18:30)
토 09:00-17:00(접수마감 16:30)
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://pf.kakao.com/_slESX
https://blog.naver.com/ebomah
https://www.instagram.com/ebomah2026', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(95, '9e7b54f9-03f1-52d7-8749-c3cafb0a1126', '인천', '인천광역시', NULL, '남동구', '다래동물병원', '21548', '인천광역시 남동구 석산로 156, 107호 (간석동)', '인천광역시 남동구 간석동 939-1', '0507-1436-7542', '353000001020250001', '2025-02-11', NULL, 'https://naver.me/5bVqXftr', NULL, '영업시간: 월,화,수,금,토 10:00-20:00(접수마감 12:30, 19:30)
휴게시간 13:00-14:00
목 10:00-15:00(접수마감 14:30)
매주 일요일 정기휴무
비고: https://blog.naver.com/darae_amh
https://www.instagram.com/darae_amh/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(96, '3d3c8d1e-5147-5e77-a140-8b5f520cc2f7', '인천', '인천광역시', NULL, '남동구', '구월숲동물병원', '21581', '인천광역시 남동구 인하로 559, 2층 205호 (구월동)', '인천광역시 남동구 구월동 1499-1', '0507-1333-4360', '353000001020250003', '2025-07-17', NULL, 'https://naver.me/FW0XXBBy', NULL, '영업시간: 월,화,수,목,금 10:00-19:30(접수마감 19:00)
토 10:00-17:00(접수마감 16:30)
휴게시간 13:00-14:00
일 10:00-15:00(접수마감 14:30)
비고: https://pf.kakao.com/_rybrn
https://blog.naver.com/slothfulpig
https://www.instagram.com/guwolsoop_ah', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(97, 'a87812bf-e2cd-5b9a-b05f-3838ede06e05', '인천', '인천광역시', NULL, '남동구', '제이동물의료센터', '21571', '인천광역시 남동구 남동대로 745, 2층 (구월동)', '인천광역시 남동구 구월동 1149', '032-428-7588', '353000001020250004', '2025-09-24', NULL, 'https://naver.me/GkUyotAC', NULL, '영업시간: 월,화,수,목,금,토,일 10:00-20:00
휴게시간 13:00-14:00
비고: https://blog.naver.com/j-amc
https://www.instagram.com/j_amc7588', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(98, '09c0fed6-3200-5b80-ad0e-e0721be2964e', '인천', '인천광역시', NULL, '남동구', '젬마동물병원', '21539', '인천광역시 남동구 구월로 364 (만수동)', '인천광역시 남동구 만수동 948-4', '032-464-4488', '353000001019910001', '1991-07-13', NULL, 'https://naver.me/5fdbPEyM', NULL, '영업시간: 월,화,수,목,금 09:30-18:30
토 10:00-17:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(99, '8fbd1eec-9e9d-57f3-85f7-c5ff7c05f681', '인천', '인천광역시', NULL, '남동구', '세우리동물병원', '21518', '인천광역시 남동구 백범로 260 (간석동)', '인천광역시 남동구 간석동 921-15', '032-463-9066', '353000001019920002', '1992-10-21', NULL, 'https://naver.me/FRLvT5IU', NULL, NULL, NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(100, '61e25629-7bcb-5fdb-97a3-42ba49ca58bb', '인천', '인천광역시', NULL, '남동구', '만수동물병원', '21593', '인천광역시 남동구 담방로 52-1, 1층 (만수동)', '인천광역시 남동구 만수동 1025-11 1층', '032-467-8450', '353000001019980001', '1998-04-16', NULL, 'https://naver.me/5xgZrbU0', NULL, '영업시간: 월,화,수,목,금 10:00-18:00
휴게시간 13:00-14:00
토 10:00-14:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now);

INSERT INTO `_hospital_incheon_seed_1110` (`id`, `uuid`, `region`, `si`, `gun`, `gu`, `name`, `zip_code`, `road_address`, `lot_address`, `tel`, `mgmt_no`, `licensed_at`, `business_no`, `homepage_url`, `logo_url`, `remark`, `latitude`, `longitude`, `geohash`, `created_at`, `updated_at`) VALUES
(101, 'ff9f51a4-f1d1-5534-8c3e-90ff896778e1', '인천', '인천광역시', NULL, '남동구', '해맑은동물병원', '21594', '인천광역시 남동구 장승로 24 (만수동)', '인천광역시 남동구 만수동 1079-3', '032-469-8275', '353000001020020003', '2002-12-13', NULL, 'https://naver.me/GRoq1ToU', NULL, '영업시간: 월,화,수,목,금 10:00-20:00
휴게시간 12:30-13:30
토 10:00-18:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(102, '3784097e-013f-523a-b456-1def5d6eff23', '인천', '인천광역시', NULL, '남동구', '덕수동물병원', '21552', '인천광역시 남동구 구월로 65 (간석동, 현대홈타운 102동 상가104호)', '인천광역시 남동구 간석동 900-153', '0507-1361-8576', '353000001020030001', '2003-01-22', NULL, 'https://naver.me/5PVmdmO4', NULL, '영업시간: 월,화,수,목,금,토 10:00-19:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(103, '23a95b36-60dc-557c-97c6-e94c2a6b1e73', '인천', '인천광역시', NULL, '남동구', '하태흥 반려동물의료센터 만수본점', '21525', '인천광역시 남동구 만수로 10 (만수동)', '인천광역시 남동구 만수동 102-8', '032-466-8670', '353000001020030003', '2003-03-18', NULL, 'https://naver.me/502Xgq8l', NULL, '영업시간: 월,화,금,토,일 10:00-19:00
휴게시간 13:00-14:00
매주 수,목요일 정기휴무
비고: https://cafe.naver.com/hataeheungah', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(104, '2ab3efbe-54c5-55bc-a19f-537965e8bae1', '인천', '인천광역시', NULL, '남동구', '좋은친구들 동물병원', '21524', '인천광역시 남동구 만수로 25 (만수동)', '인천광역시 남동구 만수동 869-11', '032-469-7782', '353000001020050001', '2005-02-21', NULL, 'https://naver.me/5AgMhXB8', NULL, NULL, NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(105, 'dca750a4-47d5-52bd-9fd5-c2bf571c7965', '인천', '인천광역시', NULL, '남동구', '마이펫동물종합병원', '21508', '인천광역시 남동구 백범로 400 (간석동)', '인천광역시 남동구 간석동 216-4', '032-428-8275', '353000001020050004', '2005-04-04', NULL, 'https://naver.me/FXwC0kJu', NULL, '영업시간: 월,화,수,목,금 10:00-21:00
토,일 10:00-19:00
휴게시간 13:00-14:00', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(106, '2a7b2f1b-5e7f-59ef-9b6f-84f8267d8b37', '인천', '인천광역시', NULL, '남동구', '동암동물병원', '21503', '인천광역시 남동구 백범로 477, 3층 (간석동)', '인천광역시 남동구 간석동 570-6', '0507-1439-5535', '353000001020050010', '2005-08-25', NULL, 'https://naver.me/GeUXKiiw', NULL, '영업시간: 월,화,수,목,금 10:00-20:00
토 10:00-18:00
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://pf.kakao.com/_LilTT
https://blog.naver.com/wave2
https://blog.naver.com/activait77
https://www.instagram.com/dongamah', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(107, '182f7443-a63f-57da-aec9-d7486ee61047', '인천', '인천광역시', NULL, '남동구', '신세계동물병원', '21543', '인천광역시 남동구 백범로 203 (만수동)', '인천광역시 남동구 만수동 897-2', '032-468-7533', '353000001020050012', '2005-11-08', NULL, 'https://naver.me/IGJLuguG', NULL, NULL, NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(108, '85be9325-00c0-542f-aa9f-82255a824e70', '인천', '인천광역시', NULL, '남동구', '필종합동물병원', '21625', '인천광역시 남동구 남촌동로25번길 11 (남촌동,1층)', '인천광역시 남동구 남촌동 333-5 1층', '032-462-2550', '353000001020060002', '2006-08-11', NULL, 'https://naver.me/GQ1Z9hUG', NULL, NULL, NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(109, '52ff1cf1-cf40-5c78-bbeb-ad0bfd8dd585', '인천', '인천광역시', NULL, '남동구', '백슬동물병원', '21558', '인천광역시 남동구 예술로 198, CGV 홈플러스 1층 (구월동)', '인천광역시 남동구 구월동 1130 CGV 홈플러스', '0507-1432-7584', '353000001020070001', '2007-03-13', '526-46-00285', 'https://naver.me/FqW0agsg', NULL, '영업시간: 월,화,수,목,금,토 10:00-18:30
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://www.ssah.co.kr/
https://blog.naver.com/baekseul_blog
https://cafe.naver.com/ssah
https://youtube.com/channel/UCSvEgCE0m_DRftgJ_i_QVig?si=XB3j34Lr8flFKWvg', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(110, '9b676142-07ad-54db-8a96-a79925f95d09', '인천', '인천광역시', NULL, '남동구', '행복한동물병원', '21535', '인천광역시 남동구 구월로 314 (만수동)', '인천광역시 남동구 만수동 916-2', '032-469-7588', '353000001020070002', '2007-06-18', NULL, 'https://naver.me/IGJbPSLK', NULL, '영업시간: 월,화,수,금 09:30-19:00(접수마감 18:30)
토 09:30-16:00(접수마감 15:30)
휴게시간 13:00-14:00
목 09:30-13:00(접수마감 12:30)
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(111, '17c1e618-caa2-512c-8214-32857a9e7a9a', '인천', '인천광역시', NULL, '남동구', '소망동물병원', '21571', '인천광역시 남동구 남동대로 737 (구월동,1층)', '인천광역시 남동구 구월동 1149-5 1층', '032-434-6002', '353000001020080001', '2008-04-14', NULL, 'https://naver.me/GJ583bLr', NULL, '영업시간: 월,화,목 08:30-20:00(접수마감 19:30)
휴게시간 14:00-15:00
수,금,토 08:30-14:00(접수마감 13:30)
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(112, 'a8f910db-c786-5c5b-b00e-c4436f6bc81a', '인천', '인천광역시', NULL, '남동구', '인천24시유앤미동물의료센터', '21545', '인천광역시 남동구 남동대로 910, 동성빌딩 1층 (간석동)', '인천광역시 남동구 간석동 210-9 동성빌딩', '0507-1385-0755', '353000001020080003', '2008-05-01', '131-29-23647', 'https://naver.me/FDnCcciI', NULL, '영업시간: 월,화,수,목,금,토,일 00:00-24:00
휴게시간 07:30-10:00, 12:30-14:00, 19:30-21:00
비고: https://unmemedical.kr/
https://blog.naver.com/u_me0755
https://youtube.com/@younmeah?si=4ooYNr1pJQKTq4Xc', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(113, '79160714-92d6-5319-af58-a80d9001f76c', '인천', '인천광역시', NULL, '남동구', '논현동물병원', '21674', '인천광역시 남동구 소래역남로16번길 75, B103-2호 (논현동)', '인천광역시 남동구 논현동 751-1', '032-423-0975', '353000001020080004', '2008-06-12', NULL, 'https://naver.me/5fI83lEl', NULL, '영업시간: 월,화,수,목,금 10:00-19:30(접수마감 19:00)
토 10:00-18:00(접수마감 17:30)
휴게시간 12:30-13:30
매주 일요일 정기휴무
비고: https://www.instagram.com/the_nonhyun_ah
https://www.facebook.com/thenonhyunah', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(114, 'c2b5ba45-896c-5c67-a2b6-ea831f8d3eea', '인천', '인천광역시', NULL, '남동구', '강아지와고양이나라동물병원', '21659', '인천광역시 남동구 은봉로312번길 29-14, 101호 (논현동)', '인천광역시 남동구 논현동 605-11', '0507-1403-3578', '353000001020090001', '2009-02-27', NULL, 'https://naver.me/xk1PMzdD', NULL, '영업시간: 월,화,수,목,금 10:00-19:00
토 10:00-18:00
휴게시간 12:00-14:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(115, 'de2beeb6-e427-5a3f-8f31-fd1832de9710', '인천', '인천광역시', NULL, '부평구', '도그플러스동물병원', '21445', '인천광역시 부평구 열우물로 40-1 3층 (십정동)', '인천광역시 남동구 십정동 402-33', '0507-1381-0975', '353000001020090004', '2009-06-30', NULL, 'https://naver.me/5HkZ8b9e', NULL, '영업시간: 월,화,수,금 10:00-20:00(접수마감 19:30)
토 10:00-19:00(접수마감 18:30)
일 11:00-17:00(접수마감 16:30)
휴게시간 13:00-14:00
매주 목요일 정기휴무
비고: https://blog.naver.com/wdrop1103
https://www.instagram.com/dogplus.vet', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(116, 'b39abf69-a803-5663-bea6-bbfacbc9c503', '인천', '인천광역시', NULL, '남동구', '동물의왕국동물병원', '21568', '인천광역시 남동구 문화로 65 (구월동)', '인천광역시 남동구 구월동 1406-9', '032-439-0039', '353000001020090005', '2009-09-30', NULL, 'https://naver.me/FutmnBV6', NULL, '영업시간: 월,화,수,목,금 10:00-19:00
휴게시간 13:00-14:00
토 10:00-14:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(117, 'b4a3707e-80b3-5d39-8986-3e522f7aff00', '인천', '인천광역시', NULL, '남동구', '해피동물병원', '21653', '인천광역시 남동구 논현남로 19, 101,102호 (논현동)', '인천광역시 남동구 논현동 619-15', '032-439-8822', '353000001020090007', '2009-12-15', NULL, 'https://naver.me/GRoq1sBt', NULL, '영업시간: 월,화,수,목,금 10:00-19:30
토 10:00-18:00
휴게시간 13:00-14:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(118, '46cefe14-0f66-5711-b950-1c6819135dd8', '인천', '인천광역시', NULL, '남동구', '24시독스동물병원', '21545', '인천광역시 남동구 남동대로 912, 1층, 지하1층 (간석동)', '인천광역시 남동구 간석동 210-2 1층, 지하1층', '032-433-0075', '353000001020120002', '2012-12-21', NULL, 'https://naver.me/5vc5z8W8', NULL, '영업시간: 월,화,수,목,금,토,일 10:00-20:00
휴게시간 13:00-14:00
비고: https://dogsamc.com/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(119, '6bfe257a-300b-55a1-88f6-4d9e178ae2a7', '인천', '인천광역시', NULL, '남동구', '우리집동물병원', '21679', '인천광역시 남동구 논고개로 71 (논현동, 가산타워 104호)', '인천광역시 남동구 논현동 746-6 가산타워 104호', '032-437-8275', '353000001020130001', '2013-06-11', NULL, 'https://naver.me/Gq8hyiot', NULL, '영업시간: 월,화,수,목,금 10:00-19:00
토 10:00-18:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(120, 'd372ce6f-29aa-50f0-ab69-c786ee558b73', '인천', '인천광역시', NULL, '남동구', '파스텔LC동물병원', '21551', '인천광역시 남동구 구월로 159 (간석동)', '인천광역시 남동구 간석동 292-4', '032-431-7975', '353000001020140003', '2014-04-30', NULL, 'https://naver.me/FPn1m0wY', NULL, '영업시간: 월,화,수,목,금 10:00-20:30(접수마감 20:00)
토 10:00-20:00(접수마감 19:30)
휴게시간 12:30-13:30
일 14:00-18:00(접수마감 17:30)
매달 1,5번째 일요일 정기휴무
비고: https://blog.naver.com/zera11010', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(121, '9cdbb96f-60c5-5faa-80ad-66f5379a125d', '인천', '인천광역시', NULL, '남동구', '인천24시스카이동물메디컬센터', '21555', '인천광역시 남동구 남동대로799번길 8 구월지웰시티푸르지오 C동 3층 C307~315호 (구월동, 신영구월지웰시티푸르지오)', '인천광역시 남동구 구월동 1608 신영구월지웰시티푸르지오', '0507-1389-7959', '353000001020140004', '2014-05-09', NULL, 'https://naver.me/5bVsSX3u', NULL, '영업시간: 월,화,수,목,금,토,일 00:00-24:00
비고: https://ic.skyamg.com/
https://blog.naver.com/skyamg_ic
https://www.instagram.com/skyamg_ic
https://youtube.com/@skyamg?si=4ZOwiQqvd1ptmYGI', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(122, '71f46444-744b-5a36-858d-36d33113a481', '인천', '인천광역시', NULL, '남동구', '보람동물병원', '21567', '인천광역시 남동구 문화서로3번길 7 (구월동)', '인천광역시 남동구 구월동 1394-9', '032-429-1673', '353000001020140005', '2014-05-15', NULL, 'https://naver.me/5TQdznoy', NULL, NULL, NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(123, '97ac8e76-323e-59ac-8b84-3f82da0903b2', '인천', '인천광역시', NULL, '남동구', '소래동물병원 인천논현점', '21674', '인천광역시 남동구 소래역남로16번길 75 (논현동)', '인천광역시 남동구 논현동 751-1', '0507-1482-3227', '353000001020140006', '2014-10-23', '131-36-56035', 'https://naver.me/5tJd4wby', NULL, '영업시간: 월,화,수,목,금 10:00-20:00(접수마감 12:30, 19:30)
토 10:00-19:00(접수마감 12:30, 18:30)
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: http://soraeah.co.kr/
https://blog.naver.com/sorae-ah
https://www.instagram.com/sorae_ah/
https://youtube.com/channel/UCPB4_O6d24b-2G5Z7VAZ8_g?si=yoOgVfI0H7FK2S6B', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(124, '35a0033f-cd38-528d-8552-7df78bada238', '인천', '인천광역시', NULL, '남동구', '보듬동물병원', '21610', '인천광역시 남동구 서창남순환로 2, 2층 (서창동)', '인천광역시 남동구 서창동 663-1', '032-467-0275', '353000001020150001', '2015-02-05', NULL, 'https://naver.me/FaOhwPof', NULL, '영업시간: 월,화,수,목,금,토 09:30-19:00(접수마감 18:30)
휴게시간 13:00-14:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(125, 'a98e3217-49df-5028-812b-7df7bf356628', '인천', '인천광역시', NULL, '남동구', '정서동물병원', '21505', '인천광역시 남동구 주안로 234, 112,113-1호 (간석동)', '인천광역시 남동구 간석동 935', '032-422-5399', '353000001020150003', '2015-06-25', NULL, 'https://naver.me/5T4A58pH', NULL, '영업시간: 월,화,수,목,금 10:00-19:00(접수마감 18:00)
휴게시간 12:30-13:30
토 10:00--16:00(접수마감 12:00)
매주 일요일 정기휴무
비고: https://cafe.naver.com/petopian', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(126, 'a3c9c9b4-269a-5e62-8b78-c4646833b921', '인천', '인천광역시', NULL, '남동구', '애니힐동물병원', '21583', '인천광역시 남동구 인하로 608 (구월동)', '인천광역시 남동구 구월동 1526-1', '032-466-7975', '353000001020150004', '2015-07-07', NULL, 'https://naver.me/FuzIPrnA', NULL, '영업시간: 월,화,수,금 10:00-19:00(접수마감 18:30)
휴게시간 13:00-14:00
토 10:00-14:30(접수마감 14:00)
매주 목,일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(127, 'c9c60e69-80c2-50ac-9e00-c3b0817e9575', '인천', '인천광역시', NULL, '남동구', '메이 동물병원', '21524', '인천광역시 남동구 만수서로 60 (만수동)', '인천광역시 남동구 만수동 1118-1', '032-462-0070', '353000001020150005', '2015-10-06', NULL, 'https://naver.me/FUhI2I8B', NULL, '영업시간: 월,화,수,목,금 10:00-18:00(접수마감 17:30)
휴게시간 13:00-14:00
토 10:00-15:00(접수마감 14:30)
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(128, '5072b874-73a1-54ba-84e5-ac7e32ffc798', '인천', '인천광역시', NULL, '남동구', '물빛동물병원', '21614', '인천광역시 남동구 서창남로 71, 101,102호 (서창동)', '인천광역시 남동구 서창동 687-1', '032-468-7975', '353000001020170001', '2017-02-21', NULL, 'https://naver.me/54Lq1pD9', NULL, '영업시간: 월,화,수,목,금 10:00-19:00(접수마감 18:30)
토,일 10:00-18:00(접수마감 17:30)
휴게시간 12:00-13:00
비고: https://blog.naver.com/dvmhmk', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(129, '29d8c987-40da-5286-b355-c44debf67d02', '인천', '인천광역시', NULL, '남동구', '찬샘동물병원', '21558', '인천광역시 남동구 인주대로591번길 64, 타원벨라움 205호 (구월동)', '인천광역시 남동구 구월동 1132 타원벨라움', '032-251-7575', '353000001020180001', '2018-02-08', NULL, 'https://naver.me/GctSMpaB', NULL, '영업시간: 월,화,수,목,금 10:00-19:00
토 10:00-18:00
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://pf.kakao.com/_Zxdgdn
https://blog.naver.com/vetcs', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(130, '54e9a187-66ca-5179-aaff-f165ed09aa41', '인천', '인천광역시', NULL, '남동구', '웰동물메디컬센터', '21556', '인천광역시 남동구 남동대로 757, 2층 (구월동)', '인천광역시 남동구 구월동 1145-6', '0507-1339-7594', '353000001020180002', '2018-03-26', NULL, 'https://naver.me/xzxQIMTC', NULL, '영업시간: 화,수,목,금,토 09:00-20:00(접수마감 19:30)
일 09:00-19:00(접수마감 18:30)
휴게시간 13:00-14:00
매주 월요일 정기휴무
비고: https://www.instagram.com/24wellmedi_amc', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(131, '932eae4a-ba40-5c05-af80-fa1f70b2f035', '인천', '인천광역시', NULL, '남동구', '루이스 24시 동물병원', '21519', '인천광역시 남동구 백범로 232, 1,2층 (만수동)', '인천광역시 남동구 만수동 850-5', '0507-1321-1237', '353000001020180003', '2018-03-28', NULL, 'https://naver.me/F2ZuPJs3', NULL, '영업시간: 월,화,수,목,금,토,일 10:00-20:00(접수마감 19:00)', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(132, 'ebacd572-de88-52e1-8bb5-6ee5228128b5', '인천', '인천광역시', NULL, '남동구', '길동물병원', '21543', '인천광역시 남동구 구월로 317 (만수동)', '인천광역시 남동구 만수동 889-15', '032-467-1275', '353000001020180004', '2018-06-27', NULL, 'https://naver.me/x8k7VnK0', NULL, '비고: https://cafe.naver.com/chunbobo', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(133, 'b4df1823-8cda-5cf5-aa85-8f39ef5ec51e', '인천', '인천광역시', NULL, '남동구', '해와달동물병원', '21667', '인천광역시 남동구 논고개로 80, 202호 (논현동)', '인천광역시 남동구 논현동 733-5', '0507-1324-7580', '353000001020190001', '2019-03-25', NULL, 'https://naver.me/G1wTalQk', NULL, '영업시간: 월,화,수,목,금,토 10:00-20:00(접수마감 19:00)
일 10:00-19:00(접수마감 18:00)
휴게시간 12:30-13:30
비고: https://blog.naver.com/snmah', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(134, '8ebedc31-7a7f-5c93-9c2b-fa549851071b', '인천', '인천광역시', NULL, '남동구', '멍멍냐옹동물병원', '21558', '인천광역시 남동구 구월남로 130, 1층 (구월동)', '인천광역시 남동구 구월동 1132-15', '010-9145-7582', '353000001020190002', '2019-06-25', '742-01-00417', 'https://naver.me/F0zvPFLm', NULL, '영업시간: 월,화,수,목,금 10:00-19:00
휴게시간 13:00-14:00
토 10:00-16:00
매주 일요일 정기휴무
비고: https://blog.naver.com/vetchin', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(135, '28e70c7e-8ca1-5ad3-b177-c3d9450107fe', '인천', '인천광역시', NULL, '남동구', '조은동물병원', '21636', '인천광역시 남동구 남동대로370번길 113, 101호 (논현동)', '인천광역시 남동구 논현동 561-3', '032-428-0275', '353000001020190003', '2019-07-04', NULL, 'https://naver.me/x8tPOG0r', NULL, NULL, NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(136, '6df12c78-44f3-502a-a87a-015672aadec8', '인천', '인천광역시', NULL, '남동구', '바나나동물병원', '21534', '인천광역시 남동구 호구포로 818, 1층 (구월동)', '인천광역시 남동구 구월동 1264', '0507-1392-0136', '353000001020200001', '2020-04-08', '571-35-00843', 'https://naver.me/FBeLpyGv', NULL, '영업시간: 월,화,수,목,금,토,일 10:00-20:00
비고: https://blog.naver.com/bananaamg', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(137, '7a40134c-a27f-562b-8c55-5df34a14da94', '인천', '인천광역시', NULL, '남동구', '24시 루센트동물의료센터', '21674', '인천광역시 남동구 소래역남로 20, 의성빌딩(논현) 2층, 3층 (논현동)', '인천광역시 남동구 논현동 752-3 의성빌딩(논현)', '0507-1493-7588', '353000001020200002', '2020-09-02', '611-12-04681', 'https://naver.me/5chu0jHJ', NULL, '영업시간: 월,화,수,목,금,토,일 00:00-24:00
비고: https://lucentamc.co.kr/
https://blog.naver.com/cozyamc
https://www.instagram.com/lucentamc', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(138, 'f8575e6e-be3b-5dac-8cdf-f6678c7e856a', '인천', '인천광역시', NULL, '남동구', '치료해주오 동물병원 인천논현점', '21655', '인천광역시 남동구 논현로46번길 22, 코아루파크 B동 103,104,105호 (논현동)', '인천광역시 남동구 논현동 637-2 코아루파크', '0507-1372-1432', '353000001020220001', '2022-02-28', '06-82-17256', 'https://naver.me/xq3KcEce', NULL, '영업시간: 월,화,목,금,토 10:00-19:00(접수마감 12:00, 18:00)
일 10:00-18:00(접수마감 12:00, 17:00)
휴게시간 13:00-14:00
매주 수요일 정기휴무
비고: https://juoamc.com/incheon', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(139, 'fc899170-1d57-5af3-8393-ed435104ac37', '인천', '인천광역시', NULL, '남동구', '9월의소원동물병원', '21565', '인천광역시 남동구 구월남로 174, 그랜드프라자 2층 204,205호 (구월동)', '인천광역시 남동구 구월동 1199-1 그랜드프라자 204,205호', '0507-1419-5956', '353000001020230001', '2023-03-02', NULL, 'https://naver.me/GL8JboxU', NULL, '영업시간: 월,화,수,금 10:00-20:00(접수마감 12:30, 19:30)
목,토 10:00-18:00(접수마감 12:30, 17:30)
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://blog.naver.com/sepwish_ah
https://www.instagram.com/springday_animaldoctor', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(140, '37567277-1663-515e-b207-4ef5427fd1b8', '인천', '인천광역시', NULL, '부평구', '보비동물병원', '21363', '인천광역시 부평구 원적로 407 (산곡동)', '인천광역시 부평구 산곡동 411-5', '032-524-6959', '354000001019900001', '1990-11-01', NULL, 'https://naver.me/xjgn6bfQ', NULL, '영업시간: 월,화,수,목,금 09:30-20:00(접수마감 19:30)
토 09:30-19:00(접수마감 18:30)
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(141, 'f459a134-1b49-56db-8df5-dfc7e3b04b4d', '인천', '인천광역시', NULL, '부평구', '리치동물병원', '21319', '인천광역시 부평구 부평북로 446, 101호 (삼산동, 우리빌딩)', '인천광역시 부평구 삼산동 389-1', '032-507-1110', '354000001020090002', '2009-06-17', NULL, 'https://naver.me/FEgmJHh6', NULL, '영업시간: 월,화,수,목,금 10:00-20:00(접수마감 18:30)
토 10:00-18:00(접수마감 16:30)
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://blog.naver.com/richah', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(142, '9f31e100-6a24-5312-a277-6ae44bd2021a', '인천', '인천광역시', NULL, '부평구', '펫사랑동물병원부평점', '21376', '인천광역시 부평구 마장로 256, 102호 (산곡동)', '인천광역시 부평구 산곡동 194-6', '032-521-0003', '354000001020100001', '2010-03-03', NULL, 'https://naver.me/F9NFpx69', NULL, '영업시간: 월,화,수,목,금,토,일 10:00-19:00', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(143, 'f5512708-db9e-5acd-abc3-d49e49c14119', '인천', '인천광역시', NULL, '부평구', '부평프라임동물병원', '21404', '인천광역시 부평구 경원대로 1442, 호진빌딩 1, 2층 (부평동)', '인천광역시 부평구 부평동 179-16 호진빌딩', '032-715-7587', '354000001020160001', '2016-05-04', NULL, 'https://naver.me/xa5HuiPj', NULL, '영업시간: 월,화,수,목,금,토 09:30-21:00(접수마감 20:00)
일 10:00-21:00(접수마감 20:00)
휴게시간 13:00-14:00
비고: https://blog.naver.com/bpprime', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(144, '885db08e-2145-5ef7-a015-7b68b9d3be47', '인천', '인천광역시', NULL, '부평구', '반디동물병원', '21344', '인천광역시 부평구 길주로647번길 4, 102~104호 (삼산동, 프리엘림)', '인천광역시 부평구 삼산동 461-1', '0507-1422-8575', '354000001020160002', '2016-06-27', NULL, 'https://naver.me/F42bv7mH', NULL, '영업시간: 월,화,수,목,금 09:30-21:00(접수마감 20:00)
토 09:30-18:00(접수마감 17:00)
휴게시간 12:00-13:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(145, '2d96d068-fb33-5f2f-a9fd-27808e54656f', '인천', '인천광역시', NULL, '부평구', '현대동물병원', '21405', '인천광역시 부평구 경원대로 1286, 101,201호 (부평동, 부평메디아나센터)', '인천광역시 부평구 부평동 274-21', '032-521-6578', '354000001020170001', '2017-02-02', NULL, 'https://naver.me/xt4w5qGp', NULL, NULL, NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(146, 'a873eb4c-1f01-57ff-addf-71c4f4b3bc6b', '인천', '인천광역시', NULL, '부평구', '주주종합동물병원', '21415', '인천광역시 부평구 경인로 1069, 1층 (부개동)', '인천광역시 부평구 부개동 301-38', '032-505-7262', '354000001020170002', '2017-04-05', NULL, 'https://naver.me/58NJ5Ldr', NULL, '영업시간: 월,화,수,목,금 10:00-18:30(접수마감 18:00)
토 11:00-16:00(접수마감 15:30)
휴게시간 12:00-13:00
매주 일요일 정기휴무
비고: https://www.instagram.com/groomer_dong2', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(147, '73976b9b-9750-52fe-9e57-ed39d3b33d98', '인천', '인천광역시', NULL, '부평구', '애나동물병원', '21309', '인천광역시 부평구 마장로 383 (산곡동)', '인천광역시 부평구 산곡동 2-10 정진빌딩', '0507-1404-9633', '354000001019950002', '1995-08-12', NULL, 'https://naver.me/5A3HWgiP', NULL, '영업시간: 월,화,수,목,금 09:00-19:00
토 09:00-15:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(148, 'd56bdd4a-c499-5aa9-8039-dbf97974cc7d', '인천', '인천광역시', NULL, '부평구', '백마동물병원', '21358', '인천광역시 부평구 부평대로 132, 1층 102호 (부평동, 헤리움노블레스)', '인천광역시 부평구 부평동 431-15 102호', '032-528-1359', '354000001019980001', '1998-06-27', NULL, 'https://naver.me/I55GtEsp', NULL, '영업시간: 월,화,목,금 10:30-18:00
휴게시간 13:00-14:00
수,토 10:30-13:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(149, '51b92d4a-e103-5fb2-8577-2a242ebb9b51', '인천', '인천광역시', NULL, '부평구', '동수동물병원', '21404', '인천광역시 부평구 경원대로 1422 (부평동)', '인천광역시 부평구 부평동 182-10', '032-511-5338', '354000001019990002', '1999-04-14', NULL, 'https://naver.me/FTXZIlfP', NULL, '영업시간: 월,화,수,목,금 09:30-19:30(접수마감 19:00)
토 09:30-17:30(접수마감 17:00)
휴게시간 13:00-14:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(150, '98bd696c-2412-5a97-8632-34446c549501', '인천', '인천광역시', NULL, '부평구', '아프리카 동물의료센터', '21323', '인천광역시 부평구 장제로340번길 5, 덕성빌딩 3층 (삼산동)', '인천광역시 부평구 삼산동 427-5 덕성빌딩 3층', '0507-1327-7583', '354000001020020001', '2002-04-11', '122-29-11813', 'https://naver.me/5T46sCmz', NULL, '영업시간: 월,화,수,목,금 09:30-21:00(접수마감 20:00)
토,일 09:30-20:00(접수마감 19:00)
휴게시간 13:00-14:00
비고: https://africaamc.com/
https://blog.naver.com/eonecd5806', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(151, '9c8da962-2b67-58ed-8ef2-88924cb75599', '인천', '인천광역시', NULL, '부평구', '청천종합동물병원', '21312', '인천광역시 부평구 마장로432번길 3 (청천동)', '인천광역시 부평구 청천동 174-7', '032-508-0075', '354000001020040003', '2004-02-14', NULL, 'https://naver.me/F8llmgwR', NULL, NULL, NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(152, '524c1fe8-07cc-57d8-9c81-c77f87b847fc', '인천', '인천광역시', NULL, '부평구', '삼산종합동물병원', '21344', '인천광역시 부평구 체육관로 40 (삼산동)', '인천광역시 부평구 삼산동 459-5', '032-330-0075', '354000001020050001', '2005-03-21', NULL, 'https://naver.me/GtJ9FWDJ', NULL, '영업시간: 월,화,수,목,금 09:30-19:30
토 09:30-18:30
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(153, 'a71eb5a6-f5a0-511f-8503-6a24e08a5927', '인천', '인천광역시', NULL, '부평구', '사랑동물병원', '21398', '인천광역시 부평구 동수천로 124, 103~104호 (부개동)', '인천광역시 부평구 부개동 86-1', '032-505-8983', '354000001020050002', '2005-08-12', NULL, 'https://naver.me/FLyF1Rii', NULL, '영업시간: 월,화,수,목,금 11:00-20:00(접수마감 19:30)
토 11:00-18:00(접수마감 17:30)
휴게시간 13:00-14:30
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(154, 'c132f6a7-1483-500b-aa0e-83d3a8b23361', '인천', '인천광역시', NULL, '부평구', '조재진동물병원', '21363', '인천광역시 부평구 원적로 419(산곡동)', '인천광역시 부평구 산곡동 411-23', '032-518-3800', '354000001020060003', '2006-10-16', NULL, 'https://naver.me/5r9x8WAd', NULL, '영업시간: 월,화,수,목,금 09:00-19:00(접수마감 18:30)
토 09:00-17:00(접수마감 16:30)
휴게시간 13:00-14:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(155, '9c2d754e-cb6b-5ef0-a668-fe078c96da54', '인천', '인천광역시', NULL, '부평구', '짱구네동물병원', '21330', '인천광역시 부평구 평천로 356 (갈산동, 민상빌딩)', '인천광역시 부평구 갈산동 59-5', NULL, '354000001020060005', '2006-12-11', NULL, 'https://naver.me/xafGRE1G', NULL, '영업시간: 화,수,목,금,토 10:30-18:00
매주 월,일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(156, 'b23f9e1f-da39-5050-9e69-15c6bab894c4', '인천', '인천광역시', NULL, '부평구', '도그앤캣동물병원', '21389', '인천광역시 부평구 경원대로 1355 (부평동)', '인천광역시 부평구 부평동 341-160', '0507-1440-0075', '354000001020070001', '2007-02-22', NULL, 'https://naver.me/x3j4VF2N', NULL, '영업시간: 월,화,수,목,금 10:00-19:30(접수마감 19:10)
토 10:00-16:00(접수마감 15:40)
휴게시간 12:00-13:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(157, '0973324a-6f24-5652-b284-3fb5ebc58748', '인천', '인천광역시', NULL, '부평구', '서울종합동물병원', '21335', '인천광역시 부평구 굴포로 42 (갈산동)', '인천광역시 부평구 갈산동 364', '032-508-7571', '354000001020070003', '2007-04-16', NULL, 'https://naver.me/xiql2Mrr', NULL, '영업시간: 월,화,수,금 10:00-19:00
목,토 10:00-14:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(158, '35191983-8ba6-5f89-984d-707d3fb3c6d4', '인천', '인천광역시', NULL, '부평구', '튼튼동물병원', '21302', '인천광역시 부평구 마장로 489, 2층 2113~2114호 (청천동, 아이즈빌아울렛)', '인천광역시 부평구 청천동 386', '032-517-7517', '354000001020070005', '2007-11-12', NULL, 'https://naver.me/FBeTzWDL', NULL, '영업시간: 월,화,금 10:30-18:30(접수마감 18:00)
토 10:30-18:00(접수마감 17:30)
일 11:00-17:30(접수마감 17:00)
휴게시간 13:00-14:00
매주 수,목요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(159, '3e3e7685-ddec-53e6-94c3-2741cd3f892c', '인천', '인천광역시', NULL, '부평구', '동수사랑동물병원', '21408', '인천광역시 부평구 경인로 887, 203호 (부평동, 롯데아이원)', '인천광역시 부평구 부평동 754-92 롯데아이원 203호', '032-344-5554', '354000001020080004', '2008-07-29', NULL, 'https://naver.me/FhUVm3U2', NULL, '영업시간: 월,화,수,목,금 09:30-19:00
토 09:30-18:00
휴게시간 13:00-14:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(160, '1e8edda9-4d14-5e4c-9bf8-60cedc5fd432', '인천', '인천광역시', NULL, '부평구', '쥬라기 동물종합병원', '21353', '인천광역시 부평구 부흥로 367 (부평동)', '인천광역시 부평구 부평동 115-18', '032-504-7582', '354000001020080005', '2008-09-02', NULL, 'https://naver.me/xZVit0g2', NULL, '영업시간: 월,화,수,목,금,토 10:00-20:00(접수마감 19:00)
휴게시간 13:00-14:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(161, '47e17caf-9fd6-5ffa-8d59-54007c879e78', '인천', '인천광역시', NULL, '부평구', '늘푸른동물병원', '21318', '인천광역시 부평구 후정동로 60, 107호 (삼산동)', '인천광역시 부평구 삼산동 54-2', '032-507-0075', '354000001020090001', '2009-05-14', NULL, 'https://naver.me/xf52PRsi', NULL, NULL, NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(162, '466bf427-9d23-591c-ba13-c4b4d5187ab8', '인천', '인천광역시', NULL, '부평구', '24시부평종합동물의료센터', '21358', '인천광역시 부평구 부평대로 138, 204-2, 205-2, 206-210호 (부평동)', '인천광역시 부평구 부평동 431-12 204-2, 205-2, 206-210호', '032-511-6836', '354000001020170004', '2017-05-02', '778-15-00484', 'https://naver.me/GOPeRUax', NULL, '영업시간: 월,화,수,목,금,토,일 00:00-24:00
휴게시간 12:30-14:00
비고: https://bpanimal.com/
https://blog.naver.com/bpanimal
https://www.instagram.com/bpamc/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(163, '741e91dc-0a86-57fa-b229-58399650a76a', '인천', '인천광역시', NULL, '부평구', '부평24시SKY동물의료센터', '21353', '인천광역시 부평구 부흥로 351, 3층 (부평동)', '인천광역시 부평구 부평동 126-8', '0507-1302-7533', '354000001020170006', '2017-11-30', '136-12-10004', 'https://naver.me/xWTnsUb7', NULL, '영업시간: 월,화,수,목,금,토,일 00:00-24:00
비고: https://bp.skyamg.com/
https://blog.naver.com/skyamg_bp
https://www.instagram.com/skyamg_bp', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(164, 'c292a1fc-1adf-5dc9-9507-e10c748aeb85', '인천', '인천광역시', NULL, '부평구', '예동물병원', '21337', '인천광역시 부평구 갈월동로 13, 1층 (갈산동)', '인천광역시 부평구 갈산동 385-10', '032-362-8111', '354000001020190001', '2019-08-29', NULL, 'https://naver.me/513iElFk', NULL, '영업시간: 월,화,수,목,금 10:00-19:00(접수마감 18:30)
토 11:00-16:00(접수마감 15:30)
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(165, 'b099b360-842a-5fdc-b65a-c6868bd3b704', '인천', '인천광역시', NULL, '부평구', '모모동물의료센터', '21405', '인천광역시 부평구 경원대로 1254-2, 지하1층, 2~4층 (산곡동)', '인천광역시 부평구 산곡동 307-12 지하1층, 2~4층', '0507-1439-5565', '354000001020200003', '2020-07-24', '830-11-01667', 'https://naver.me/xKEqajwB', NULL, '영업시간: 월,화,수,목,금,토,일 10:00-22:00(접수마감 21:30)
휴게시간 13:00-13:30
비고: https://www.momoamc.com/
https://blog.naver.com/redofmine
https://www.instagram.com/momo_animal_official/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(166, 'd72c56fd-171d-5c32-a28a-f7842f908ab2', '인천', '인천광역시', NULL, '부평구', '삼산 평생동물병원', '21344', '인천광역시 부평구 체육관로 20, 유림프라자 201호 (삼산동)', '인천광역시 부평구 삼산동 462-4 유림프라자 201호', '032-515-3375', '354000001020210001', '2021-10-22', NULL, 'https://naver.me/x2jS1So0', NULL, '영업시간: 월,화,수,금 10:00-19:00(접수마감 18:30)
토 10:00-17:00(접수마감 16:30)
휴게시간 13:00-14:00
일 10:00-13:00(접수마감 12:30)
매주 목요일 정기휴무
비고: https://blog.naver.com/psah3375
https://www.instagram.com/life_animal3375/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(167, 'fbdccde9-8c1d-540a-9da2-482e709b27a4', '인천', '인천광역시', NULL, '부평구', '온리동물병원', '21443', '인천광역시 부평구 열우물로 90, F동 105호 (십정동, 더샵부평센트럴시티)', '인천광역시 부평구 십정동 630 더샵부평센트럴시티 상가동 F동 105호', '032-719-4812', '354000001020220001', '2022-07-27', NULL, 'https://naver.me/FzSAqYxv', NULL, '영업시간: 월,화,목,금,토 10:00-20:00(접수마감 19:30)
휴게시간 13:00-14:00
수 10:00-15:00(접수마감 14:30)
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(168, '94e71e69-a6df-5de6-a86e-55f8ac3d4a16', '인천', '인천광역시', NULL, '부평구', '해원 동물병원', '21307', '인천광역시 부평구 세월천로 77, 1층 104호~105호 (산곡동)', '인천광역시 부평구 산곡동 51-3 1층 104호~105호', '0507-1364-7976', '354000001020220002', '2022-08-05', NULL, 'https://naver.me/F9Nrmf7I', NULL, '영업시간: 월,화,목,금,토 10:00-20:00(접수마감 19:30)
휴게시간 13:00-14:00
일 10:00-17:00(접수마감 16:30)
매주 수요일 정기휴무
비고: https://blog.naver.com/hwamc21', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(169, 'b2646708-6325-541f-bc06-7e61c6de0ce4', '인천', '인천광역시', NULL, '부평구', '시민동물병원', '21410', '인천광역시 부평구 경인로 855, DS 까사 101호 (부평동)', '인천광역시 부평구 부평동 756-151 DS 까사 101호', '032-426-4545', '354000001020220003', '2022-08-29', '121-09-99410', 'https://naver.me/FgHN3Qvb', NULL, '영업시간: 월,화,수,목,금 10:00-19:00
토 10:00-14:00
매주 일요일 정기휴무
비고: https://blog.naver.com/kjyg22', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(170, 'cb8c3769-a09b-508f-9cb8-a05671675626', '인천', '인천광역시', NULL, '부평구', '동물병원 왓슨', '21401', '인천광역시 부평구 동수천로 76-1, 1층 (부개동)', '인천광역시 부평구 부개동 128-4 1층', '0507-1310-7124', '354000001020230001', '2023-11-02', NULL, 'https://naver.me/GYC6Z6pW', NULL, '영업시간: 월,수,금,토 10:00-21:00(접수마감 20:30)
화,목 10:00-20:00(접수마감 19:30)
매주 일요일 정기휴무
비고: https://blog.naver.com/ahwatson
https://www.instagram.com/watson_ah', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(171, '38a7b5f1-cae4-551e-aa4f-fddb77c0d003', '인천', '인천광역시', NULL, '부평구', '에이스동물병원', '21369', '인천광역시 부평구 길주로364번길 9, 2층 210호 (산곡동, 부평 IPARK)', '인천광역시 부평구 산곡동 91-2 부평 IPARK 2층 210호', '0507-1488-7525', '354000001020250001', '2025-07-28', '423-61-00878', 'https://naver.me/5CFZU7lp', NULL, '영업시간: 월,화,수,목,금 10:00-19:00(접수마감 12:30, 18:30)
토 10:00-18:00(접수마감 12:30, 17:30)
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://blog.naver.com/plus10815
https://www.instagram.com/ace.animal.hospital', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(172, '2ab29c33-18c7-507a-b117-f802f0ec39d1', '인천', '인천광역시', NULL, '부평구', '24시산곡나무동물의료센터', '21367', '인천광역시 부평구 원적로 295, 203~204호 (산곡동)', '인천광역시 부평구 산곡동 525 203~204호', '0507-1313-6716', '354000001020250002', '2025-12-08', NULL, 'https://naver.me/G9p6vo4f', NULL, '영업시간: 월,화,수,목,금,토,일 00:00-24:00
비고: http://www.24treeah.com/
https://blog.naver.com/24treeamc
https://www.instagram.com/24tree_ah', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(173, '0cc932cd-881a-518e-befc-42941aabc020', '인천', '인천광역시', NULL, '부평구', '세림동물병원', '21377', '인천광역시 부평구 원적로 392 (산곡동)', '인천광역시 부평구 산곡동 143-2', '032-503-0075', '354000001019900002', '1990-11-30', NULL, 'https://naver.me/FJbdmYFu', NULL, '영업시간: 월,화,수,목,금 09:30-19:00
토,일 10:00-18:00', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(174, '354ab644-8f72-5532-a65c-7fefcf268470', '인천', '인천광역시', NULL, '계양구', '계산동물병원', '21088', '인천광역시 계양구 계양대로 134, 2층 (작전동)', '인천광역시 계양구 작전동 855-14 2층', '032-549-2626', '355000001019930001', '2011-12-23', NULL, 'https://naver.me/F1rP2YSY', NULL, '영업시간: 월,화,수,목,금 10:00-18:00
토 10:00-15:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(175, 'ea1caccd-f7e6-5a3a-bba1-6d782b5d2cff', '인천', '인천광역시', NULL, '계양구', '도두리동물병원', '21071', '인천광역시 계양구 용종로 2, 계산프라자 1층 116,117호 (계산동)', '인천광역시 계양구 계산동 1086-2 계산프라자 16,17호', '032-545-7582', '355000001020260001', '2026-05-06', '409-26-52253', 'https://naver.me/5nhPYsQU', NULL, '영업시간: 월,화,수,금,토 10:00-19:00(접수마감 18:30)
휴게시간 13:00-14:00
매주 목,일요일 정기휴무
비고: https://www.doduri-ah.co.kr/
https://pf.kakao.com/_lwlTX
https://blog.naver.com/doduri_ah
https://www.instagram.com/doduri_ah', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(176, 'eb7270b2-ced0-554d-b414-1b5d870530bb', '인천', '인천광역시', NULL, '계양구', '신영재동물병원', '21027', '인천광역시 계양구 장제로 923 (병방동)', '인천광역시 계양구 병방동 426', '032-552-0075', '355000001019960001', '1996-06-05', NULL, 'https://naver.me/xhPq6tAd', NULL, NULL, NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(177, '70965955-e65d-5e6e-ae19-0575a878cfb5', '인천', '인천광역시', NULL, '계양구', '하나동물병원', '21111', '인천광역시 계양구 아나지로247번길 22, 2층 205호 (작전동, 작전역 서해그랑블)', '인천광역시 계양구 작전동 949 작전역 서해그랑블 205호', '032-553-6678', '355000001019980002', '1998-04-30', NULL, 'https://naver.me/FHlkyaKz', NULL, NULL, NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(178, '10d626c1-05f4-577d-9e07-d3663eb2a0aa', '인천', '인천광역시', NULL, '계양구', '쿨펫 동물병원', '21080', '인천광역시 계양구 봉오대로 785 (작전동, 이마트)', '인천광역시 계양구 작전동 911-1 이마트', '032-555-7582', '355000001020040004', '2004-04-07', NULL, 'https://naver.me/x4lcJuqh', NULL, '영업시간: 월,화,수,목,금,토,일 10:00-20:00
매달 2,4번째 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(179, 'da770150-9686-5242-9245-150421c54bd0', '인천', '인천광역시', NULL, '계양구', '다오동물병원', '21060', '인천광역시 계양구 계산새로 71, D동 123,124호 (계산동, 하이베라스)', '인천광역시 계양구 계산동 1062 하이베라스 123,124호 D동', '032-548-0275', '355000001020050004', '2005-12-12', NULL, 'https://naver.me/xRhFdzAW', NULL, '영업시간: 월,화,수,목,금 10:00-19:30
토 09:00-17:30
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(180, 'cbe485e6-96e4-5da2-b6b5-687c7e378799', '인천', '인천광역시', NULL, '계양구', '해림동물병원', '21047', '인천광역시 계양구 계양대로 81 (작전동)', '인천광역시 계양구 작전동 864-39', '032-546-0079', '355000001020080001', '2008-06-26', NULL, 'https://naver.me/xnhwyIUb', NULL, '영업시간: 월,화,목 10:00-20:00
수,금 10:00-19:00
토 10:00-18:00
휴게시간 13:30-14:30
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(181, '71e4ef8b-6a93-535e-93ff-4e6211000018', '인천', '인천광역시', NULL, '계양구', '자연동물병원', '21120', '인천광역시 계양구 계양대로34번길 6, 101호 (작전동)', '인천광역시 계양구 작전동 428-6 101호', '032-551-0975', '355000001020100001', '2010-08-30', NULL, 'https://naver.me/54KlnpiY', NULL, '영업시간: 월,화,수,목,금 10:00-19:20(접수마감 19:00)
토 10:00-17:50(접수마감 17:30)
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(182, '472de9d1-03ac-5571-8bf6-f0db245362e7', '인천', '인천광역시', NULL, '계양구', '재영동물병원', '21079', '인천광역시 계양구 장제로 708, 한샘프라자 108호 (작전동)', '인천광역시 계양구 작전동 901-4 한샘프라자', '032-542-4647', '355000001020110002', '2011-11-22', NULL, 'https://naver.me/FMcMmPgB', NULL, '영업시간: 월,화,수,목,금 10:00-18:50
토 10:00-16:50
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://blog.naver.com/reyfeline', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(183, 'e97e5d13-6983-55d3-8098-ac05fe378a8e', '인천', '인천광역시', NULL, '계양구', '숲피부종양한방동물병원', '21124', '인천광역시 계양구 장제로694번길 3 (작전동)', '인천광역시 계양구 작전동 925-1', '032-544-0075', '355000001020130001', '2013-01-03', NULL, 'https://naver.me/x67uomOa', NULL, '영업시간: 월,화,목,금 09:30-18:00(접수마감 17:00)
토 09:30-16:00(접수마감 15:00)
휴게시간 12:00-13:00
매주 수,일요일 정기휴무
비고: https://blog.naver.com/jade0075', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(184, '46d046db-9e70-5241-a14e-41485f2d4dd2', '인천', '인천광역시', NULL, '계양구', '계양동물메디컬센터', '21048', '인천광역시 계양구 계양대로 191, 1층 (계산동)', '인천광역시 계양구 계산동 942-37 1층', '032-555-9975', '355000001020130002', '2013-04-08', NULL, 'https://naver.me/5pwoiAlF', NULL, '영업시간: 월,화,수,목,금 09:30-19:00
토 09:30-18:00
일 09:30-13:00', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(185, '5e528393-dd13-5de7-a46c-5815b827ba6c', '인천', '인천광역시', NULL, '계양구', '아이러브펫동물병원', '21111', '인천광역시 계양구 계양대로 27 (작전동, 홈플러스 3층)', '인천광역시 계양구 작전동 448-7 홈플러스 3층', '0507-1438-7603', '355000001020140001', '2014-06-11', NULL, 'https://naver.me/FIfRRS4s', NULL, '영업시간: 월,화,수,목,금,토 11:00-19:30(접수마감 12:30, 19:00)
휴게시간 13:00-14:00
일 11:00-11:30
매달 2,4번째 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(186, '728ccdfc-3872-5f26-86aa-0732d0efbce3', '인천', '인천광역시', NULL, '계양구', '이지동물병원', '21027', '인천광역시 계양구 장제로 917 (병방동)', '인천광역시 계양구 병방동 422', '032-549-0077', '355000001020160001', '2016-05-23', NULL, 'https://naver.me/FZ23MdKR', NULL, '영업시간: 월,화,수,목,금 10:00-20:00(접수마감 19:30)
토 10:00-18:00(접수마감 17:30)
휴게시간 12:30-13:30
매주 일요일 정기휴무
비고: https://pf.kakao.com/_vxlaAu
https://blog.naver.com/dvmyoon', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(187, '3a2f23b1-f065-5779-a2b9-62b64d3b6a67', '인천', '인천광역시', NULL, '계양구', '아마존동물병원', '21034', '인천광역시 계양구 장제로 873, 101호 (임학동)', '인천광역시 계양구 임학동 67-7 101호', '0507-1379-7504', '355000001020170001', '2017-02-22', NULL, 'https://naver.me/xCBXIUKi', NULL, '영업시간: 월,화,수,목,금 09:30-19:00(접수마감 18:00)
토 09:30-18:00(접수마감 17:00)
휴게시간 12:30-13:30
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(188, '5b0cc4a7-e765-5b8e-9f92-85533b066669', '인천', '인천광역시', NULL, '계양구', '신통방통동물병원', '21091', '인천광역시 계양구 계양대로 96 (작전동)', '인천광역시 계양구 작전동 863', '032-552-3369', '355000001020170002', '2017-05-29', NULL, 'https://naver.me/GsjNRZTo', NULL, '영업시간: 화,수,목,금,토 10:00-20:00(접수마감 19:30)
휴게시간 13:00-14:00
일 12:00-17:00(접수마감 16:30)
매주 월요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(189, '9b4bda97-adf5-55d5-9c8d-bf981ec5e4cd', '인천', '인천광역시', NULL, '계양구', '한솔동물병원', '21030', '인천광역시 계양구 경명대로 1109 (계산동)', '인천광역시 계양구 계산동 918-2', '032-553-4652', '355000001020170003', '2017-06-27', '693-22-00385', 'https://naver.me/FgHVhcBe', NULL, '영업시간: 월,화,수,목,금 10:00-20:00(접수마감 19:00)
토 10:00-18:00(접수마감 17:00)
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://blog.naver.com/hansol-ah', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(190, 'd6df1648-0f6b-5db7-95db-ceb02d80c827', '인천', '인천광역시', NULL, '계양구', '시너지동물메디컬센터', '21079', '인천광역시 계양구 장제로 714, 세종팰리스 1, 2층 (작전동)', '인천광역시 계양구 작전동 901-3 세종팰리스', '0507-1341-7575', '355000001020170004', '2017-09-04', '527-39-00335', 'https://naver.me/5uIM5l4v', NULL, '영업시간: 월,화,수,목,금,토,일 00:00-24:00
비고: https://synergyamc.com/
https://pf.kakao.com/_WxhxbPn
https://blog.naver.com/skyahgy
https://www.instagram.com/synergyamc
https://youtube.com/@synergyamc?si=mfBCxNPe2BuApDBI
https://www.synergyheart.co.kr/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(191, 'e91a4670-541b-5948-93f6-b0d8e4630d21', '인천', '인천광역시', NULL, '계양구', '닥터팬더동물병원', '21060', '인천광역시 계양구 계양문화로 119 (용종동, 인천 계양 코아루 센트럴파크)', '인천광역시 계양구 용종동 207-1 인천 계양 코아루 센트럴파크', '032-553-7975', '355000001020180001', '2018-05-31', NULL, 'https://naver.me/5A3pG0y5', NULL, '영업시간: 월,화,수,목,금,토 09:30-19:00(접수마감 18:30)
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://blog.naver.com/csk3429', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(192, '6d7380d2-28a3-54d9-8414-6cfadc176b9b', '인천', '인천광역시', NULL, '계양구', '소나무동물메디컬센터', '21103', '인천광역시 계양구 안남로519번길 4, 101동 1층 101호 (효성동, 효성동메트하임)', '인천광역시 계양구 효성동 75-3 효성동메트하임 101동 101호', '0507-1377-0185', '355000001020210001', '2021-04-12', NULL, 'https://naver.me/xX7OzTqP', NULL, '영업시간: 월,화,수,목,금,토 10:00-20:00
일 10:00-18:00
휴게시간 13:00-14:00
비고: https://pf.kakao.com/_vYZRs
https://blog.naver.com/sonamu_amc
https://www.instagram.com/sonamu_amc', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(193, '4b824b8e-1bab-50cc-ad98-91bc6231ad88', '인천', '인천광역시', NULL, '계양구', '모코동물의료센터', '21069', '인천광역시 계양구 오조산로 53, 연세차메디칼센터 103호 (계산동)', '인천광역시 계양구 계산동 1080-2 연세차메디칼센터 103호', '0507-1459-1101', '355000001020220001', '2022-10-25', NULL, 'https://naver.me/5Rhu3x34', NULL, '영업시간: 월,화,수,목,금,토,일 10:00-20:00
비고: https://blog.naver.com/mokoamc
https://www.instagram.com/mokoamc', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(194, '9be50a83-021e-5244-ae90-92f56497b8b8', '인천', '인천광역시', NULL, '계양구', '계양종합동물병원', '21105', '인천광역시 계양구 안남로 499 (효성동)', '인천광역시 계양구 효성동 320-1', '032-551-8275', '355000001019950001', '1995-04-10', NULL, 'https://naver.me/FlcwjQNK', NULL, NULL, NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(195, 'a23cb4e3-da84-5830-990b-42a466be975a', '인천', '인천광역시', NULL, '서해구', '꿈동물병원', '22795', '인천광역시 서해구 염곡로 208-1, 3층 (석남동)', '인천광역시 서해구 석남동 587', '0507-1430-7344', '356100001020250006', '2025-12-18', NULL, 'https://naver.me/x1mae1iT', NULL, '영업시간: 월,화,수,목,금 10:00-17:00(접수마감 16:00)
토 11:00-16:00(접수마감 15:00)
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(196, '6d01ddcb-0c4f-5fbb-a1b1-6237d7c75a6b', '인천', '인천광역시', NULL, '서해구', '서해동물의료센터', '22696', '인천광역시 서해구 승학로 470, 2층 205호 (검암동)', '인천광역시 서해구 검암동 627-1 205호', '0507-1370-3230', '356100001020260001', '2026-02-20', NULL, 'https://naver.me/FetHyusC', NULL, '영업시간: 월,화,수,목,금 10:00-20:00(접수마감 19:40)
토,일 10:00-18:00(접수마감 17:40)
휴게시간 13:00-14:00
비고: https://pf.kakao.com/_FxndIX
https://blog.naver.com/tojae11
https://www.instagram.com/seohae_amc', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(197, 'f84d6369-e6c5-58a0-b514-1ae7690183c6', '인천', '인천광역시', NULL, '서해구', '가정종합동물병원', '22783', '인천광역시 서해구 가정로 346 (가정동)', '인천광역시 서해구 가정동 517-32', '032-575-0833', '356100001019910001', '1991-04-01', NULL, 'https://naver.me/5ISvqyuA', NULL, '영업시간: 월,화,수,목,금 10:00-18:30
토 10:00-18:00
휴게시간 12:30-13:30
매주 일요일 정기휴무
비고: https://www.instagram.com/gajeong_ah', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(198, 'baf489c0-f413-50a6-ab8f-fc6db12c438b', '인천', '인천광역시', NULL, '서해구', '우리동물병원', '22722', '인천광역시 서해구 서곶로 349 (연희동)', '인천광역시 서해구 연희동 687-2', '032-566-0075', '356100001020040004', '2004-08-05', NULL, 'https://naver.me/F6lj30AQ', NULL, NULL, NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(199, 'f6124d26-23c4-5f22-988e-8f0be8738e8f', '인천', '인천광역시', NULL, '서해구', '도희동물병원', '22724', '인천광역시 서해구 승학로 245, 1층 (심곡동)', '인천광역시 서해구 심곡동 333-7 1층', '032-566-0038', '356100001020060002', '2006-03-20', NULL, 'https://naver.me/xRhpF4ni', NULL, NULL, NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(200, '3de0443b-ca85-5cda-b2a3-739bf1eca07b', '인천', '인천광역시', NULL, '서해구', '굿모닝동물병원', '22790', '인천광역시 서해구 가정로 246, 203호 (석남동)', '인천광역시 서해구 석남동 510-6', '032-583-1119', '356100001020070003', '2007-11-02', NULL, 'https://naver.me/5iTK9Xyw', NULL, '영업시간: 월,화,목,금,토 10:00-19:00
휴게시간 12:30-14:00
수 10:00-13:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now);

INSERT INTO `_hospital_incheon_seed_1110` (`id`, `uuid`, `region`, `si`, `gun`, `gu`, `name`, `zip_code`, `road_address`, `lot_address`, `tel`, `mgmt_no`, `licensed_at`, `business_no`, `homepage_url`, `logo_url`, `remark`, `latitude`, `longitude`, `geohash`, `created_at`, `updated_at`) VALUES
(201, '822d8664-16b6-5ed8-9551-f9db929ffc3d', '인천', '인천광역시', NULL, '서해구', '검암동물병원', '22696', '인천광역시 서해구 승학로 512 (검암동)', '인천광역시 서해구 검암동 613-1', '032-563-0775', '356100001020100003', '2010-06-25', NULL, 'https://naver.me/5du5ZFBY', NULL, NULL, NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(202, 'f1927dd7-613c-5671-9730-fe729e072e84', '인천', '인천광역시', NULL, '서해구', '청라종합동물병원', '22762', '인천광역시 서해구 청라커낼로 252, c동 118, 119호 (경서동)', '인천광역시 서해구 청라동 159-1 롯데캐슬프라자 C동', '0507-1318-0367', '356100001020140001', '2014-01-08', '137-21-57396', 'https://naver.me/xeAPkJzG', NULL, '영업시간: 월,화,목,금 10:00-19:00(접수마감 18:50)
수,토 10:00-16:00(접수마감 15:50)
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://blog.naver.com/365animal
https://www.instagram.com/cheong_na_general_ah/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(203, 'e964aa2b-31f7-53a9-9b49-237192b1fe20', '인천', '인천광역시', NULL, '서해구', '청라루비동물병원', '22748', '인천광역시 서해구 청라루비로134번길 6-4 (경서동)', '인천광역시 서해구 청라동 144-3', '0507-1345-0922', '356100001020160002', '2016-10-05', '614-51-00252', 'https://naver.me/5pwoXXMU', NULL, '영업시간: 월,화,수,목,금,토 10:00-19:00
휴게시간 12:30-13:30
매주 일요일 정기휴무
비고: https://blog.naver.com/rubyah
https://www.instagram.com/ruby__0922', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(204, 'dbde2398-d010-5a7c-aad2-63be1e46a9e2', '인천', '인천광역시', NULL, '서해구', '길동물병원', '22778', '인천광역시 서해구 가정로 375, 3층 302호 (신현동, 금강아미움)', '인천광역시 서해구 신현동 303 금강아미움 302호', '032-578-5119', '356100001020170002', '2017-07-14', NULL, 'https://naver.me/FqWxKTZk', NULL, '영업시간: 월,화,수,목,금 10:30-18:00
토 10:30-17:00
매주 일요일 정기휴무
비고: https://blog.naver.com/chunbobo', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(205, '15ac6634-079f-576c-a0ea-da08478abbd7', '인천', '인천광역시', NULL, '서해구', 'J동물병원', '22762', '인천광역시 서해구 청라커낼로 270, 커낼힐스빌 107,204호 (청라동)', '인천광역시 서해구 청라동 157-15 커낼힐스빌 107호', '010-8295-8725', '356100001020170004', '2017-09-27', NULL, 'https://naver.me/5LHMe2Hf', NULL, '영업시간: 월,화,수,금,토 10:00-18:00(접수마감 17:30)
휴게시간 13:00-14:00
목 10:00-15:00(접수마감 14:30)
매주 일요일 정기휴무
비고: https://blog.naver.com/janimal7582', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(206, '48a3a722-59de-5df7-90fc-e809bafb2bb2', '인천', '인천광역시', NULL, '서해구', '동물에반하다동물병원', '22760', '인천광역시 서해구 크리스탈로102번길 22, 101,102호 (청라동)', '인천광역시 서해구 청라동 151-4', '032-713-8275', '356100001020170005', '2017-12-01', NULL, 'https://naver.me/FvEmJfim', NULL, '영업시간: 월,화,금,토 10:00-21:30(접수마감 21:00)
수,일 10:00-18:30(접수마감 18:00)
휴게시간 13:00-14:00
매주 목요일 정기휴무
비고: https://blog.naver.com/dongban8275
https://www.instagram.com/dongban8275', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(207, 'fcb636af-9e6d-523a-bfc7-47c755338ac7', '인천', '인천광역시', NULL, '서해구', '하얀기린 동물병원', '22738', '인천광역시 서해구 청라라임로 40, 103호 (연희동, 청라골드클래스 커낼웨이)', '인천광역시 서해구 청라동 165-7 청라골드클래스 커낼웨이', '0507-1444-3575', '356100001020170007', '2017-12-07', NULL, 'https://naver.me/FN74ZRYo', NULL, '영업시간: 월,화,목,금 09:00-19:00
휴게시간 13:00-14:00
수 10:00-15:00
토 09:00-15:00
매주 일요일 정기휴무
비고: https://blog.naver.com/dr-baek', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(208, '25c90b84-6110-54a1-b1b9-c4cdb7464ff1', '인천', '인천광역시', NULL, '서해구', '24시 청라공감동물의료센터', '22737', '인천광역시 서해구 중봉대로586번길 22, 128~131호 (연희동, 청라 풍림 엑슬루타워)', '인천광역시 서해구 청라동 164-1', '032-563-0094', '356100001020170008', '2017-12-22', NULL, 'https://naver.me/FdC0lMKq', NULL, '영업시간: 월,화,수,목,금,토,일 00:00-24:00
비고: https://blog.naver.com/chungra_ah', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(209, '88d9be10-b355-50b9-b855-1863b28a0789', '인천', '인천광역시', NULL, '서해구', '토닥토닥동물병원', '22814', '인천광역시 서해구 여우재로 131, 202호 (가좌동, 인천가좌두산위브트레지움 2단지)', '인천광역시 서해구 가좌동 309 인천가좌두산위브트레지움 2단지', '032-574-5757', '356100001020180001', '2018-04-06', NULL, 'https://naver.me/FY3feZZ9', NULL, '영업시간: 화,수,목,금 10:00-19:00(접수마감 12:30, 18:30)
토 10:00-17:00(접수마감 12:30, 16:30)
휴게시간 13:00-14:00
매주 월,일요일 정기휴무
비고: https://pf.kakao.com/_jQvlK
https://blog.naver.com/todoc-todoc
https://www.instagram.com/todoctodoc.ah', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(210, '2a581dd8-f520-5a23-9d3e-2448e4e9475e', '인천', '인천광역시', NULL, '서해구', '삼성 동물병원', '22796', '인천광역시 서해구 건지로 269 (석남동)', '인천광역시 서해구 석남동 579-3', '032-584-0075', '356100001020180002', '2021-11-05', NULL, 'https://naver.me/Gq8ljqH4', NULL, '영업시간: 월,화,수,목,금 10:00-19:00
토 10:00-17:00
일 11:00-17:00
휴게시간 13:00-14:00
비고: https://blog.naver.com/ssaclinic
https://www.instagram.com/nicevet76', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(211, 'fb76e376-d11f-5da8-b35e-a7ffdbcac317', '인천', '인천광역시', NULL, '서해구', '루원하이동물병원', '22883', '인천광역시 서해구 염곡로464번길 7, 성도메디피아 2층 204호 (가정동)', '인천광역시 서해구 가정동 619-5 성도메디피아 204호', '032-564-8275', '356100001020180003', '2018-07-13', NULL, 'https://naver.me/F2ZuKmh9', NULL, '영업시간: 월,화,금,토,일 10:00-19:00(접수마감 18:30)
휴게시간 13:00-14:00
매주 수,목요일 정기휴무
비고: https://pf.kakao.com/_bCTyC
https://blog.naver.com/hi-animal1004', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(212, 'a9622229-0ac1-5a26-b1ab-ebf96d5beec6', '인천', '인천광역시', NULL, '서해구', '쪼꼬동물메디컬센터', '22858', '인천광역시 서해구 청중로478번안길 4, 2층 (가정동)', '인천광역시 서해구 가정동 606-2 2층', '032-565-2943', '356100001020180004', '2018-08-24', NULL, 'https://naver.me/57VuiW3P', NULL, '영업시간: 월,수,목,금,토,일 09:00-20:00
매주 화요일 정기휴무
비고: https://blog.naver.com/sopranostella
https://www.instagram.com/dr.jjokko', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(213, '49e0a0b0-c0b9-5a98-8807-214e9f972144', '인천', '인천광역시', NULL, '서해구', '이오동물병원', '22704', '인천광역시 서해구 승학로 551, 동곡프라자 108호 (검암동)', '인천광역시 서해구 검암동 506-1 동곡프라자', '032-710-7553', '356100001020190003', '2019-08-30', NULL, 'https://naver.me/58Nl0T8G', NULL, '영업시간: 월,화,목,금 10:30-20:00(접수마감 19:30)
토,일 10:30-18:00(접수마감 17:30)
휴게시간 13:00-14:00
매주 수요일 정기휴무
비고: https://blog.naver.com/eovet7582', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(214, 'f9682f4b-d2ac-5ae7-8a95-a44315f664f7', '인천', '인천광역시', NULL, '서해구', '청라호수동물메디컬센터', '22765', '인천광역시 서해구 푸른로7번길 2, 청라호수동물메디컬센터 (청라동)', '인천광역시 서해구 청라동 105-62', '032-568-0022', '356100001020200001', '2020-04-16', '662-06-01283', 'https://naver.me/xFL1lUns', NULL, '영업시간: 월,화,수,목,금,토,일 09:00-24:00
비고: https://blog.naver.com/clamcsmart', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(215, 'e9453910-f9d5-5b3f-a357-4ef24ba20836', '인천', '인천광역시', NULL, '서해구', '진현우동물병원', '22785', '인천광역시 서해구 가정로 295 (석남동)', '인천광역시 서해구 석남동 454-3', '0507-1390-7475', '356100001020200002', '2020-05-20', '747-64-00343', 'https://naver.me/xk18PJ3D', NULL, '영업시간: 월,화,수,목,금 10:00-19:00
토,일 10:00-18:00
휴게시간 12:30-14:00
비고: https://blog.naver.com/jhwah', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(216, '89d8c8ab-d78c-5554-8090-f9a42db65bca', '인천', '인천광역시', NULL, '서해구', '더블유동물의료센터', '22762', NULL, '인천광역시 서해구 청라동 157-21 청라한신더휴커낼웨이', '032-565-8270', '356100001020200003', '2020-06-10', '380-03-00760', 'https://naver.me/GHvqUjMc', NULL, '원본 도로명주소(주소 형식 아님): 더블유동물심장병원
영업시간: 월,화,수,목,금,토,일 10:00-21:00(접수마감 20:30)
비고: http://w24amc.com/landing.php
https://blog.naver.com/w24amc
https://www.instagram.com/24w_amc/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(217, '4145b4d2-b887-5bdf-9f8d-ad64cc68d7f4', '인천', '인천광역시', NULL, '서해구', '아이케어 동물병원', '22739', '인천광역시 서해구 청라에메랄드로102번길 10, 청라리치아노 1층 103~105호 (청라동)', '인천광역시 서해구 청라동 167-1 청라리치아노', '032-564-7600', '356100001020200004', '2020-06-22', NULL, 'https://naver.me/GvctLGv8', NULL, '영업시간: 월,화,수,목,금 10:00-20:00
토 10:00-19:00
일 10:00-17:00
휴게시간 13:00-14:00
비고: https://blog.naver.com/icareah
https://www.instagram.com/icare_ah', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(218, 'b95e7b4f-615a-57f3-9660-babceb71a44e', '인천', '인천광역시', NULL, '서해구', '행복한산책동물병원', '22765', '인천광역시 서해구 푸른로8번길 7, 1층 (청라동)', '인천광역시 서해구 청라동 105-26 1층', '0507-1332-8418', '356100001020210002', '2021-07-01', '741-65-00454', 'https://naver.me/G9rdbeXg', NULL, '영업시간: 월,화,수,금,토 10:00-19:00(접수마감 18:30)
일 10:00-18:00(접수마감 17:30)
휴게시간 13:00-14:00
매주 목요일 정기휴무
비고: https://blog.naver.com/happywalk-ah
https://www.instagram.com/happywalk.ah', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(219, '13e4846e-0229-52e4-97ed-770372a1559e', '인천', '인천광역시', NULL, '서해구', '코지동물의료센터 인천서구청점', '22730', '인천광역시 서해구 서곶로 263, 대화빌딩 (심곡동)', '인천광역시 서해구 심곡동 255-3 대화빌딩', '0507-1471-7558', '356100001020210003', '2021-09-01', NULL, 'https://naver.me/FoEPQmgK', NULL, '영업시간: 월,화,수,목,금,토,일 10:30-19:30(접수마감 19:00)
휴게시간 13:00-14:00
비고: https://talk.naver.com/profile/wyb2ld7
https://www.instagram.com/cozyamc', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(220, 'd71b0ac4-a3eb-5296-a0ef-b84b85efd262', '인천', '인천광역시', NULL, '서해구', '청라라임동물의료센터', '22736', '인천광역시 서해구 청라라임로 71, 진영메디피아 2층 206~207호 (청라동)', '인천광역시 서해구 청라동 162-10 진영메디피아 206호, 207호', '032-563-1900', '356100001020210004', '2021-09-30', NULL, 'https://naver.me/FcmGjySE', NULL, '영업시간: 월,화,수,목,금 09:00-20:00
토 09:00-19:00
일10:00-18:30
휴게시간 13:00-14:00
비고: https://blog.naver.com/cnlime1900
https://cafe.naver.com/geniusrla', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(221, 'df36c4e8-af0a-5d5a-8c94-8bd8773ceee3', '인천', '인천광역시', NULL, '서해구', '가온동물의료센터', '22883', '인천광역시 서해구 염곡로464번길 15, 쓰리엠타워 2층 201,202호 (가정동)', '인천광역시 서해구 가정동 619-7', '0507-1363-7591', '356100001020210005', '2021-09-30', '113-40-00942', 'https://naver.me/GeUXDk38', NULL, '영업시간: 월,화,수,목,금 09:30-19:30
토 09:30-17:30
휴게시간13:00-14:00
매주 일요일 정기휴무
비고: https://pf.kakao.com/_xixdIRb
https://blog.naver.com/gaonamc_blog
https://www.instagram.com/gaonamc/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(222, '971b25f3-5f29-5dc3-b8aa-30aef7ae5608', '인천', '인천광역시', NULL, '서해구', '이기쁨동물병원', '22775', '인천 서해구 가정로 437, SK리더스뷰상가 301동 B119호 (가정동)', '인천광역시 서해구 서해구 가정동 478-2', '0507-1465-7835', '356100001020220002', '2022-04-04', '694-42-00936', 'https://naver.me/GJTWyFrq', NULL, '영업시간: 월,수,목,금 10:00-20:00(접수마감 19:30)
토,일 10:00-18:00(접수마감 17:30)
휴게시간 13:00-14:00
매주 화요일 정기휴무
추가 전화번호: 032-579-7778
비고: https://pf.kakao.com/_Fumxmxj
https://blog.naver.com/ohhappyah
https://www.instagram.com/ohhappyah/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(223, '3e21fb2d-c3d1-5c7a-88d0-f66fddf7a0e1', '인천', '인천광역시', NULL, '서해구', '이영수고양이병원', '22883', '인천광역시 서해구 봉오재3로 120, 301,302호 (가정동)', '인천광역시 서해구 가정동 645-1 301호', '032-205-0279', '356100001020230001', '2023-05-08', NULL, 'https://www.catclinic.team/', NULL, '영업시간: 월,화,목,금,토 10:00-19:00
수 10:00-17:00
휴게시간12:00-13:00
매주 일요일 정기휴무
비고: https://www.catclinic.team/
https://blog.naver.com/vetmaster
https://www.instagram.com/drleescat', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(224, 'de126bdf-65e1-5177-804b-9cdaa2815159', '인천', '인천광역시', NULL, '서해구', '루원 센트럴 동물의료센터', '22776', '인천광역시 서해구 봉오대로 270, 302동 B121호 (가정동, 루원시티2차 SK Leaders'' VIEW)', '인천광역시 서해구 가정동 709 루원시티2차 SK Leaders'' VIEW 302동 B121호', '032-579-7582', '356100001020230002', '2023-05-26', NULL, 'https://naver.me/FdC6kbiB', NULL, '영업시간: 월,화,수,목 10:00-21:00
휴게시간 12:30-13:30, 18:00-18:30
금,토,일 10:00-18:00
휴게시간 12:30-13:30
비고: https://blog.naver.com/lu1central_amc
https://www.instagram.com/lu1central_amc', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(225, '280b2270-0965-5165-bef1-561de52d51b7', '인천', '인천광역시', NULL, '서해구', '더블유동물심장병원', '22762', '인천광역시 서해구 청라커낼로260번길 27, 청라한신더휴커낼웨이 2층 212,213호 (청라동)', '인천광역시 서해구 청라동 157-21 청라한신더휴커낼웨이 212호', '0507-1410-8271', '356100001020230003', '2023-08-29', '380-03-00760', 'https://naver.me/5bVO11Qo', NULL, '영업시간: 월,화,수,목,금,토,일 10:00-19:00
비고: https://blog.naver.com/w24amc
https://www.instagram.com/24w_amc/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(226, 'b4f5f1f4-13ad-59aa-9b2c-8237378399ca', '인천', '인천광역시', NULL, '서해구', '다올동물병원', '22815', '인천광역시 서해구 장고개로337번길 7, 104,105호 (가좌동)', '인천광역시 서해구 가좌동 42-2 104호', '032-713-8384', '356100001020240004', '2024-09-02', NULL, 'https://naver.me/FTXechYm', NULL, '영업시간: 월,화,수,목,금 09:30-19:30
토 10:00-18:00
휴게시간 13:00-14:00
매주 정기휴무
비고: https://blog.naver.com/daol_ah
https://www.instagram.com/daolah8384', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(227, '0ee64f92-8d3d-5d5f-98b5-574a923106be', '인천', '인천광역시', NULL, '서해구', '24시인천이음동물의료센터', '22713', '인천광역시 서해구 서곶로 326 (심곡동)', '인천광역시 서해구 심곡동 278-11', '0507-1460-7919', '356100001020250001', '2025-04-30', NULL, 'https://naver.me/xnh7Ez0x', NULL, '영업시간: 월,화,수,목,금,토,일 00:00-24:00
비고: https://www.eumamc.com/
https://blog.naver.com/eumamc1
https://www.instagram.com/24_eumamc/
https://youtube.com/@eumamc?si=UwwPDjLN2MPsslV1', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(228, '9aee87cc-b130-5ddc-b919-f7f18263ac4a', '인천', '인천광역시', NULL, '서해구', '숲속동물병원', '22812', '인천광역시 서해구 여우재로112번길 8-1, 101,102호 (가좌동)', '인천광역시 서해구 가좌동 370-1 101, 102호', NULL, '356100001020250004', '2025-08-07', NULL, 'https://naver.me/xRgccIYA', NULL, NULL, NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(229, 'dfcb573d-68c2-5872-8949-b483ed9d2f46', '인천', '인천광역시', NULL, '서해구', '테블리 동물메디컬센터', '22700', '인천광역시 서해구 이화로 25, 행운빌딩 2층 일부호 (경서동)', '인천광역시 서해구 경서동 997 행운빌딩', '0507-1497-8970', '356100001020250005', '2025-09-05', NULL, 'https://naver.me/Fr0gXuwj', NULL, '영업시간: 월,화,수,금,토,일 10:00-19:00(접수마감 18:30)
휴게시간 13:00-14:00
매주 목요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(230, 'ac3a8ebc-a13e-5d97-bc12-cda3812ffbc4', '인천', '인천광역시', NULL, '검단구', '리브동물의료센터', '23416', '인천광역시 검단구 검단로 455, 105,201,202호 (왕길동, 검단KB빌딩)', '인천광역시 검단구 왕길동 641-10 검단KB빌딩', '032-567-2475', '356500001020220001', '2022-02-14', '542-13-01857', 'https://naver.me/GgWJGgwk', NULL, '영업시간: 월,화,수,목,금,토,일 10:00-22:00(접수마감 21:30)
비고: https://livamc.co.kr/
https://blog.naver.com/kastrel1126
https://www.instagram.com/Livamc365', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(231, 'bc7d79da-c3c4-5163-aa37-c1e66e9eef89', '인천', '인천광역시', NULL, '검단구', '24시더원동물병원', '23449', '인천광역시 검단구 발산로 41, 4층 (원당동)', '인천광역시 검단구 원당동 1043-9', '032-569-6677', '356500001020220003', '2022-05-23', NULL, 'https://naver.me/xIe6udVH', NULL, '영업시간: 월,화,수,목,금,토,일 00:00-24:00
휴게시간 12:30-14:00
비고: https://pf.kakao.com/_xflGpG
https://blog.naver.com/theoneah', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(232, '9850c602-818d-5ae4-a44f-ee6199e3f64f', '인천', '인천광역시', NULL, '검단구', '검단이담동물의료센터', '23450', '인천광역시 검단구 이음1로 383, 세중시그니쳐 2층 201~3호 (원당동)', '인천광역시 검단구 원당동 1030-12', '0507-1353-2440', '356500001020220004', '2022-05-27', '548-36-00869', 'https://naver.me/5Fmdr0C5', NULL, '영업시간: 월,화,수,목,금 10:00-20:00(접수마감 19:40)
토,일 10:00-17:00(접수마감 16:40)
휴게시간 13:00-14:00
비고: https://blog.naver.com/gd_edam
https://www.instagram.com/gd_edam/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(233, '5bd59f10-2650-5d33-bae7-afb3f415d640', '인천', '인천광역시', NULL, '검단구', '아이비유동물병원', '23451', '인천광역시 검단구 이음5로 65, 103,104호 (원당동, 검단 금호어울림 센트럴)', '인천광역시 검단구 원당동 1024 검단 금호어울림 센트럴 103, 104호', '032-567-0907', '356500001020220005', '2022-08-09', '605-38-29620', 'https://naver.me/FZ2xN0xT', NULL, '영업시간: 화,수,목,금,토 10:00-20:00(접수마감 19:30)
휴게시간 13:00-14:00
일 10:00-14:00(접수마감 13:30)
매주 월요일 정기휴무
비고: https://ibyuah.com/ko/
https://blog.naver.com/ibyuah0501
https://www.instagram.com/ibyu_ah', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(234, '38a1ca9b-5df6-5c2b-bb98-eaf0f278fe16', '인천', '인천광역시', NULL, '검단구', '24시아람동물의료센터', '23449', '인천광역시 검단구 발산로 6, 아인시티 주차타워 2층 201~3호 (원당동)', '인천광역시 검단구 원당동 1038-1 아인시티 주차타워', '032-866-1111', '356500001020220006', '2022-09-22', '508-19-01577', 'https://naver.me/FXwPd5mW', NULL, '영업시간: 월,화,수,목,금,토,일 00:00-24:00
휴게시간 13:00-14:00
비고: https://blog.naver.com/aram24amc
https://www.instagram.com/aram24amc', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(235, '5185d2d6-7800-570d-a687-e39240b78bb0', '인천', '인천광역시', NULL, '검단구', '브리즈동물병원', '23533', '인천광역시 검단구 서곶로 821, 2층 (당하동)', '인천광역시 검단구 당하동 1082-10 2층호', '0507-1484-0302', '356500001020230004', '2023-09-19', NULL, 'https://naver.me/5apTUUvi', NULL, '영업시간: 월,화,수,목,금,토,일 10:00-22:00(접수마감 21:30)
비고: https://breezeamc.bullet.site/
https://blog.naver.com/bluenuance
https://www.instagram.com/breeze_animalhospital/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(236, '4c53e2c8-99bf-595b-abf9-6b0148b27d0a', '인천', '인천광역시', NULL, '검단구', '파크동물의료센터', '23562', '인천광역시 검단구 이음대로 479, 108호 (당하동)', '인천광역시 검단구 당하동 1286-11 108호', '0507-1482-4561', '356500001020240003', '2024-06-26', NULL, 'https://naver.me/5ISZtT61', NULL, '영업시간: 월,화,수,목,금 10:00-20:00(접수마감 19:30)
토,일 10:00-18:00(접수마감 17:30)
휴게시간 13:00-14:00
비고: https://blog.naver.com/park_amc
https://www.instagram.com/park.amc', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(237, '4ae44568-3c2f-5f27-a904-7d5ccbb75704', '인천', '인천광역시', NULL, '검단구', '맑은동물의료센터', '23553', '인천광역시 검단구 이음3로 145, 206-207호 (당하동)', '인천광역시 검단구 당하동 1246-7 206호', '0507-1418-7986', '356500001020240005', '2024-12-17', NULL, 'https://naver.me/GZZicORn', NULL, '영업시간: 월,화,목,금 10:00-20:00(접수마감 19:30)
토,일 09:00-18:00(접수마감 17:30)
휴게시간 13:00-14:00
매주 수요일 정기휴무
비고: https://blog.naver.com/clear_amc
https://www.instagram.com/clearamc_', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(238, '88e4594b-5ee0-5b33-b1dc-53471a8c08a7', '인천', '인천광역시', NULL, '검단구', '히어로동물병원', '23478', '인천광역시 검단구 동화시로 106, 현해타워1 206호 (불로동)', '인천광역시 검단구 불로동 999-3 현해타워1 206호', '032-719-7579', '356500001020250002', '2025-05-20', '884-18-02395', 'https://naver.me/5pqfDAJ2', NULL, '영업시간: 월,화,수,목,금 10:00-20:00(접수마감 12:30, 19:30)
토 10:00-18:00(접수마감 12:30, 17:30)
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://blog.naver.com/dhei-3-
https://www.instagram.com/hero.amc/', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(239, '4f55cbaf-40c1-50af-b058-f875ef3c77e4', '인천', '인천광역시', NULL, '검단구', '오뜨동물의료센터', '23438', '인천광역시 검단구 고산후로 279, 현해타워3 201,202호 (불로동)', '인천광역시 검단구 불로동 999-9 현해타워3 201호', '032-716-5954', '356500001020250003', '2025-05-29', NULL, 'https://naver.me/Ig4WuLXb', NULL, '영업시간: 월,화,수,금,토 10:00-20:00(접수마감 19:30)
휴게시간 13:00-14:00
일 10:00-16:00(접수마감 15:30)
매주 목요일 정기휴무
비고: https://pf.kakao.com/_xmlexin
https://blog.naver.com/oathamc
https://www.instagram.com/oath_amc_geomdan/?next=%2F', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(240, '203bb5d1-3fe0-5157-b2a8-4b0ee3a8b41d', '인천', '인천광역시', NULL, '검단구', '산들바람 쉼터', '22603', '인천광역시 검단구 가현산로23번길 36 (마전동)', '인천광역시 검단구 마전동 36-4', '032-721-8559', '356500001020260002', '2026-04-13', NULL, 'https://naver.me/F5sa6hBI', NULL, '영업시간: 월,수,목,금,토,일 09:00-19:00
휴게시간 13:00-14:00
매주 화요일 정기휴무
비고: instagram.com/sandeulbaramswimteo?igsh=MTV2ajFteHNoZDZqaQ==', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(241, '99f29847-6b7c-5e6c-b84e-88121c560447', '인천', '인천광역시', NULL, '검단구', '도담동물의료센터', '23438', '인천광역시 검단구 고산후로 216, 2층 208~210호 (불로동)', '인천광역시 검단구 불로동 1006-13', '0507-1337-8275', '356500001020260003', '2026-04-15', NULL, 'https://naver.me/xtNV6xOW', NULL, '영업시간: 월,화,수,목,금,토,일 10:00-20:00(접수마감 19:30)
휴게시간 13:00-14:00
비고: https://dodamamc.com/
https://blog.naver.com/gddodamamc', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(242, '2a3cc429-6a04-53ca-b7e8-7add710cbfcd', '인천', '인천광역시', NULL, '검단구', '루크동물병원', '23444', '인천광역시 검단구 당곡로4번길 9, 101호 (원당동)', '인천광역시 검단구 원당동 1005-14', '032-721-7566', '356500001020260004', '2026-06-25', NULL, 'https://naver.me/FDcjsljp', NULL, '영업시간: 월,화,수,목,금,토 10:00-20:00
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://pf.kakao.com/_IPFbX
https://blog.naver.com/lukeamc
https://www.instagram.com/lukeamc_', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(243, '52e3457a-73a7-5a57-a3dd-ccafa618dd34', '인천', '인천광역시', NULL, '검단구', '원당동물병원', '23546', '인천광역시 검단구 원당대로 852, 창신프라자 204호 (당하동)', '인천광역시 검단구 당하동 1028-7 창신프라자', '032-566-7588', '356500001020060004', '2006-07-14', NULL, 'https://naver.me/xQismhHd', NULL, NULL, NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(244, 'c6904383-bd09-52e8-8d9a-36c6203a4345', '인천', '인천광역시', NULL, '검단구', '오리엔탈타이거 동물병원', '23440', '인천광역시 검단구 고산로 37, 101호 (원당동)', '인천광역시 검단구 원당동 851-1 101호', '032-561-7582', '356500001020070002', '2007-05-22', NULL, 'https://naver.me/x8t2h1Wg', NULL, '영업시간: 월,화,목,금 10:00-17:00(접수마감 16:30)
휴게시간 13:00-14:00
수,토 10:00-13:00(접수마감 12:30)
매주 일요일 정기휴무
비고: https://blog.naver.com/oriental-tiger
https://www.instagram.com/oriental_tiger_acu_rehab?igsh=ZHVwdXRhOWVqdnd1&utm_source=qr
https://www.instagram.com/oriental_tiger_skin?igsh=MW9lcHYyaWRpcHczdA%3D%3D&utm_source=qr', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(245, '411c7252-1528-5164-881e-3847cf63724b', '인천', '인천광역시', NULL, '검단구', '예동물병원', '23471', '인천광역시 검단구 완정로 70, 영남탑스빌아파트 상가 (마전동)', '인천광역시 검단구 마전동 999-4 영남탑스빌아파트 상가', '032-563-1575', '356500001020080001', '2008-01-03', NULL, 'https://naver.me/5TQuSWcj', NULL, NULL, NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(246, 'f29a40b4-14a0-51d2-a6b3-206c9dce1792', '인천', '인천광역시', NULL, '검단구', '검단탑동물의료센터', '23533', '인천광역시 검단구 서곶로 829, 1,2층 (당하동)', '인천광역시 검단구 당하동 1082-6', '032-565-7975', '356500001020100001', '2010-03-02', NULL, 'https://naver.me/FO9lRbOj', NULL, NULL, NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(247, '017017f6-1f22-5e34-924a-24e7effe94a6', '인천', '인천광역시', NULL, '검단구', '메이플동물병원', '23481', '인천광역시 검단구 원당대로 853, 1층 102, 103호 (원당동, 삼정프라자)', '인천광역시 검단구 원당동 824-6', '032-561-7508', '356500001020140004', '2014-04-30', NULL, 'https://naver.me/GfCJe9Cu', NULL, '영업시간: 월,화,수,목,금 09:30-21:00
토,일 10:00-19:00
휴게시간 13:00-14:00', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(248, '3002ffd3-a798-5811-9749-2595c4dbba76', '인천', '인천광역시', NULL, '검단구', '온누리동물병원', '23417', '인천광역시 검단구 완정로 182 (마전동)', '인천광역시 검단구 마전동 909-9', '032-567-2575', '356500001020150001', '2015-05-06', NULL, 'https://naver.me/574NwogL', NULL, '영업시간: 월,화,수,목,금 10:00-19:00(접수마감 18:30)
휴게시간 13:00-14:00
토 10:00-16:00(접수마감 15:30)
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(249, '2b70b33a-9f07-5862-a203-8551352925ff', '인천', '인천광역시', NULL, '검단구', '정이룸동물병원', '23541', '인천광역시 검단구 원당대로 664, 102호 (당하동, 창신프라자)', '인천광역시 검단구 당하동 1092-5', '0507-1403-7556', '356500001020160001', '2016-03-09', '298-05-00320', 'https://naver.me/xDJX11HI', NULL, '영업시간: 월,화,수,목,금 10:00-19:30(접수마감 12:30, 19:00)
토 10:00-18:00(접수마감 12:30, 17:30)
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://www.jvetclinic.com/
https://blog.naver.com/jvetclinic', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(250, '74444810-05b8-5773-978f-b0d8d4dc6367', '인천', '인천광역시', NULL, '검단구', '검단종합동물병원', '23470', '인천광역시 검단구 완정로7번길 1, 1층 (마전동)', '인천광역시 검단구 마전동 1020-14', '032-563-8579', '356500001020170001', '2017-07-10', NULL, 'https://naver.me/Goi9J1hx', NULL, '영업시간: 월,화,수,목,금 10:00-19:00(접수마감 18:30)
토 10:00-15:00(접수마감 14:30)
휴게시간 12:00-13:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(251, '8ceb9a69-cac1-58f7-959c-926e2f8fa596', '인천', '인천광역시', '강화군', NULL, '닥터지동물병원', '23041', '인천광역시 강화군 선원면 중앙로 100, 희년빌딩 106호', '인천광역시 강화군 선원면 창리 493 희년빌딩 106호', '032-562-0075', '357000001020180001', '2018-10-02', NULL, 'https://naver.me/xAFSezMD', NULL, NULL, NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(252, '8d976a7a-bb56-53ff-997c-fedcbe45eeb2', '인천', '인천광역시', '강화군', NULL, '중앙동물병원', '23037', '인천광역시 강화군 강화읍 중앙로74번길 8', '인천광역시 강화군 강화읍 남산리 279-1', NULL, '357000001020210002', '2021-06-07', NULL, 'https://naver.me/xWTPSAxd', NULL, NULL, NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(253, '9fac7cfa-6649-52d7-91d0-6408853a908e', '인천', '인천광역시', '강화군', NULL, '강화종합가축병원', '23036', '인천광역시 강화군 강화읍 강화대로 378', '인천광역시 강화군 강화읍 관청리 119-9 7통', '032-934-2570', '357000001019930001', '1993-09-20', NULL, 'https://naver.me/GFByJX69', NULL, '영업시간: 월,화,수,목,금,토 07:40-19:00
일 13:00-19:00', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(254, '640b6d6b-1ab5-518b-a9cb-b337ae32e0a2', '인천', '인천광역시', '강화군', NULL, '베스트동물병원', '23027', '인천광역시 강화군 강화읍 강화대로 217', '인천광역시 강화군 강화읍 갑곳리 519-2', '032-934-9340', '357000001019940001', '1994-04-01', NULL, 'https://naver.me/Fy2JpEtL', NULL, '영업시간: 월,화,수,목,금,토,일 10:00-20:00', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(255, 'a27cdba5-64c3-50cf-a68f-3354998091eb', '인천', '인천광역시', '강화군', NULL, '서울동물병원', '23037', '인천광역시 강화군 강화읍 충렬사로 6, 2층 202호', '인천광역시 강화군 강화읍 남산리 576-1', '032-933-2729', '357000001019960001', '1996-04-15', NULL, 'https://naver.me/xlbi4063', NULL, '영업시간: 월,화,수,목,금 09:00-18:00
휴게시간 12:30-13:30
토 09:00-15:00
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(256, '3b44edbb-4c74-508d-88eb-0e0da6c8faf5', '인천', '인천광역시', '강화군', NULL, '한마음동물병원', '23037', '인천광역시 강화군 강화읍 강화대로 365-4', '인천광역시 강화군 강화읍 남산리 18-3', '032-933-6858', '357000001019990001', '1999-06-25', NULL, 'https://naver.me/GYCKhSxV', NULL, '영업시간: 월,화,수,목,금 09:30-18:00
토 09:30-15:00
휴게시간 12:30-13:30
매주 일요일 정기휴무', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(257, '9e1a6f86-250e-55a9-a016-8828d1cf7302', '인천', '인천광역시', '강화군', NULL, '바울동물병원', '23037', '인천광역시 강화군 강화읍 남문로 30, 2층', '인천광역시 강화군 강화읍 남산리 43-3 2층', '032-933-9765', '357000001020040001', '2004-08-27', NULL, 'https://naver.me/x0Ud3Q7A', NULL, NULL, NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(258, '525bab7c-c231-5e37-9547-e706251e0a32', '인천', '인천광역시', '강화군', NULL, '인천강화옹진축협 동물병원', '23036', '인천광역시 강화군 강화읍 강화대로 378-2', '인천광역시 강화군 강화읍 관청리 120-4', NULL, '357000001020100002', '2010-12-22', NULL, 'https://naver.me/FTXgem3h', NULL, NULL, NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now),
(259, '152da6cd-1a17-5722-989d-34e55b1a558d', '인천', '인천광역시', '강화군', NULL, '디디동물병원', '23025', '인천광역시 강화군 강화읍 강화대로 254-1', '인천광역시 강화군 강화읍 갑곳리 364', '032-719-7533', '357000001020200001', '2020-08-04', NULL, 'https://naver.me/GubcOphR', NULL, '영업시간: 월,화,수,목,금 10:00-19:00(접수마감 18:30)
토 10:00-17:00(접수마감 16:30)
휴게시간 13:00-14:00
매주 일요일 정기휴무
비고: https://www.instagram.com/dd_animal_hospital', NULL, NULL, NULL, @hospital_seed_now, @hospital_seed_now);
START TRANSACTION;
SET @hospital_seed_id_base = (SELECT COALESCE(MAX(`id`), 0) FROM `hospital`);
INSERT INTO `hospital` (`id`, `uuid`, `region`, `si`, `gun`, `gu`, `name`, `zip_code`, `road_address`, `lot_address`, `tel`, `mgmt_no`, `licensed_at`, `business_no`, `homepage_url`, `logo_url`, `remark`, `latitude`, `longitude`, `geohash`, `created_at`, `updated_at`)
SELECT (@hospital_seed_id_base + s.`id`), s.`uuid`, s.`region`, s.`si`, s.`gun`, s.`gu`, s.`name`, s.`zip_code`, s.`road_address`, s.`lot_address`, s.`tel`, s.`mgmt_no`, s.`licensed_at`, s.`business_no`, s.`homepage_url`, s.`logo_url`, s.`remark`, s.`latitude`, s.`longitude`, s.`geohash`, s.`created_at`, s.`updated_at`
FROM `_hospital_incheon_seed_1110` AS s
WHERE NOT EXISTS (
    SELECT 1 FROM `hospital` AS h
    WHERE h.`uuid` = s.`uuid` OR h.`mgmt_no` = s.`mgmt_no`
)
ORDER BY s.`id`;
SELECT ROW_COUNT() AS inserted_hospital_count;
COMMIT;
DROP TEMPORARY TABLE `_hospital_incheon_seed_1110`;
