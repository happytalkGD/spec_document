CREATE TABLE `counselor_relation` (
  `site_id` bigint unsigned NOT NULL,
  `manager_id` int NOT NULL,
  `counselor_id` int NOT NULL,
  PRIMARY KEY (`site_id`,`manager_id`,`counselor_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='사이트-매니저-상담원 연결';