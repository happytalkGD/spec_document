CREATE TABLE `split_customer` (
  `site_id` bigint unsigned NOT NULL COMMENT '사이트번호',
  `users_id` int NOT NULL COMMENT '고객 아이디',
  `uuid` varchar(80) DEFAULT NULL COMMENT 'uuid',
  `binary_users_id` int DEFAULT NULL COMMENT '분리한 고객 아이디',
  `binary_uuid` varchar(80) DEFAULT NULL COMMENT '분리한 uuid',
  `chat_request_id` int DEFAULT NULL COMMENT '방생성 요청 id',
  `chat_list_id` char(30) NOT NULL DEFAULT '' COMMENT '대화방 id',
  `reg_date` datetime DEFAULT NULL COMMENT '상담 요청 일시',
  `out_api` tinyint DEFAULT NULL COMMENT '채널',
  `postback` varchar(1024) DEFAULT NULL COMMENT 'postback URL',
  PRIMARY KEY (`site_id`,`chat_list_id`),
  UNIQUE KEY `chat_list_id` (`chat_list_id`),
  UNIQUE KEY `chat_request_id_2` (`chat_request_id`),
  KEY `site_id` (`site_id`),
  KEY `users_id` (`users_id`),
  KEY `room_id` (`chat_list_id`),
  KEY `chat_request_id` (`chat_request_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='uuid 분리 작업을 위한 테이블';