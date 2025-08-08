CREATE TABLE `counselor_worksheet_backup` (
  `id` int unsigned NOT NULL COMMENT 'id',
  `site_id` bigint unsigned NOT NULL COMMENT 'site_id',
  `manager_id` int NOT NULL COMMENT '매니저 users_id',
  `counselor_id` int NOT NULL COMMENT '상담원 users_id',
  `status` char(1) NOT NULL DEFAULT '1' COMMENT '근무여부. 1 근무, 0 휴무',
  `work_date` date NOT NULL COMMENT '날짜',
  `not_work_time` varchar(5) NOT NULL DEFAULT '' COMMENT '10|16 형태. 휴무시간 시작|종료'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='상담원 근무여부 백업 테이블';