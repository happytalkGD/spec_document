CREATE TABLE `manager_setting_extra` (
  `site_id` bigint NOT NULL,
  `manager_id` int NOT NULL COMMENT '매니저 아이디',
  `key` varchar(50) NOT NULL COMMENT '설정키값',
  `name` varchar(100) DEFAULT NULL COMMENT '설정이름 - 필수 아님',
  `value` text COMMENT '데이터 값',
  `on_off` char(1) DEFAULT 'N' COMMENT '사용유무',
  `reg_datetime` datetime DEFAULT NULL COMMENT '등록시간',
  `edit_datetime` datetime DEFAULT NULL COMMENT '업데이트 시간',
  PRIMARY KEY (`site_id`,`manager_id`,`key`),
  KEY `idx_site_id` (`site_id`,`key`),
  KEY `idx_site_id_on_off` (`site_id`,`key`,`on_off`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='manager_setting 의 설정';