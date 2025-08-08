CREATE TABLE `site_groups` (
  `site_id` bigint NOT NULL COMMENT 'SITE ID',
  `site_group` varchar(45) NOT NULL COMMENT '''group code''',
  `group_division` varchar(45) NOT NULL COMMENT '그룹구분',
  `use_yn` char(1) NOT NULL DEFAULT 'Y',
  `reg_datetime` datetime DEFAULT NULL,
  `upd_datetime` datetime DEFAULT NULL,
  `group_name` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`site_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='site_id  그룹화';