CREATE TABLE `users_smurf_auth` (
  `site_id` bigint NOT NULL COMMENT '사이트 아이디',
  `ad_id` int NOT NULL COMMENT 'Smurf 관리자 아이디',
  `auth_key` varchar(255) DEFAULT NULL COMMENT '인증키',
  `edit_datetime` datetime DEFAULT NULL,
  PRIMARY KEY (`site_id`,`ad_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;