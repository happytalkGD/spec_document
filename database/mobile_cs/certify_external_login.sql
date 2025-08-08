CREATE TABLE `certify_external_login` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT COMMENT '외부로그인 요청 번호',
  `site_id` bigint unsigned NOT NULL COMMENT '업체 id',
  `chat_list_id` char(30) NOT NULL COMMENT '대화방 id',
  `counselor_id` int unsigned NOT NULL COMMENT '상담원 users_id',
  `customer_id` int unsigned NOT NULL COMMENT '고객 users_id',
  `uuid` varchar(80) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL DEFAULT '' COMMENT '고객 uuid',
  `shr_type` int NOT NULL COMMENT '채널타입',
  `shr_uuid` varchar(255) NOT NULL DEFAULT '' COMMENT '채널uuid',
  `users_id` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL DEFAULT '' COMMENT '고객ID',
  `username` text COMMENT '이름',
  `phone` text COMMENT '전화번호',
  `auth_date` datetime NOT NULL COMMENT '인증요청 일시',
  PRIMARY KEY (`id`),
  KEY `site_id` (`site_id`),
  KEY `uuid` (`uuid`),
  KEY `chat_list_id` (`chat_list_id`),
  KEY `auth_date` (`auth_date`)
) ENGINE=InnoDB AUTO_INCREMENT=168673 DEFAULT CHARSET=utf8mb3 COMMENT='외부로그인 기록';