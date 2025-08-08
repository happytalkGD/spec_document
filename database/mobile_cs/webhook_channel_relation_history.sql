CREATE TABLE `webhook_channel_relation_history` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `wcr_id` int DEFAULT NULL COMMENT 'webhook_channel_realtin id',
  `channel_name` varchar(50) DEFAULT NULL,
  `receive_domain` varchar(255) DEFAULT NULL,
  `reg_date` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;