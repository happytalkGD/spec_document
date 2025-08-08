CREATE TABLE `ticket_statistics` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT COMMENT 'PK',
  `site_id` bigint unsigned NOT NULL COMMENT '사이트 ID',
  `statistics_date` date NOT NULL COMMENT '통계 기준 날짜 yyyy-mm-dd',
  `statistics_type` varchar(50) COLLATE utf8mb4_general_ci NOT NULL COMMENT '통계 이벤트',
  `statistics_count` int NOT NULL DEFAULT '0' COMMENT '이벤트 횟수',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '생성 일시',
  `updated_at` datetime DEFAULT NULL COMMENT '수정 일시',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `uq_site_date_type` (`site_id`,`statistics_date`,`statistics_type`) USING BTREE,
  KEY `idx_site_id` (`site_id`) USING BTREE,
  KEY `idx_created_at` (`created_at`) USING BTREE,
  KEY `date` (`statistics_date`) USING BTREE,
  KEY `type` (`statistics_type`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=13484 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='티켓 통계';