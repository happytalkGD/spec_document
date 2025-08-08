CREATE TABLE `chat_config` (
  `site_id` bigint unsigned NOT NULL,
  `general` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci,
  `partner_id` int NOT NULL COMMENT 'site_partner.id relation',
  `partner_match_mall_id` varchar(20) NOT NULL DEFAULT '0' COMMENT '파트너사 매칭된 몰 정보',
  PRIMARY KEY (`site_id`,`partner_id`,`partner_match_mall_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='채팅창 설정 정보';