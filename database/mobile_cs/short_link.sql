CREATE TABLE `short_link` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT 'id',
  `type` varchar(15) NOT NULL COMMENT 'short link 종류 (chat_room: 채팅방)',
  `url` varchar(32) NOT NULL COMMENT 'short link',
  `org_url` varchar(255) DEFAULT NULL,
  `site_id` bigint DEFAULT NULL COMMENT '사이트 id',
  `chat_list_id` char(30) DEFAULT NULL COMMENT '채팅방 id',
  `creator_id` int NOT NULL DEFAULT '0' COMMENT 'short link 생성자 id (0: 시스템, n: login.users.id)',
  `chat_id` bigint DEFAULT NULL COMMENT '채팅 id',
  `reg_date` datetime NOT NULL COMMENT '등록일시',
  `expire_date` datetime DEFAULT NULL COMMENT '만료일시',
  `extra_data` text COMMENT '추가 정보(json)',
  PRIMARY KEY (`id`),
  KEY `url` (`url`),
  KEY `site_id` (`site_id`),
  KEY `chat_list_id` (`chat_list_id`),
  KEY `chat_id` (`chat_id`),
  KEY `org_url` (`org_url`)
) ENGINE=InnoDB AUTO_INCREMENT=272790 DEFAULT CHARSET=utf8mb3;