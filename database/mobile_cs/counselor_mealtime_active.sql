CREATE TABLE `counselor_mealtime_active` (
  `site_id` bigint NOT NULL COMMENT '관리자 ID',
  `counselor_id` int NOT NULL COMMENT '상담원 ID',
  `active` tinyint(1) DEFAULT '0' COMMENT '1 = 상담, 0 = 식사중',
  `reg_date` date NOT NULL COMMENT '등록일',
  PRIMARY KEY (`counselor_id`),
  UNIQUE KEY `counselor_id` (`counselor_id`,`reg_date`),
  KEY `site_id` (`site_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='상담원 식사시간 설정 테이블';