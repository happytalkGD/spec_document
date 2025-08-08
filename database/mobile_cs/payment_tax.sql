CREATE TABLE `payment_tax` (
  `pt_id` int unsigned NOT NULL AUTO_INCREMENT,
  `pm_id` int NOT NULL COMMENT 'payment_manage id',
  `ad_id` int DEFAULT NULL COMMENT '관리자 ',
  `pt_status` char(1) DEFAULT 'N' COMMENT '세금 계산서 발행',
  `pt_print_datetime` datetime DEFAULT NULL COMMENT '세금 계산서 발행 일',
  `pt_reg_datetime` datetime DEFAULT NULL,
  PRIMARY KEY (`pt_id`),
  KEY `pm_id` (`pm_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb3;