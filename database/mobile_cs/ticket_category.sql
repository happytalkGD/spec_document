CREATE TABLE `ticket_category` (
  `id` int NOT NULL AUTO_INCREMENT,
  `site_id` bigint unsigned NOT NULL COMMENT '사이트 ID',
  `name` varchar(100) COLLATE utf8mb4_bin NOT NULL COMMENT '티켓 분류명',
  `color` varchar(25) COLLATE utf8mb4_bin NOT NULL COMMENT '티켓 분류 색상',
  `sort_order` tinyint NOT NULL COMMENT '티켓 분류 순서',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '생성 일시',
  `updated_at` datetime DEFAULT NULL COMMENT '수정 일시',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_site_id` (`site_id`) USING BTREE,
  KEY `idx_order` (`sort_order`) USING BTREE,
  KEY `idx_created_at` (`created_at`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=993 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin COMMENT='티켓 분류';