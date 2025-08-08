CREATE TABLE `site_users_extra` (
  `t_users_id` int NOT NULL,
  `key` varchar(45) NOT NULL,
  `value` text,
  PRIMARY KEY (`key`,`t_users_id`),
  UNIQUE KEY `t_users_id_UNIQUE` (`t_users_id`,`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='사용자 확장 정보';