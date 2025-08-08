CREATE TABLE `counselor_report` (
  `id` int NOT NULL AUTO_INCREMENT,
  `site_id` bigint unsigned NOT NULL,
  `manager_id` int unsigned NOT NULL,
  `counselor_id` int unsigned NOT NULL,
  `count` int unsigned NOT NULL DEFAULT '0' COMMENT '상담건수',
  `end_time` int unsigned NOT NULL DEFAULT '0' COMMENT '완료시간',
  `receipt` int unsigned NOT NULL DEFAULT '0' COMMENT '상담대기',
  `end` int unsigned NOT NULL DEFAULT '0' COMMENT '상담완료',
  `auto` int unsigned NOT NULL DEFAULT '0' COMMENT '자동상담',
  `level` int unsigned NOT NULL DEFAULT '0' COMMENT '레벨',
  `ymd` int unsigned NOT NULL DEFAULT '0' COMMENT '141105',
  `time` char(2) NOT NULL DEFAULT '0' COMMENT '00-23',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='상담원별 일자, 시간 리포트';