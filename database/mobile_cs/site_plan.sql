CREATE TABLE `site_plan` (
  `site_id` bigint unsigned NOT NULL COMMENT '사이트 번호',
  `plan_date` char(7) NOT NULL COMMENT '예약 년월(2016-08)',
  `plan_type` char(2) NOT NULL COMMENT '예약 종류(ST: service_type, AC: account_count)',
  `plan_value` varchar(5) DEFAULT NULL COMMENT '예약 값',
  `status` char(1) NOT NULL DEFAULT 'W' COMMENT '변경상태(W:대기, C:취소, S: 성공, F: 실패)',
  `status_date` datetime DEFAULT NULL COMMENT '주문상태 변경 일시',
  `reg_date` datetime DEFAULT NULL COMMENT '대기(W) 일시',
  `cancel_date` datetime DEFAULT NULL COMMENT '취소(C) 일시',
  `success_date` datetime DEFAULT NULL COMMENT '성공(S) 일시',
  `fail_date` datetime DEFAULT NULL COMMENT '실패(F) 일시',
  PRIMARY KEY (`plan_date`,`site_id`,`plan_type`),
  KEY `site_id` (`site_id`),
  KEY `status` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='서비스 상품 변경 예약';