CREATE TABLE `cash_history` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `site_id` bigint unsigned NOT NULL COMMENT '사이트 번호',
  `type` char(2) NOT NULL DEFAULT '' COMMENT '캐시 형태 CA: 결제(카드)충전, BA: 결제(무통장)충전, FA: 무료충전, MU: 월비용차감, SU: 상품비용차감, AU: 계정비용차감, CU: 대화방비용차감, FU: 임의 차감, RU: 환불비용차감',
  `sign` char(1) NOT NULL DEFAULT '' COMMENT '캐시 부호(P: 충전, M: 차감)',
  `cash` int NOT NULL DEFAULT '0' COMMENT '충전 또는 차감 캐시',
  `content` varchar(100) DEFAULT '' COMMENT '내역 정보',
  `ad_id` int DEFAULT NULL COMMENT '처리자(null은 시스템)',
  `reason` varchar(200) DEFAULT '' COMMENT '임의 충전 사유(admin에서만 사용하는 값)',
  `cash_orders_id` int DEFAULT NULL COMMENT '충전 요청 내역(cash_orders) id',
  `reg_date` datetime NOT NULL COMMENT '충전 또는 차감일',
  PRIMARY KEY (`id`),
  KEY `sign` (`sign`),
  KEY `site_id` (`site_id`),
  KEY `reg_date` (`reg_date`),
  KEY `idx_site_id_cash_orders_id` (`site_id`,`cash_orders_id`),
  KEY `idx_sign_type_reg_date` (`sign`,`type`,`reg_date`),
  KEY `idx_sign_type_site_id_reg_date` (`sign`,`type`,`site_id`,`reg_date`)
) ENGINE=InnoDB AUTO_INCREMENT=13310297 DEFAULT CHARSET=utf8mb3 COMMENT='톡캐시 사용내역(충전,차감)';