CREATE TABLE `tk_foreign_counselor_auth_key` (
  `user_id` int NOT NULL COMMENT '로그인 유저 코드',
  `site_id` bigint NOT NULL COMMENT '사이트 아이디',
  `login_id` varchar(45) NOT NULL COMMENT '로그인 아이디',
  `service_code` varchar(45) NOT NULL COMMENT '서비스 코드 : sejong',
  `access_token` varchar(100) DEFAULT NULL COMMENT '인증토큰',
  `refresh_token` varchar(100) DEFAULT NULL COMMENT '리플레쉬 토큰 : 현재 사용안됨',
  `expires_at` datetime DEFAULT NULL COMMENT '만료시간',
  `refresh_expires_at` datetime DEFAULT NULL COMMENT '리플레시 토큰 만료시간 : 현재 사용안됨',
  `scope` text COMMENT '권한 : LOGIN 로그인, ALL 전체',
  `reg_datetime` datetime NOT NULL COMMENT '등록일시',
  `upd_datetime` datetime NOT NULL COMMENT '수정일시',
  `force_ip_address` text COMMENT '사용 아이피 주소',
  PRIMARY KEY (`user_id`,`login_id`),
  KEY `idx_access_token` (`access_token`,`service_code`,`expires_at`),
  KEY `idx_refresh_token` (`refresh_token`,`service_code`,`refresh_expires_at`),
  KEY `idx_site_id` (`site_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='서비스 연동 매니저, 상담원정보';