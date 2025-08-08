CREATE TABLE `site_extra` (
  `site_id` bigint NOT NULL,
  `extra_key` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '사용할 key',
  `extra_name` char(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `extra_on_off` tinyint(1) NOT NULL DEFAULT '0' COMMENT '0 : off , 1 : on',
  `extra_image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '이미지',
  `extra_message` mediumtext COLLATE utf8mb4_unicode_ci COMMENT '내용',
  `extra_value` int DEFAULT '0',
  PRIMARY KEY (`site_id`,`extra_key`),
  UNIQUE KEY `index_site_id_extra_key` (`site_id`,`extra_key`),
  KEY `site_id` (`site_id`),
  KEY `extra_key` (`extra_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='사이트 확장 설정';