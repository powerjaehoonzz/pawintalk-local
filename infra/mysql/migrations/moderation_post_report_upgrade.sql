-- Run once on the existing V1 moderation schema after taking a backup and pausing report writes.
-- Run in MySQL batch mode with stop-on-error enabled. MySQL commits DDL per statement.
-- If DDL is interrupted, inspect SHOW CREATE TABLE and resume at the first incomplete statement.
USE svc_moderation;

CREATE TEMPORARY TABLE moderation_post_report_preflight (
  ready_for_upgrade      BOOLEAN NOT NULL,
  invalid_reason_count   BOOLEAN NOT NULL,
  duplicate_post_reports BOOLEAN NOT NULL,
  CONSTRAINT chk_moderation_upgrade_v1 CHECK (ready_for_upgrade = TRUE),
  CONSTRAINT chk_moderation_upgrade_reason_count CHECK (invalid_reason_count = FALSE),
  CONSTRAINT chk_moderation_upgrade_duplicate_posts CHECK (duplicate_post_reports = FALSE)
);

INSERT INTO moderation_post_report_preflight
    (ready_for_upgrade, invalid_reason_count, duplicate_post_reports)
SELECT
    EXISTS (
      SELECT 1
      FROM information_schema.COLUMNS
      WHERE TABLE_SCHEMA = DATABASE()
        AND TABLE_NAME = 'report'
        AND COLUMN_NAME = 'reporter_type'
        AND IS_NULLABLE = 'NO'
    )
    AND NOT EXISTS (
      SELECT 1
      FROM information_schema.COLUMNS
      WHERE TABLE_SCHEMA = DATABASE()
        AND TABLE_NAME = 'report'
        AND COLUMN_NAME = 'reported_post_uuid'
    )
    AND NOT EXISTS (
      SELECT 1
      FROM information_schema.STATISTICS
      WHERE TABLE_SCHEMA = DATABASE()
        AND TABLE_NAME = 'report_reason_pick'
        AND INDEX_NAME = 'uk_pick_report'
    )
    AND NOT EXISTS (
      SELECT 1
      FROM information_schema.TABLES
      WHERE TABLE_SCHEMA = DATABASE()
        AND TABLE_NAME = 'report_submission_key'
    ),
    EXISTS (
      SELECT 1
      FROM report r
      LEFT JOIN report_reason_pick p ON p.report_id = r.id
      GROUP BY r.id
      HAVING COUNT(p.id) <> 1
    ),
    EXISTS (
      SELECT 1
      FROM report
      WHERE target_type = 'POST'
      GROUP BY reporter_uuid, target_uuid
      HAVING COUNT(*) > 1
    );

DROP TEMPORARY TABLE moderation_post_report_preflight;

ALTER TABLE report
  MODIFY COLUMN reporter_type VARCHAR(20) NULL,
  ADD COLUMN reported_post_uuid CHAR(36)
    GENERATED ALWAYS AS (CASE WHEN target_type = 'POST' THEN target_uuid END) STORED,
  ADD UNIQUE KEY uk_report_post_once (reporter_uuid, reported_post_uuid);

ALTER TABLE report_reason_pick
  ADD UNIQUE KEY uk_pick_report (report_id);

CREATE TABLE report_submission_key (
  reporter_uuid CHAR(36) NOT NULL,
  key_digest    BINARY(32) NOT NULL,
  input_digest  BINARY(32) NOT NULL,
  report_id     BIGINT NULL,
  expires_at    DATETIME(6) NULL,
  PRIMARY KEY (reporter_uuid, key_digest),
  KEY idx_submission_expiry (expires_at),
  CONSTRAINT fk_submission_report FOREIGN KEY (report_id) REFERENCES report (id)
) ENGINE=InnoDB COMMENT='POST /api/reports 접수 요청의 멱등 키';

INSERT INTO report_reason (uuid, target_type, code, name, active)
SELECT UUID(), 'POST', reasons.code, reasons.name, 1
FROM (
  SELECT 'ABUSE' AS code, '욕설·비방' AS name
  UNION ALL SELECT 'SEXUAL_CONTENT', '음란물'
  UNION ALL SELECT 'SPAM', '광고·도배'
  UNION ALL SELECT 'PERSONAL_INFORMATION', '개인정보 노출'
  UNION ALL SELECT 'OTHER', '기타'
) reasons
WHERE NOT EXISTS (
  SELECT 1 FROM report_reason existing
  WHERE existing.target_type = 'POST' AND existing.code = reasons.code
);
