CREATE TABLE `user_apphash` (
  `key` varchar(100) COLLATE utf8mb3_bin NOT NULL DEFAULT '' COMMENT 'app hash',
  `user_id` int unsigned NOT NULL DEFAULT '0' COMMENT 'users 테이블 id',
  `site_id` bigint unsigned NOT NULL COMMENT 'site_id',
  `use_push` varchar(1) COLLATE utf8mb3_bin DEFAULT 'Y' COMMENT '푸시사용여부 Y:사용, N:미사용',
  `device_type` varchar(1) COLLATE utf8mb3_bin DEFAULT NULL COMMENT '디바이스타입 A:안드로이디, I:아이폰',
  `token` varchar(512) COLLATE utf8mb3_bin NOT NULL DEFAULT '' COMMENT '푸시토큰',
  `login_status` varchar(1) COLLATE utf8mb3_bin DEFAULT 'Y' COMMENT '로그인 여부 Y/N',
  `login_reg_datetime` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '마지막 로그인 시간',
  `logout_reg_datetime` datetime DEFAULT NULL COMMENT '마지막 로그아웃 시간',
  PRIMARY KEY (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='user app hash';