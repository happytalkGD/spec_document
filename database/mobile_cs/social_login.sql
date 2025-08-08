CREATE TABLE `social_login` (
  `id` int NOT NULL AUTO_INCREMENT,
  `social_uuid` varchar(100) NOT NULL COMMENT '소셜 로그인 고유 id',
  `social_provider` varchar(20) NOT NULL COMMENT '소셜 로그인 구분 값',
  `users_id` int DEFAULT NULL COMMENT '해피톡 사용자 ID',
  `name` varchar(60) DEFAULT NULL,
  `email` varchar(1000) NOT NULL,
  `phone_number` varchar(1000) NOT NULL,
  `created` datetime NOT NULL COMMENT '최초 연동 일시',
  `deleted` datetime DEFAULT NULL COMMENT '연동 해지 일시',
  `status` char(1) NOT NULL DEFAULT 'Y' COMMENT '소셜 연동 상태 (Y / N)',
  PRIMARY KEY (`id`),
  UNIQUE KEY `social_login_uk` (`social_uuid`,`social_provider`),
  KEY `email` (`email`),
  KEY `users_id` (`users_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3126 DEFAULT CHARSET=utf8mb3 COMMENT='소셜 로그인 연동 정보';