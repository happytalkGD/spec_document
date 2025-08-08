CREATE TABLE `login_fail_logs` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `login_id` varchar(100) NOT NULL COMMENT '로그인 아이디',
  `ip_address` varchar(45) NOT NULL COMMENT '로그인 IP',
  `fail_count` tinyint(1) NOT NULL DEFAULT '1' COMMENT '로그인 실패 횟수',
  `fail_date` datetime NOT NULL COMMENT '실패날짜',
  PRIMARY KEY (`id`),
  UNIQUE KEY `index_id_ip` (`login_id`,`ip_address`)
) ENGINE=InnoDB AUTO_INCREMENT=499983 DEFAULT CHARSET=utf8mb3 COMMENT='로그인 실패 로그';