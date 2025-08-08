CREATE TABLE `chat_list_idx` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `site_id` bigint unsigned NOT NULL COMMENT '사이트id',
  `key` varchar(45) NOT NULL DEFAULT '' COMMENT 'key',
  `value` varchar(255) NOT NULL DEFAULT '' COMMENT 'value',
  `chat_list_id` char(30) NOT NULL DEFAULT '' COMMENT '방번호',
  `t_users_id` int NOT NULL COMMENT '고객id',
  PRIMARY KEY (`id`),
  KEY `idx_key_value` (`site_id`,`key`,`value`),
  KEY `idx_chat_list_id` (`chat_list_id`),
  KEY `idx_t_users_id` (`t_users_id`)
) ENGINE=InnoDB AUTO_INCREMENT=64066238 DEFAULT CHARSET=utf8mb3 COMMENT='채팅방 파라미터 인덱스';