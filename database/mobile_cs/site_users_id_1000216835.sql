CREATE TABLE `site_users_id_1000216835` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `site_id` bigint DEFAULT NULL,
  `uuid` varchar(100) DEFAULT NULL,
  `users_id` varchar(255) DEFAULT NULL,
  `t_users_id` bigint DEFAULT NULL,
  `reg_datetime` datetime DEFAULT NULL,
  `concat('잠재고객/',replace(uuid, '1000216835_', ''))` varchar(105) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=408428 DEFAULT CHARSET=utf8mb3;