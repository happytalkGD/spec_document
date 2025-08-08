CREATE TABLE `site_ai_feature` (
  `site_id` bigint unsigned NOT NULL COMMENT 'site_id',
  `use_ai_assistant` tinyint(1) DEFAULT '0' COMMENT '사용여부 (0: 비사용 / 1: 사용)',
  `organization_key` varchar(255) COLLATE utf8mb4_general_ci NOT NULL COMMENT 'AI 고객사 키',
  `organization_secret` text COLLATE utf8mb4_general_ci NOT NULL COMMENT 'AI 고객사 비밀키',
  `system_user_key` varchar(255) COLLATE utf8mb4_general_ci NOT NULL COMMENT 'AI 시스템 사용자 키',
  `system_user_secret` text COLLATE utf8mb4_general_ci NOT NULL COMMENT 'AI 시스템 사용자 비밀키',
  PRIMARY KEY (`site_id`),
  KEY `ix_use_ai_assistant` (`use_ai_assistant`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='고객사 AI 기능 사용여부';