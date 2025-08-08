CREATE TABLE `counselor_direct_assign_test` (
  `counselor_direct_id` int unsigned NOT NULL DEFAULT '0' COMMENT 'counselor_direct_id',
  `manager_id` int unsigned NOT NULL DEFAULT '0' COMMENT '매니저 users id 0 전체 임의 분배',
  `counselor_id` int unsigned NOT NULL DEFAULT '0' COMMENT '상담원 users id 전체 임의 분배',
  `reg_datetime` datetime DEFAULT NULL COMMENT '등록일',
  PRIMARY KEY (`counselor_direct_id`,`manager_id`,`counselor_id`),
  KEY `Index_counselor_direct_id` (`counselor_direct_id`),
  KEY `Index_manager_id` (`manager_id`),
  KEY `Index_counselor_id` (`counselor_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;