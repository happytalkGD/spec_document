CREATE TABLE `cafe24_site_calculate_collection` (
  `id` int NOT NULL AUTO_INCREMENT,
  `scp_date` date NOT NULL COMMENT '수집일 : 하루에 한번 해당 데이터를 수집한다.',
  `user_id` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `site_id` bigint DEFAULT NULL COMMENT '사이트 아이디',
  `service_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '이용 상품 : 해당일의 이용상품.',
  `account_count` int DEFAULT '0' COMMENT '과금 계정수 : 실제 설정된 허용 계정수를 기분으로 입력한다. 계산을 위해서는 해당 계정수에서 free_account_count 를 제외한다.',
  `reg_date` datetime DEFAULT NULL COMMENT '등록날짜',
  `upd_date` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_site_id` (`site_id`,`scp_date`),
  UNIQUE KEY `idx_scp_date` (`scp_date`,`site_id`),
  KEY `idx_user_id` (`user_id`,`scp_date`)
) ENGINE=InnoDB AUTO_INCREMENT=4169 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci COMMENT='카페24 패키지 1일 사용금액계산용';