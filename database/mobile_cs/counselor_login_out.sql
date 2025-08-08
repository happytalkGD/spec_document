CREATE TABLE `counselor_login_out` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `site_id` bigint NOT NULL COMMENT 'site id',
  `counselor_id` int NOT NULL COMMENT 'users id',
  `login_reg_datetime` datetime DEFAULT NULL COMMENT 'login date',
  `logout_reg_datetime` datetime DEFAULT NULL COMMENT 'logout date',
  `status` char(1) DEFAULT 'Y' COMMENT 'Y : 로그인 , N : 로그아웃',
  PRIMARY KEY (`id`),
  UNIQUE KEY `ux_counselor` (`counselor_id`),
  KEY `idx_login_datetime` (`login_reg_datetime`),
  KEY `idx_logout_datetime` (`logout_reg_datetime`),
  KEY `idx_counselor_status` (`counselor_id`,`status`)
) ENGINE=InnoDB AUTO_INCREMENT=9127186 DEFAULT CHARSET=utf8mb3;