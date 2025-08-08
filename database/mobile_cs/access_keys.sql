CREATE TABLE `access_keys` (
  `id` int NOT NULL AUTO_INCREMENT,
  `users_id` int NOT NULL COMMENT '유저번호',
  `access_key` varchar(40) NOT NULL,
  `level` int NOT NULL,
  `ignore_limits` tinyint(1) NOT NULL DEFAULT '0',
  `is_private_key` tinyint(1) NOT NULL DEFAULT '0',
  `ip_addresses` text,
  `date_created` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `users_id` (`users_id`)
) ENGINE=InnoDB AUTO_INCREMENT=34234 DEFAULT CHARSET=utf8mb3;