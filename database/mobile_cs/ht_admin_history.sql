CREATE TABLE `ht_admin_history` (
  `ad_history_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `ad_id` int NOT NULL,
  `ad_menu_id` char(20) NOT NULL DEFAULT '',
  `ad_menu_sub_id` char(20) DEFAULT '0',
  `ad_history_json` text,
  `ad_history_datetime` datetime NOT NULL,
  PRIMARY KEY (`ad_history_id`)
) ENGINE=InnoDB AUTO_INCREMENT=796281 DEFAULT CHARSET=utf8mb3;