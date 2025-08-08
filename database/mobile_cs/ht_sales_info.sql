CREATE TABLE `ht_sales_info` (
  `site_id` bigint unsigned NOT NULL COMMENT '사이트 id',
  `sales_users` text COMMENT '영업 담당자',
  `admin_id` varchar(30) NOT NULL COMMENT '등록 및 수정자',
  `reg_date` datetime NOT NULL COMMENT '등록 일',
  `reg_update` datetime NOT NULL COMMENT '수정 일',
  PRIMARY KEY (`site_id`),
  KEY `idx_update` (`reg_update`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='정산정보 영업 담당자';