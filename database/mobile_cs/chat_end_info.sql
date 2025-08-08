CREATE TABLE `chat_end_info` (
  `chat_list_id` char(30) NOT NULL DEFAULT '',
  `category_id` int NOT NULL DEFAULT '0',
  `division_id` int NOT NULL DEFAULT '0',
  `cei_type` tinyint(1) NOT NULL DEFAULT '0' COMMENT '중요도',
  `cei_order` varchar(14) NOT NULL DEFAULT '0' COMMENT '주문번호',
  `cei_order_number` tinyint NOT NULL DEFAULT '0' COMMENT '순번',
  `cei_item_number` varchar(100) NOT NULL DEFAULT '0' COMMENT '상품번호',
  `cei_customer_type` tinyint(1) NOT NULL DEFAULT '0' COMMENT '고객성향 타입',
  `cei_customer_comment` varchar(100) DEFAULT NULL COMMENT '고객성향 코멘트',
  `cei_counselor_content` text COMMENT '상담내용',
  `cei_reg_date` datetime NOT NULL COMMENT '등록일',
  `cei_update` datetime NOT NULL COMMENT '업데이트 일',
  PRIMARY KEY (`chat_list_id`),
  KEY `category_id` (`category_id`),
  KEY `division_id` (`division_id`),
  KEY `cei_reg_date` (`cei_reg_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;