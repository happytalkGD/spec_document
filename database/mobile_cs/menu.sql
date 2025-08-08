CREATE TABLE `menu` (
  `id` int NOT NULL AUTO_INCREMENT,
  `site_id` bigint unsigned NOT NULL COMMENT '관리용 site_id',
  `contents` text NOT NULL COMMENT 'json eng:kor 형태',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='menu';