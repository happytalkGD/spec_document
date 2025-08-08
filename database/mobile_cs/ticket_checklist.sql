CREATE TABLE `ticket_checklist` (
  `id` int NOT NULL AUTO_INCREMENT,
  `ticket_id` bigint NOT NULL COMMENT '티켓 ID',
  `content` varchar(255) COLLATE utf8mb4_bin DEFAULT NULL COMMENT '내용',
  `is_solve` tinyint(1) DEFAULT NULL COMMENT '완료 여부(0: 미완료, 1: 완료)',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '생성 일시',
  `updated_at` datetime DEFAULT NULL COMMENT '수정 일시',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_ticket_id` (`ticket_id`) USING BTREE,
  KEY `idx_is_solve` (`is_solve`) USING BTREE,
  KEY `idx_created_at` (`created_at`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=788 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin COMMENT='티켓 체크리스트';