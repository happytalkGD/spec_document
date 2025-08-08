CREATE TABLE `awesomebot_time_setting` (
  `site_id` bigint NOT NULL,
  `ats_default` tinyint(1) DEFAULT '0' COMMENT '0 : 항시 챗봇 응대 , 1 : 일별 응대 설정',
  `ats_week_time` tinyint(1) DEFAULT '3' COMMENT '평일, 3: 항상 사용, 4: 미사용, 5: 근무시간 내, 6: 근무시간 외',
  `ats_week_btn_counselor` tinyint(1) DEFAULT '3' COMMENT '평일, 3: 항상 사용, 4: 미사용, 5: 근무시간 내, 6: 근무시간 외',
  `ats_saturday_time` tinyint(1) DEFAULT '3' COMMENT '토, 3: 항상 사용, 4: 미사용, 5: 근무시간 내, 6: 근무시간 외',
  `ats_saturday_btn_counselor` tinyint(1) DEFAULT '3' COMMENT '토, 3: 항상 사용, 4: 미사용, 5: 근무시간 내, 6: 근무시간 외',
  `ats_sunday_time` tinyint(1) DEFAULT '3' COMMENT '일, 3: 항상 사용, 4: 미사용, 5: 근무시간 내, 6: 근무시간 외',
  `ats_sunday_btn_counselor` tinyint(1) DEFAULT '3' COMMENT '일, 3: 항상 사용, 4: 미사용, 5: 근무시간 내, 6: 근무시간 외',
  `ats_reg_date` datetime DEFAULT NULL COMMENT '등록일',
  `ats_up_reg_date` datetime DEFAULT NULL COMMENT '수정일',
  PRIMARY KEY (`site_id`),
  KEY `ats_reg_date` (`ats_reg_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;