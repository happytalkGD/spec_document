CREATE TABLE `push_check` (
  `chat_list_id` char(30) NOT NULL DEFAULT '',
  `hashkey` varchar(50) NOT NULL DEFAULT '',
  `device` char(3) NOT NULL DEFAULT '' COMMENT 'LT 롯데',
  `chat_id` int NOT NULL,
  `userid` int NOT NULL,
  `msg` text NOT NULL,
  `send_date` datetime NOT NULL,
  `result` char(3) NOT NULL DEFAULT 'Y',
  KEY `chat_list_id` (`chat_list_id`,`device`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='푸시 로그.. 임시';