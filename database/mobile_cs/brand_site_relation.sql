CREATE TABLE `brand_site_relation` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT 'id',
  `brand_id` int NOT NULL COMMENT 'brand.id',
  `site_id` bigint unsigned NOT NULL COMMENT 'site.id',
  `brand_site_name` varchar(50) COLLATE utf8mb4_bin NOT NULL COMMENT '브랜드명',
  `admin_name` varchar(100) COLLATE utf8mb4_bin NOT NULL COMMENT '관리자 아이디',
  `reg_date` datetime NOT NULL COMMENT '생성일자',
  `modify_date` datetime DEFAULT NULL COMMENT '수정일자',
  PRIMARY KEY (`id`),
  UNIQUE KEY `brand_id` (`brand_id`,`site_id`),
  KEY `idx_brand_id` (`brand_id`),
  KEY `idx_site_id` (`site_id`)
) ENGINE=InnoDB AUTO_INCREMENT=74 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin COMMENT='브랜드-사이트 연결';