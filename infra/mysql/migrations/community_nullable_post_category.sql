-- 게시글 등록은 categoryUuid를 생략하거나 null로 받는다.
-- 기존 DB의 category_uuid가 NOT NULL이면 카테고리 없는 등록이 500이 된다.
-- 외래 키는 유지한다. MySQL은 이 컬럼의 NULL을 참조 없음으로 둔다.
USE svc_community;

ALTER TABLE post MODIFY COLUMN category_uuid CHAR(36) NULL;
