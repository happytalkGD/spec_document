CREATE TABLE `chat_list_extend` (
  `chat_list_id` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `key` char(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT '',
  `site_id` bigint NOT NULL,
  `datetime` datetime NOT NULL,
  PRIMARY KEY (`chat_list_id`),
  KEY `index_search_key` (`key`,`chat_list_id`),
  KEY `index_site_id_key_value` (`key`,`site_id`,`value`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='룸 데이터의 추가 정보를 위한 테이블';