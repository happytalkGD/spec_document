CREATE TABLE `public_price` (
  `price_code` char(100) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '요금 코드',
  `product_code_id` int NOT NULL COMMENT '상품 코드 번호',
  `price_type` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '요금 타입',
  `name` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '요금제 이름',
  `version` int NOT NULL COMMENT '요금 버전',
  `admin_id` int NOT NULL DEFAULT '0' COMMENT '어드민 계정 ID',
  `start_at` datetime DEFAULT NULL COMMENT '시작일',
  `created_at` datetime DEFAULT NULL COMMENT '등록일',
  `updated_at` datetime DEFAULT NULL COMMENT '수정일',
  PRIMARY KEY (`price_code`),
  KEY `public_price_price_code_index` (`price_code`),
  KEY `public_price_product_code_id_index` (`product_code_id`),
  KEY `public_price_start_at_index` (`start_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='공동 정액 요금제';