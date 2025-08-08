CREATE TABLE `site_postback` (
  `site_id` bigint unsigned NOT NULL,
  `postback_url` varchar(255) NOT NULL DEFAULT '',
  PRIMARY KEY (`site_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;