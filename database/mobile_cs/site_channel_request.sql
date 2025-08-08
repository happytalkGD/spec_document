CREATE TABLE `site_channel_request` (
  `scr_id` int unsigned NOT NULL AUTO_INCREMENT,
  `site_id` bigint NOT NULL COMMENT '사이트 아이디',
  `shr_type` smallint NOT NULL DEFAULT '2' COMMENT '1: 네이버 , 2: 카카오톡 , 3:페이스북',
  `shr_uuid` varchar(255) NOT NULL DEFAULT '' COMMENT '연동 키',
  `sender_key` varchar(255) DEFAULT '',
  `scr_status` char(1) NOT NULL DEFAULT 'N' COMMENT 'N : 신청중 , Y : 신청완료',
  `users_id` int NOT NULL COMMENT '신청인 아이디',
  `ad_id` int DEFAULT NULL,
  `ad_comment` varchar(255) DEFAULT NULL COMMENT '관리자 코멘트',
  `scr_reg_datetime` datetime NOT NULL COMMENT '신청 일',
  `scr_relation_datetime` datetime DEFAULT NULL COMMENT '승인 일',
  PRIMARY KEY (`scr_id`),
  KEY `site_id` (`site_id`),
  KEY `shr_type` (`shr_type`)
) ENGINE=InnoDB AUTO_INCREMENT=10121 DEFAULT CHARSET=utf8mb3;