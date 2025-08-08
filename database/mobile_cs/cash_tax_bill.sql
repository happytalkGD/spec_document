CREATE TABLE `cash_tax_bill` (
  `id` int NOT NULL AUTO_INCREMENT,
  `tax_month` date DEFAULT NULL,
  `site_id` bigint DEFAULT NULL,
  `type` char(2) CHARACTER SET latin1 DEFAULT NULL,
  `quantity` int DEFAULT NULL,
  `price` bigint DEFAULT NULL,
  `amount` bigint DEFAULT NULL,
  `datetime` datetime DEFAULT NULL,
  `contents` varchar(500) DEFAULT NULL,
  `ad_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_tax_month` (`tax_month`),
  KEY `idx_site_id` (`site_id`),
  KEY `idx_type` (`type`)
) ENGINE=InnoDB AUTO_INCREMENT=56993 DEFAULT CHARSET=utf8mb3 COMMENT='세금계산서 v2';