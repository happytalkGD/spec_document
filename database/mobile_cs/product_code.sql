CREATE TABLE `product_code` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '상품 코드 ID',
  `type` char(5) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '서비스 종류 HT(해피톡), CB(챗봇).... 계속 추가할 수 있다,',
  `is_use` tinyint NOT NULL DEFAULT '1' COMMENT '사용 여부 (0: 미사용, 1: 사용)',
  `admin_id` int DEFAULT NULL COMMENT '관리자 계정 ID',
  `created_at` datetime DEFAULT NULL COMMENT '생성 날짜',
  `updated_at` datetime DEFAULT NULL COMMENT '수정 날짜',
  PRIMARY KEY (`id`),
  KEY `product_code_type_index` (`type`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='상품 코드';