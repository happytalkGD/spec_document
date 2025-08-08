CREATE TABLE `counselor_mealtime` (
  `site_id` bigint NOT NULL COMMENT '관리자 ID',
  `counselor_id` int NOT NULL COMMENT '상담원 ID',
  `is_mealtime` tinyint(1) NOT NULL DEFAULT '1' COMMENT '식사시간 여부 1 = 개별설정, 0= 일괄 ',
  `active` tinyint(1) NOT NULL DEFAULT '1' COMMENT '1 = 상담, 0 = 식사가능',
  `start_time` time NOT NULL COMMENT '식사 시작 시간',
  `end_time` time NOT NULL COMMENT '식사 종료 시간',
  `reg_date` datetime NOT NULL COMMENT '등록일',
  `upd_date` datetime NOT NULL COMMENT '수정일',
  PRIMARY KEY (`site_id`,`counselor_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='상담원 식사시간 설정 테이블';