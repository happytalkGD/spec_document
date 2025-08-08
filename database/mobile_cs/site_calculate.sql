CREATE TABLE `site_calculate` (
  `site_id` bigint NOT NULL,
  `is_use` tinyint(1) DEFAULT '0',
  `free_account` int DEFAULT NULL COMMENT '무료 계정수',
  `calculate_day` int DEFAULT NULL COMMENT '정산일',
  `charge_users` text COMMENT '정산 담당자',
  `service_start_day` date DEFAULT NULL,
  `account_discount` int DEFAULT '0' COMMENT '계정할인 금액',
  `kakao_discount` int DEFAULT '0' COMMENT '카카오톡 할인금액',
  `is_detail_file_send` tinyint(1) DEFAULT '0' COMMENT '상세메일 발송 유무',
  PRIMARY KEY (`site_id`),
  KEY `index_calculate_day` (`calculate_day`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='정산 전용 테이블';