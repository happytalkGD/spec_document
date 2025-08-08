CREATE TABLE `site_users_id` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `site_id` bigint DEFAULT NULL,
  `uuid` varchar(100) DEFAULT NULL,
  `users_id` varchar(255) DEFAULT NULL,
  `t_users_id` bigint DEFAULT NULL,
  `reg_datetime` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `users_id` (`users_id`),
  KEY `index_uuid` (`uuid`),
  KEY `idx_t_users_id` (`t_users_id`),
  KEY `site_id_users_id` (`site_id`,`users_id`)
) ENGINE=InnoDB AUTO_INCREMENT=43377697 DEFAULT CHARSET=utf8mb3;