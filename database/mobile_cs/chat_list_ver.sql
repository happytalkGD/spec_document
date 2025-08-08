CREATE TABLE `chat_list_ver` (
  `id` char(30) NOT NULL COMMENT '채팅방 id (chat_list.id)`',
  `ver` tinyint(1) NOT NULL COMMENT '채팅방 버전(2: 웹채팅v2)',
  PRIMARY KEY (`id`),
  KEY `ver` (`ver`),
  KEY `versioned_chat_list` (`id`,`ver`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 ROW_FORMAT=COMPRESSED COMMENT='채팅방 생성시 버전';