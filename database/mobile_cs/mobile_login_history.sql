CREATE TABLE `mobile_login_history` (
  `id` int NOT NULL AUTO_INCREMENT,
  `site_id` bigint NOT NULL COMMENT '사이트 ID',
  `user_id` int NOT NULL COMMENT '상담원 계정 ID',
  `login_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '로그인 일시',
  `life_time` int NOT NULL COMMENT '세션 유지시간',
  `login_ip` varchar(16) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '로그인 IP',
  PRIMARY KEY (`id`),
  UNIQUE KEY `mobile_login_history_uk` (`site_id`,`user_id`),
  KEY `mobile_login_history_login_at_index` (`login_at`)
) ENGINE=InnoDB AUTO_INCREMENT=37803 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='모바일 로그인 히스토리';