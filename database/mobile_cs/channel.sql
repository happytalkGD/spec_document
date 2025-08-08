CREATE TABLE `channel` (
  `ch_id` int unsigned NOT NULL AUTO_INCREMENT,
  `ch_type` char(3) DEFAULT '1' COMMENT '1 카카오 2 네이버 3 페이스북 4 이메일 5 sms',
  `ch_status` char(1) DEFAULT 'Y',
  `ch_billing_type` char(1) DEFAULT 'N' COMMENT 'N : 과금안함 , Y : 과금',
  `ch_billing_cash` int DEFAULT '100' COMMENT '과금 캐시',
  `ch_blilling_cash_least` int DEFAULT '1000' COMMENT '최소 금액',
  `ch_blilling_cash_warning` int DEFAULT '5000' COMMENT '경고 금액',
  `ch_free_cnt` int DEFAULT '10000' COMMENT '무료건수',
  `ch_datetime` datetime DEFAULT NULL,
  PRIMARY KEY (`ch_id`),
  KEY `ch_type` (`ch_type`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb3;