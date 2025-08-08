CREATE TABLE `webhook_channel_relation` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `webhook_site_id` bigint NOT NULL COMMENT 'webhook_site id',
  `channel_type` tinyint NOT NULL DEFAULT '2' COMMENT '0 : 해피톡 , 1 : 네이버 , 2 : 카카오톡 , 3 : 페이스북 , 4 : E-MAIL , 5 : SMS',
  `channel_name` varchar(50) NOT NULL DEFAULT '' COMMENT '채널 아이디',
  `channel_key` varchar(255) DEFAULT NULL COMMENT '채널 키',
  `channel_status` tinyint NOT NULL DEFAULT '1' COMMENT '채널 상태 1 : 활성 , 0 : 비활성',
  `receive_domain` varchar(255) NOT NULL DEFAULT '' COMMENT '수신 받을 도메인',
  `ad_id` int DEFAULT '0' COMMENT '등록 관리자',
  `reg_date` datetime DEFAULT NULL COMMENT '등록일',
  `ad_reg_date` datetime DEFAULT NULL COMMENT '관리자 최종 수정일',
  `company_name` varchar(100) NOT NULL DEFAULT '' COMMENT '회사명',
  `company_number` varchar(100) NOT NULL DEFAULT '' COMMENT '사업자 번호',
  PRIMARY KEY (`id`),
  UNIQUE KEY `webhook_site_id_2` (`webhook_site_id`,`channel_type`,`channel_name`),
  KEY `webhook_site_id` (`webhook_site_id`),
  KEY `webhook_site_id_3` (`webhook_site_id`,`channel_type`)
) ENGINE=InnoDB AUTO_INCREMENT=52 DEFAULT CHARSET=utf8mb3;