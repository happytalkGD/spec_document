CREATE TABLE `issue_check` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `site_id` bigint unsigned NOT NULL DEFAULT '0',
  `delivery_count` int NOT NULL DEFAULT '0' COMMENT '택배사 카운트',
  `product_count` int NOT NULL DEFAULT '0' COMMENT '동일 상품별 카운트',
  `region_count` int NOT NULL DEFAULT '0' COMMENT '동일 지역별 카운트',
  `send_count` int NOT NULL DEFAULT '0' COMMENT '사이트관리자 메세지 카운트 5이상이면 발송안함',
  PRIMARY KEY (`id`),
  KEY `site_id` (`site_id`)
) ENGINE=InnoDB AUTO_INCREMENT=1920 DEFAULT CHARSET=utf8mb3;