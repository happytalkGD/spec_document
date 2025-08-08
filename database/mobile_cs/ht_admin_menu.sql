CREATE TABLE `ht_admin_menu` (
  `id` int NOT NULL AUTO_INCREMENT,
  `ad_id` bigint NOT NULL,
  `ad_menu_id` char(20) DEFAULT '',
  `ad_menu_order` tinyint DEFAULT '0',
  `ad_menu_level` tinyint DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `ad_id` (`ad_id`,`ad_menu_id`)
) ENGINE=InnoDB AUTO_INCREMENT=1871 DEFAULT CHARSET=utf8mb3;