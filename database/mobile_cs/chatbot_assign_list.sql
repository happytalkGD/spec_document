CREATE TABLE `chatbot_assign_list` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `site_id` bigint NOT NULL,
  `out_api` tinyint(1) NOT NULL,
  `user_key` varchar(100) NOT NULL,
  `sender_key` varchar(100) NOT NULL,
  `chat_list_id` char(30) NOT NULL DEFAULT '',
  `request_chatbot_id` char(30) NOT NULL DEFAULT '',
  `chatbot_id` char(30) NOT NULL DEFAULT '',
  `reg_datetime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_user_chat_list` (`site_id`,`out_api`,`user_key`,`sender_key`,`chat_list_id`),
  KEY `idx_chat_list_chatbot` (`chat_list_id`,`chatbot_id`)
) ENGINE=InnoDB AUTO_INCREMENT=106996647 DEFAULT CHARSET=utf8mb3 COMMENT='챗봇 배정 목록';