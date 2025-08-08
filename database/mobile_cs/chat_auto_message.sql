CREATE TABLE `chat_auto_message` (
  `out_api` tinyint NOT NULL DEFAULT '2',
  `chat_auto_key` varchar(30) NOT NULL DEFAULT '',
  `chat_auto_message` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`out_api`,`chat_auto_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;