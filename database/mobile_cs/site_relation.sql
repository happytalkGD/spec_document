CREATE TABLE `site_relation` (
  `site_id` bigint unsigned NOT NULL COMMENT '로그인 ',
  `site_id2` bigint unsigned NOT NULL COMMENT '나와 연결된 사이트 아이디',
  `use_yn` char(1) NOT NULL DEFAULT 'Y' COMMENT '사용여부',
  `approve_yn` char(1) NOT NULL DEFAULT 'N' COMMENT '승인여부',
  `approve_id` int NOT NULL COMMENT '승인요청 아이디',
  `approve_reg_date` datetime NOT NULL COMMENT '승인요청일시',
  `approve_date` datetime NOT NULL COMMENT '승인일시',
  `approve_code` varchar(50) NOT NULL DEFAULT 'N' COMMENT '협력업체 인식코드 번',
  KEY `site2` (`site_id2`),
  KEY `site_id` (`site_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='사이트간 연결';