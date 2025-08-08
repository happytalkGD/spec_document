CREATE TABLE `assign_logs` (
  `id` int NOT NULL AUTO_INCREMENT,
  `site_id` bigint unsigned NOT NULL,
  `old_category_id` int DEFAULT NULL,
  `old_division_id` int DEFAULT NULL,
  `new_category_id` int DEFAULT NULL,
  `new_division_id` int DEFAULT NULL,
  `server` text,
  `agent` text,
  `log_date` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `site_id` (`site_id`),
  KEY `old_category_id` (`old_category_id`),
  KEY `old_division_id` (`old_division_id`),
  KEY `new_category_id` (`new_category_id`),
  KEY `new_division_id` (`new_division_id`)
) ENGINE=InnoDB AUTO_INCREMENT=10560131 DEFAULT CHARSET=utf8mb3;