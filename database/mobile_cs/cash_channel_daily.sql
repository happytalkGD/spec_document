CREATE TABLE `cash_channel_daily` (
  `site_id` bigint unsigned NOT NULL COMMENT '사이트 번호',
  `customer_id` int NOT NULL COMMENT '고객 아이디',
  `pay_date` date NOT NULL COMMENT '차감일',
  `channel` char(1) NOT NULL DEFAULT '0' COMMENT '채널 1: 네이버, 2: 카카오',
  `chat_list_id` char(30) DEFAULT NULL COMMENT '채팅방 id',
  `shr_uuid` varchar(255) DEFAULT NULL COMMENT 'REF channel.ch_id',
  `reg_datetime` datetime DEFAULT NULL COMMENT '등록일시',
  `upd_datetime` datetime DEFAULT NULL COMMENT '최종 업데이트',
  PRIMARY KEY (`site_id`,`customer_id`,`pay_date`,`channel`),
  KEY `idx_site_id` (`site_id`),
  KEY `idx_chat_list_id` (`chat_list_id`),
  KEY `idx_reg_date` (`reg_datetime`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='채널 과금 - 데일리 내역';