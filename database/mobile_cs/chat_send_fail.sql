CREATE TABLE `chat_send_fail` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `msg_id` varchar(50) NOT NULL,
  `channel_type` char(1) NOT NULL DEFAULT '1' COMMENT '''해피톡0,카카오1,네이버2,라인3''',
  `error_code` varchar(45) NOT NULL,
  `error_msg` varchar(255) DEFAULT '' COMMENT '에러메시지',
  `error_msg_conv` varchar(255) DEFAULT '' COMMENT '에러메시지 한글변환',
  `reg_datetime` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_chat_id` (`msg_id`),
  KEY `idx_chat_id_type` (`msg_id`,`channel_type`)
) ENGINE=InnoDB AUTO_INCREMENT=376299 DEFAULT CHARSET=utf8mb3;