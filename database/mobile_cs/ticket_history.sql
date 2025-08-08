CREATE TABLE `ticket_history` (
  `id` int NOT NULL AUTO_INCREMENT,
  `ticket_id` bigint NOT NULL COMMENT '티켓 ID',
  `site_id` bigint unsigned NOT NULL COMMENT '사이트 ID',
  `action` enum('INSERT','UPDATE','DELETE') COLLATE utf8mb4_general_ci NOT NULL COMMENT '동작 유형 (INSERT: 추가, UPDATE: 수정, DELETE: 삭제)',
  `type` varchar(20) COLLATE utf8mb4_general_ci NOT NULL COMMENT '변경 타입',
  `message` text COLLATE utf8mb4_general_ci COMMENT '메시지',
  `system` tinyint(1) NOT NULL DEFAULT '1' COMMENT '시스템(0: 자동, 1: 수동)',
  `reg_user_name` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '등록한 사용자 이름',
  `new_counselor_id` int DEFAULT NULL COMMENT '상담사 변경 시 새 상담사 ID',
  `old_counselor_id` int DEFAULT NULL COMMENT '상담사 변경 시 이전 상담사 ID',
  `counselor_relation_type` tinyint DEFAULT NULL COMMENT '상담사 변경 시 담당자 역할 (0: 주 담당자, 1: 연관 담당자)',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '등록 일시',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_created_at` (`created_at`) USING BTREE,
  KEY `idx_ticket_id_id` (`ticket_id`,`id`) USING BTREE,
  KEY `idx_ticket_id_type_relation_type_created_at` (`ticket_id`,`type`,`counselor_relation_type`,`created_at`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=21091 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='티켓 히스토리';