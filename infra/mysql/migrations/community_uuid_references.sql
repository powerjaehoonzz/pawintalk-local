-- Run once on the legacy schema with community writers stopped until deployment.
-- MySQL commits DDL per statement. On interruption, inspect SHOW CREATE TABLE
-- and resume at the first incomplete statement. Keep strict mode and FK checks on.
USE svc_community;
SET SESSION foreign_key_checks = 1;
SET SESSION sql_mode = CONCAT_WS(',', NULLIF(@@sql_mode, ''), 'STRICT_ALL_TABLES');

ALTER TABLE post
  ADD COLUMN board_uuid CHAR(36) NULL AFTER board_id,
  ADD COLUMN category_uuid CHAR(36) NULL AFTER category_id;

UPDATE post AS child
JOIN board AS parent ON parent.id = child.board_id
SET child.board_uuid = parent.uuid;
UPDATE post AS child
JOIN category AS parent ON parent.id = child.category_id
SET child.category_uuid = parent.uuid;

ALTER TABLE post
  MODIFY board_uuid CHAR(36) NOT NULL,
  ADD INDEX idx_post_board_created_uuid (board_uuid, created_at),
  ADD CONSTRAINT fk_post_board_uuid FOREIGN KEY (board_uuid) REFERENCES board (uuid),
  MODIFY category_uuid CHAR(36) NOT NULL,
  ADD INDEX idx_post_category_created_uuid (category_uuid, created_at),
  ADD CONSTRAINT fk_post_category_uuid FOREIGN KEY (category_uuid) REFERENCES category (uuid);

ALTER TABLE post
  DROP FOREIGN KEY fk_post_board,
  DROP INDEX idx_post_board_created,
  DROP COLUMN board_id,
  RENAME INDEX idx_post_board_created_uuid TO idx_post_board_created,
  DROP FOREIGN KEY fk_post_category,
  DROP INDEX idx_post_category_created,
  DROP COLUMN category_id,
  RENAME INDEX idx_post_category_created_uuid TO idx_post_category_created;

ALTER TABLE post_like
  ADD COLUMN post_uuid CHAR(36) NULL AFTER post_id;

UPDATE post_like AS child
JOIN post AS parent ON parent.id = child.post_id
SET child.post_uuid = parent.uuid;

ALTER TABLE post_like
  MODIFY post_uuid CHAR(36) NOT NULL,
  ADD UNIQUE INDEX uk_post_like_uuid (post_uuid, actor_uuid),
  ADD CONSTRAINT fk_post_like_post_uuid FOREIGN KEY (post_uuid) REFERENCES post (uuid);

ALTER TABLE post_like
  DROP FOREIGN KEY fk_post_like_post,
  DROP INDEX uk_post_like,
  DROP COLUMN post_id,
  RENAME INDEX uk_post_like_uuid TO uk_post_like;

ALTER TABLE comment_like
  ADD COLUMN comment_uuid CHAR(36) NULL AFTER comment_id;

UPDATE comment_like AS child
JOIN post_comment AS parent ON parent.id = child.comment_id
SET child.comment_uuid = parent.uuid;

ALTER TABLE comment_like
  MODIFY comment_uuid CHAR(36) NOT NULL,
  ADD UNIQUE INDEX uk_comment_like_uuid (comment_uuid, actor_uuid),
  ADD CONSTRAINT fk_comment_like_comment_uuid FOREIGN KEY (comment_uuid) REFERENCES post_comment (uuid);

ALTER TABLE comment_like
  DROP FOREIGN KEY fk_comment_like_comment,
  DROP INDEX uk_comment_like,
  DROP COLUMN comment_id,
  RENAME INDEX uk_comment_like_uuid TO uk_comment_like;
