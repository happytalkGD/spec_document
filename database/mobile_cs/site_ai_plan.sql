CREATE TABLE `site_ai_plan` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '레코드 PK',
  `site_id` bigint NOT NULL COMMENT '사이트 ID',
  `plan_id` bigint NOT NULL COMMENT '요금제 ID',
  `start_date` date NOT NULL COMMENT '플랜 시작일',
  `end_date` date DEFAULT NULL COMMENT '플랜 종료일(NULL=현재 적용 중)',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `end_date_is_null` tinyint(1) GENERATED ALWAYS AS ((`end_date` is null)) STORED,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_site_start` (`site_id`,`start_date`),
  KEY `idx_site_current2` (`site_id`,`end_date_is_null`),
  KEY `idx_site_date` (`site_id`,`start_date`,`end_date`),
  KEY `idx_site_plan_id` (`plan_id`)
) ENGINE=InnoDB AUTO_INCREMENT=313 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='사이트별 요금제 이력';