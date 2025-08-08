CREATE TABLE `site_cash` (
  `site_id` bigint unsigned NOT NULL COMMENT '사이트 번호',
  `cash` bigint unsigned NOT NULL DEFAULT '0' COMMENT '현재 캐시',
  PRIMARY KEY (`site_id`),
  KEY `site_id` (`site_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='사이트 현재 캐시';