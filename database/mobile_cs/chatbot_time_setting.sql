CREATE TABLE `chatbot_time_setting` (
  `site_id` bigint NOT NULL,
  `cts_default` tinyint(1) DEFAULT '0' COMMENT '0 : 항시 챗봇 응대 , 1 : 일별 응대 설정',
  `cts_week_time` tinyint(1) DEFAULT '0' COMMENT '주중 , 0 : 24시간 챗봇 응대 , 1 : 근무시간 외 챗봇 응대  , 2 : 근무시간 내 챗봇 응대',
  `cts_week_btn_counselor` tinyint(1) DEFAULT '1' COMMENT '주중 , 1 : 상담원 연결 버튼 on , 0 :   상담원 연결 버튼 off',
  `cts_saturday_time` tinyint(1) DEFAULT '0' COMMENT '토 , 0 : 24시간 챗봇 응대 , 1 : 근무시간 외 챗봇 응대 , 2 : 근무시간 내 챗봇 응대',
  `cts_saturday_btn_counselor` tinyint(1) DEFAULT '1' COMMENT '토 , 1 : 상담원 연결 버튼 on , 0 :   상담원 연결 버튼 off',
  `cts_sunday_time` tinyint(1) DEFAULT '0' COMMENT '일 , 0 : 24시간 챗봇 응대 , 1 : 근무시간 외 챗봇 응대 , 2 : 근무시간 내 챗봇 응대',
  `cts_sunday_btn_counselor` tinyint(1) DEFAULT '1' COMMENT '일 , 1 : 상담원 연결 버튼 on , 0 :   상담원 연결 버튼 off',
  `cts_reg_date` datetime DEFAULT NULL COMMENT '등록일',
  `cts_up_reg_date` datetime DEFAULT NULL COMMENT '수정일',
  PRIMARY KEY (`site_id`),
  KEY `cts_reg_date` (`cts_reg_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;