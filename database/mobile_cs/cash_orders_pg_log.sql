CREATE TABLE `cash_orders_pg_log` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `cash_orders_id` int NOT NULL COMMENT 'cash_orders id',
  `pg_name` varchar(10) COLLATE utf8mb3_unicode_ci NOT NULL COMMENT 'PG사명(inicis, payletter, nicepay)',
  `pg_id` varchar(50) COLLATE utf8mb3_unicode_ci DEFAULT NULL COMMENT 'PG측 결제 id(결제 성공 또는 실패시 값이 있음)',
  `pg_result_code` char(8) COLLATE utf8mb3_unicode_ci DEFAULT NULL COMMENT 'PG측 결과 코드',
  `pg_result_data` text COLLATE utf8mb3_unicode_ci COMMENT 'PG측 결과 정보',
  `status` char(1) COLLATE utf8mb3_unicode_ci DEFAULT NULL COMMENT '상태 (P:확인중, C: 취소, S: 완료, F: 실패)',
  `reg_date` datetime NOT NULL COMMENT '등록일시',
  PRIMARY KEY (`id`),
  KEY `cash_orders_id` (`cash_orders_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3508 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci COMMENT='톡캐시 주문서 PG 요청/응답 로그';