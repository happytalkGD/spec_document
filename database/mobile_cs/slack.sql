CREATE TABLE `slack` (
  `site_id` bigint unsigned NOT NULL COMMENT '고객사 아이디 ',
  `users_id` varchar(50) NOT NULL DEFAULT '' COMMENT '사용자 아이디 ',
  `channel_id` varchar(20) NOT NULL COMMENT '채널 아이디',
  `channel_name` varchar(255) NOT NULL COMMENT '채널 이름',
  `updated` datetime DEFAULT NULL,
  `last_send_room_id` char(30) DEFAULT NULL COMMENT '수집된 마지막 상담원 ID',
  `last_send_room_microtime` datetime(6) DEFAULT NULL COMMENT '수집된 마지막 상담원 변경 시간',
  PRIMARY KEY (`site_id`,`users_id`),
  KEY `last_send_room_microtime` (`last_send_room_microtime`),
  KEY `updated` (`updated`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='슬랙 연동 정보';