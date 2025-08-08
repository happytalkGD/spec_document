CREATE TABLE `temp_plan` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `site_id` bigint unsigned NOT NULL DEFAULT '0' COMMENT '사이트 번호',
  `manager_id` int unsigned NOT NULL DEFAULT '0' COMMENT '관리자번호',
  `service_type` char(1) NOT NULL DEFAULT '' COMMENT '서비스',
  `pay_method` char(1) NOT NULL DEFAULT '' COMMENT '결제방법',
  `account_count` int NOT NULL COMMENT '허용계정수',
  `account_type` char(1) NOT NULL DEFAULT '' COMMENT '계정액션타입 R예약필요 N일반 A계정추가',
  `reg_date` datetime NOT NULL COMMENT '등록일',
  `return_pay` int NOT NULL COMMENT '결제금액',
  PRIMARY KEY (`id`),
  KEY `site_id` (`site_id`)
) ENGINE=InnoDB AUTO_INCREMENT=68 DEFAULT CHARSET=utf8mb3 COMMENT='결제 임시테이블';