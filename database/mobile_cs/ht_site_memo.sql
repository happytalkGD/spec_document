CREATE TABLE `ht_site_memo` (
  `memo_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `site_id` bigint NOT NULL,
  `admin_id` varchar(30) NOT NULL,
  `site_memo` text,
  `reg_date` datetime NOT NULL,
  `reg_update` datetime NOT NULL,
  PRIMARY KEY (`memo_id`),
  KEY `idx_site_id` (`site_id`),
  KEY `idx_reg_date` (`reg_date`),
  KEY `idx_update` (`reg_update`)
) ENGINE=InnoDB AUTO_INCREMENT=330 DEFAULT CHARSET=utf8mb3;