CREATE TABLE `tk_foreign_service` (
  `site_id` bigint NOT NULL,
  `foreign_site_id` varchar(50) NOT NULL COMMENT '연동 site_id',
  `foreign_user_id` varchar(100) DEFAULT NULL COMMENT '연동 로그인ID',
  `foreign_site_name` varchar(100) DEFAULT NULL COMMENT '연동 고객사명',
  `service_code` varchar(50) NOT NULL DEFAULT 'happytalk' COMMENT 'code 명 = 연동 회사명',
  `is_connect` tinyint NOT NULL DEFAULT '-1' COMMENT '연동미신청: -1 , 연동신청 : 0 , 연동완료 1',
  `access_token` text COMMENT '인증토큰',
  `refresh_token` text,
  `expires_at` datetime DEFAULT NULL,
  `reg_datetime` datetime NOT NULL COMMENT '등록일시',
  `upd_datetime` datetime NOT NULL COMMENT '수정일시',
  PRIMARY KEY (`site_id`,`foreign_site_id`),
  KEY `service_code` (`service_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='서비스 연동정보';