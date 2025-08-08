CREATE TABLE `site_relation_code` (
  `site_id` bigint unsigned NOT NULL COMMENT 'my site_id',
  `site_id2` bigint unsigned NOT NULL COMMENT '협력업체 site_id',
  `use_yn` char(1) NOT NULL DEFAULT 'Y' COMMENT '사용여부',
  `approve_code` varchar(50) NOT NULL DEFAULT 'N' COMMENT '협력업체 인식코드 번',
  `reg_date` datetime NOT NULL COMMENT '승인요청일시',
  KEY `site2` (`site_id2`),
  KEY `site_id` (`site_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='사이트간 연결';