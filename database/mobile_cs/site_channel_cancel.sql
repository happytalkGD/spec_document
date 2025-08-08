CREATE TABLE `site_channel_cancel` (
  `scc_id` int unsigned NOT NULL AUTO_INCREMENT,
  `shr_type` smallint NOT NULL DEFAULT '2',
  `scr_type` char(4) NOT NULL DEFAULT 'main' COMMENT 'main : site_channel_relation , sub : site_channel_relation_sub',
  `site_id` bigint NOT NULL COMMENT 'site id',
  `shr_id` int NOT NULL COMMENT 'site_channel_relation , sub id',
  `shr_uuid` varchar(255) NOT NULL DEFAULT '',
  `sender_key` varchar(255) NOT NULL DEFAULT '',
  `users_id` bigint NOT NULL COMMENT 'users id',
  `scc_status` char(1) NOT NULL DEFAULT 'N' COMMENT 'Y : 해지 완료 , N : 해지 신청중 , C : 해지신청 취소',
  `scc_reg_datetime` datetime DEFAULT NULL COMMENT '신청일',
  `ad_id` int DEFAULT NULL COMMENT '처리자',
  `ad_comment` varchar(255) DEFAULT NULL COMMENT '취소 사유',
  `scc_cancel_datetime` datetime DEFAULT NULL COMMENT '처리일',
  `cancel_type` varchar(50) DEFAULT NULL COMMENT '취소유형',
  `cancel_name` varchar(50) DEFAULT NULL COMMENT '취소유형이름',
  `cancel_comment` text COMMENT '고객 취소 사유',
  PRIMARY KEY (`scc_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4762 DEFAULT CHARSET=utf8mb3;