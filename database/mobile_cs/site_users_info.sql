CREATE TABLE `site_users_info` (
  `site_id` bigint NOT NULL,
  `users_id` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL DEFAULT '' COMMENT '고객정보 관리 ID',
  `info_key` varchar(45) NOT NULL COMMENT '고객정보 항목',
  `info_value` text COMMENT '고객정보 값',
  PRIMARY KEY (`site_id`,`users_id`,`info_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='users_id 고객정보';