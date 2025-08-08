CREATE TABLE `counselor_ai_feature` (
  `counselor_id` int NOT NULL COMMENT '상담사 users_id',
  `site_id` bigint unsigned NOT NULL COMMENT 'site_id',
  `use_ai_assistant` tinyint(1) DEFAULT '0' COMMENT '사용여부 (0: 비사용 / 1: 사용)',
  PRIMARY KEY (`counselor_id`),
  KEY `ix_site_id` (`site_id`),
  KEY `ix_use_ai_assistant` (`use_ai_assistant`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='상담사 AI 기능 사용여부';