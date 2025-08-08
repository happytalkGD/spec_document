CREATE TABLE `tag` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `tag` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT 'tag',
  `use` char(1) NOT NULL DEFAULT 'Y' COMMENT '사용여부',
  `site_id` bigint unsigned NOT NULL DEFAULT '1' COMMENT '사이트번호',
  `favorite` char(1) NOT NULL DEFAULT '0' COMMENT '자주사용하는 태그여부',
  PRIMARY KEY (`id`),
  KEY `index_site_id` (`site_id`),
  KEY `index_site_id_tag` (`site_id`,`tag`),
  KEY `site_id_favorite_use` (`site_id`,`favorite`,`use`)
) ENGINE=InnoDB AUTO_INCREMENT=3569259 DEFAULT CHARSET=utf8mb3;