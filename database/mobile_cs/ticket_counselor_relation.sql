CREATE TABLE `ticket_counselor_relation` (
  `id` int NOT NULL AUTO_INCREMENT,
  `ticket_id` bigint NOT NULL COMMENT '티켓 ID',
  `site_id` bigint unsigned NOT NULL COMMENT '사이트 ID',
  `relation_type` tinyint NOT NULL COMMENT '담당자 역할 (0: 주 담당자, 1: 연관 담당자)',
  `counselor_id` int NOT NULL COMMENT '상담사 ID',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '생성 일시',
  `updated_at` datetime DEFAULT NULL COMMENT '수정 일시',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_ticket_id` (`ticket_id`) USING BTREE,
  KEY `idx_site_id` (`site_id`) USING BTREE,
  KEY `idx_created_at` (`created_at`) USING BTREE,
  KEY `idx_site_counselor_id` (`site_id`,`counselor_id`) USING BTREE,
  KEY `idx_counselor_id_relation_type_ticket_id` (`counselor_id`,`relation_type`,`ticket_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=2473 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='티켓 담당자';