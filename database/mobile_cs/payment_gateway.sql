CREATE TABLE `payment_gateway` (
  `pg_code` varchar(20) COLLATE utf8mb3_unicode_ci NOT NULL COMMENT '결제사 코드',
  `pg_name` varchar(25) COLLATE utf8mb3_unicode_ci NOT NULL COMMENT '결제사 이름',
  `pg_status` char(1) COLLATE utf8mb3_unicode_ci NOT NULL DEFAULT '0' COMMENT '결제사 사용여부',
  `pg_admin_link` varchar(500) COLLATE utf8mb3_unicode_ci DEFAULT NULL COMMENT '결제사 관리자 페이지 링크',
  `created` datetime NOT NULL COMMENT '등록일시',
  `updated` datetime DEFAULT NULL COMMENT '수정일시',
  UNIQUE KEY `pg_code` (`pg_code`),
  KEY `pg_status` (`pg_status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci COMMENT='Payment Gateway 결제사 관리';