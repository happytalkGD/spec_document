CREATE TABLE `elephant` (
  `id` int NOT NULL AUTO_INCREMENT,
  `site_id` bigint unsigned NOT NULL COMMENT 'site_id',
  `manager_id` int NOT NULL COMMENT '매니저id',
  `chat_list_id` char(30) NOT NULL COMMENT '채팅방 번호',
  `users_id` int NOT NULL COMMENT '진상고객번호',
  `counselor_id` int NOT NULL COMMENT '등록상담원',
  `product_name` varchar(100) NOT NULL COMMENT '최종 문의 상품명',
  `reason` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '사유',
  `reg_date` datetime NOT NULL COMMENT '등록일',
  `user_grade` int NOT NULL DEFAULT '1' COMMENT '1,2,4,8,16 의 2진 덧셈을 이용한 표현',
  PRIMARY KEY (`id`),
  KEY `site_id` (`site_id`),
  KEY `chat_list_id` (`chat_list_id`),
  KEY `users_id` (`users_id`)
) ENGINE=InnoDB AUTO_INCREMENT=104570 DEFAULT CHARSET=utf8mb3 COMMENT='진상고객관리';