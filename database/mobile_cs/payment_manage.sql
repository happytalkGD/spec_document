CREATE TABLE `payment_manage` (
  `pm_id` int unsigned NOT NULL AUTO_INCREMENT,
  `ad_id` int NOT NULL COMMENT '관리자 아이디',
  `site_id` bigint NOT NULL COMMENT '사이트 아이디',
  `pm_claim` varchar(255) NOT NULL DEFAULT '' COMMENT '청구 내역',
  `pm_money` int DEFAULT '0' COMMENT '청구 금액',
  `pm_claim_date` date NOT NULL COMMENT '청구일',
  `pm_deposit_datetime` datetime DEFAULT NULL COMMENT '입금일',
  `pm_deposit_ad_id` int DEFAULT '0' COMMENT '입금 일 변경 아이디',
  `pm_reg_datetime` datetime NOT NULL COMMENT '등록일',
  `pm_status` char(1) DEFAULT 'N' COMMENT '상태 N : 입금 확인중 , Y : 완료',
  PRIMARY KEY (`pm_id`),
  KEY `ad_id` (`ad_id`),
  KEY `site_id` (`site_id`),
  KEY `pm_claim_date` (`pm_claim_date`),
  KEY `pm_deposit_datetime` (`pm_deposit_datetime`),
  KEY `pm_reg_datetime` (`pm_reg_datetime`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb3;