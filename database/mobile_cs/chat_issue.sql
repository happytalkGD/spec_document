CREATE TABLE `chat_issue` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `site_id` bigint unsigned NOT NULL,
  `site_name` varchar(100) COLLATE utf8mb4_general_ci NOT NULL DEFAULT '',
  `chat_list_id` char(30) COLLATE utf8mb4_general_ci NOT NULL DEFAULT '',
  `user_type` char(1) COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'H' COMMENT 'H상담원, B상담원봇, C고객',
  `contents_type` varchar(15) COLLATE utf8mb4_general_ci DEFAULT 'text' COMMENT '컨텐츠타입 image, text',
  `send_date` datetime DEFAULT NULL COMMENT '보낸 일시',
  `chat_id` bigint NOT NULL COMMENT '채팅 id',
  `email` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '이메일',
  `phone` varchar(30) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '전화번호',
  `auth_code` varchar(30) COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '인증번호',
  `issue_list` varchar(100) COLLATE utf8mb4_general_ci NOT NULL DEFAULT '',
  PRIMARY KEY (`id`),
  KEY `chat_issue_auth_code_index` (`auth_code`)
) ENGINE=InnoDB AUTO_INCREMENT=3010 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='유출 정보 조회';