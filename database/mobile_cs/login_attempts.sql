CREATE TABLE `login_attempts` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT 'id',
  `ip_address` varchar(40) NOT NULL COMMENT 'ip_address',
  `login` varchar(50) NOT NULL COMMENT 'login',
  `time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'time',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=283098 DEFAULT CHARSET=utf8mb3 COMMENT='login_attempts';