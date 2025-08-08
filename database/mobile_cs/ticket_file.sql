CREATE TABLE `ticket_file` (
  `id` int NOT NULL AUTO_INCREMENT,
  `ticket_id` bigint NOT NULL COMMENT '티켓 ID',
  `file_name` varchar(255) COLLATE utf8mb4_general_ci NOT NULL COMMENT '파일명',
  `origin_file_name` varchar(255) COLLATE utf8mb4_general_ci NOT NULL COMMENT '원본 파일명',
  `file_size` bigint unsigned NOT NULL COMMENT '파일 크기(바이트 단위)',
  `file_extension` varchar(8) COLLATE utf8mb4_general_ci NOT NULL COMMENT '파일 확장자',
  `media_type` varchar(85) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '파일 mimetype',
  `download_count` int NOT NULL DEFAULT '0' COMMENT '다운로드 횟수',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '생성 일시',
  `updated_at` datetime DEFAULT NULL COMMENT '수정 일시(마지막 다운로드)',
  `deleted_at` datetime DEFAULT NULL COMMENT '삭제 일시',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_ticket_id` (`ticket_id`) USING BTREE,
  KEY `idx_created_at` (`created_at`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=41 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='티켓 파일';