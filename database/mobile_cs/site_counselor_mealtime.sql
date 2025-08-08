CREATE TABLE `site_counselor_mealtime` (
  `site_id` bigint NOT NULL,
  `scm_status` char(1) DEFAULT '' COMMENT '상담원 식사시간 적용 ON : Y , OFF : N',
  `scm_group` char(1) DEFAULT '' COMMENT '식사시간 일괄적용 Y : 일괄 , N : 개별',
  `scm_start_time` time DEFAULT NULL COMMENT '시작시간',
  `scm_end_time` time DEFAULT NULL COMMENT '종료시간',
  `scm_message_status` char(1) DEFAULT 'Y' COMMENT '식사 시간 안내 메세지 ON : Y , OFF : N',
  `scm_message` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin COMMENT '식사 시간 안내 메세지',
  `scm_reg_datetime` datetime NOT NULL COMMENT '등록일',
  `scm_reg_updatetime` datetime NOT NULL COMMENT '수정일',
  PRIMARY KEY (`site_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;