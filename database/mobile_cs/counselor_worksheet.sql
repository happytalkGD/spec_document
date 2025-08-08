CREATE TABLE `counselor_worksheet` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT 'id',
  `site_id` bigint unsigned NOT NULL COMMENT 'site_id',
  `manager_id` int NOT NULL COMMENT '매니저 users_id',
  `counselor_id` int NOT NULL COMMENT '상담원 users_id',
  `status` char(1) NOT NULL DEFAULT '1' COMMENT '근무여부. 1 근무, 0 휴무',
  `work_date` date NOT NULL COMMENT '날짜',
  `not_work_time` varchar(5) NOT NULL DEFAULT '' COMMENT '10|16 형태. 휴무시간 시작|종료',
  PRIMARY KEY (`id`),
  UNIQUE KEY `site_id_manager_id_counselor_id_work_date` (`site_id`,`counselor_id`,`manager_id`,`work_date`),
  KEY `index_manager_id` (`manager_id`),
  KEY `index_counselor_id` (`counselor_id`),
  KEY `index_site_id` (`site_id`),
  KEY `index_site_id_work_date` (`site_id`,`work_date`)
) ENGINE=InnoDB AUTO_INCREMENT=77674720 DEFAULT CHARSET=utf8mb3 COMMENT='상담원 근무여부 테이블';