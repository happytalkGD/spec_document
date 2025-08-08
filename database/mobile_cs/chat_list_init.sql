CREATE TABLE `chat_list_init` (
  `id` char(30) NOT NULL COMMENT 'chat_list.id',
  `status_init` tinyint NOT NULL COMMENT '최초 생성시 chat_list.status',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=8 COMMENT='채팅방 생성시 상태';