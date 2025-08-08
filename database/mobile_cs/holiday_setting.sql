CREATE TABLE `holiday_setting` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT 'id',
  `manager_setting_id` int NOT NULL COMMENT 'manager_setting id',
  `memo` varchar(255) NOT NULL,
  `date` date NOT NULL COMMENT '휴일 2014-01-01 형태',
  `holiday_work_yn` char(1) NOT NULL DEFAULT 'N' COMMENT '휴일근무 여부, Y:근무, N:미근무',
  `holiday_work_time` varchar(11) NOT NULL DEFAULT '00:00|00:00' COMMENT '휴일근무 시간,  시작시간|종료시간',
  `holiday_next_day` tinyint NOT NULL DEFAULT '0' COMMENT '익일근무 여부, 0:당일, 1:익일',
  PRIMARY KEY (`id`),
  KEY `manager_setting_id` (`manager_setting_id`),
  KEY `date` (`date`),
  KEY `holiday_work_yn` (`holiday_work_yn`)
) ENGINE=InnoDB AUTO_INCREMENT=31758 DEFAULT CHARSET=utf8mb3 COMMENT='site별로 지정한 개별 휴일';