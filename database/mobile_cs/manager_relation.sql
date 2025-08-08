CREATE TABLE `manager_relation` (
  `site_id` bigint unsigned NOT NULL,
  `users_id` int NOT NULL,
  `use_yn` char(1) NOT NULL DEFAULT 'Y',
  PRIMARY KEY (`site_id`,`users_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='사이트-매니저연결';