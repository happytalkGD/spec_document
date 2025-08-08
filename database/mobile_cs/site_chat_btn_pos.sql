CREATE TABLE `site_chat_btn_pos` (
  `id` int NOT NULL AUTO_INCREMENT,
  `site_id` bigint NOT NULL,
  `partner_id` tinyint(1) DEFAULT '0' COMMENT '1 : 해피톡 , 2 : cafe24',
  `shops_no` tinyint DEFAULT NULL COMMENT '쇼핑몰 번호',
  `shops_name` varchar(100) DEFAULT NULL COMMENT '쇼핑몰 명',
  `yid` varchar(100) DEFAULT NULL COMMENT '카카오톡 엘로우 아이디',
  `scr_type` char(4) DEFAULT 'main' COMMENT '엘로우 아이디 연동테이블 main : site_channel_relation , sub : site_channel_relation_sub',
  `scr_id` int DEFAULT '0' COMMENT '엘로우 아이디 id',
  `script_name` varchar(255) DEFAULT NULL COMMENT '암호화된 스크립트명',
  `script_no` varchar(100) DEFAULT NULL COMMENT '파트너사 스크립트 번호',
  `reg_date` datetime DEFAULT NULL COMMENT '생성일',
  `reg_update` datetime DEFAULT NULL COMMENT '수정일',
  PRIMARY KEY (`id`),
  UNIQUE KEY `script_name` (`script_name`),
  UNIQUE KEY `scr_type` (`scr_type`,`scr_id`),
  KEY `site_id` (`site_id`)
) ENGINE=InnoDB AUTO_INCREMENT=341 DEFAULT CHARSET=utf8mb3;