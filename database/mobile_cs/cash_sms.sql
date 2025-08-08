CREATE TABLE `cash_sms` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT COMMENT 'sms 과금 내역 번호',
  `site_id` bigint unsigned NOT NULL COMMENT '사이트 번호',
  `phone` varchar(1000) DEFAULT NULL COMMENT '수신번호',
  `uuid` varchar(80) DEFAULT NULL COMMENT '고객 uuid',
  `content` varchar(50) DEFAULT NULL COMMENT '사용 내역',
  `pay_type` char(1) DEFAULT NULL COMMENT '차감형태 1: 톡캐시(선불) 2: 톡캐시(후불)',
  `cash` bigint NOT NULL DEFAULT '0' COMMENT '톡캐시 차감금액',
  `status` char(1) DEFAULT 'W' COMMENT '상태(S: 완료, F: 실패)',
  `reg_date` datetime DEFAULT NULL COMMENT '기록일시',
  PRIMARY KEY (`id`),
  KEY `site_id` (`site_id`),
  KEY `reg_date` (`reg_date`),
  KEY `status` (`status`),
  KEY `phone` (`phone`),
  KEY `uuid` (`uuid`),
  KEY `cash_sms_site_id_reg_date` (`site_id`,`reg_date`)
) ENGINE=InnoDB AUTO_INCREMENT=732711 DEFAULT CHARSET=utf8mb3 COMMENT='sms 과금 내역';