CREATE TABLE `private_price` (
  `id` int NOT NULL AUTO_INCREMENT,
  `price_code` char(100) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '요금 코드',
  `max_traffic` int DEFAULT '0' COMMENT '트래픽 (0: 무제한, 그 외 숫자는 제한)',
  `price` int DEFAULT '0' COMMENT '요금',
  `per_price` int DEFAULT '0' COMMENT '건당 요금',
  `sale_percent` int DEFAULT '0' COMMENT '할인 퍼센트',
  `sale_price` int DEFAULT '0' COMMENT '할인 금액',
  `admin_id` int NOT NULL DEFAULT '0' COMMENT '어드민 ID',
  PRIMARY KEY (`id`,`price_code`),
  UNIQUE KEY `private_price_price_code_uindex` (`price_code`)
) ENGINE=InnoDB AUTO_INCREMENT=793 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='개별 요금제';