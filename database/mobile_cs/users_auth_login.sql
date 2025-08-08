CREATE TABLE `users_auth_login` (
  `site_id` bigint NOT NULL COMMENT '사이트 아이디',
  `users_id` int NOT NULL COMMENT '사용자 아이디',
  `auth_type` char(2) NOT NULL DEFAULT '' COMMENT '인증타입',
  `auth_key` varchar(255) DEFAULT NULL COMMENT '인증키',
  `expire_datetime` datetime DEFAULT NULL COMMENT '인증만료시간',
  PRIMARY KEY (`site_id`,`users_id`,`auth_type`),
  KEY `idx_expire_datetime` (`expire_datetime`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;