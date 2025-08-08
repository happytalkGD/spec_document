CREATE TABLE `chat_decrypt_permission` (
  `site_id` bigint NOT NULL,
  `users_id` int NOT NULL,
  `reg_datetime` datetime DEFAULT NULL,
  PRIMARY KEY (`site_id`,`users_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='개인정보 복호화 - site_extra.extra_key = chat_encrypt, site_extra.extra_value = 3';