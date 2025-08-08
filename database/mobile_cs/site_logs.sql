CREATE TABLE `site_logs` (
  `id` int NOT NULL AUTO_INCREMENT,
  `site_id` bigint unsigned DEFAULT NULL,
  `type` char(1) NOT NULL DEFAULT 'A' COMMENT '수동 M, 자동 A',
  `kind` char(1) NOT NULL DEFAULT 'A' COMMENT '로그종류  A 아카이브, K 키발급, S 매니저액션',
  `request_user` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '신청자',
  `request_content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '신청내용',
  `request_date` datetime NOT NULL COMMENT '신청일시',
  `apply_id` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '적용 아이디',
  `apply_content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '적용내용',
  `apply_date` datetime NOT NULL COMMENT '적용일시',
  `archive_id` int NOT NULL COMMENT 'archive_log의 id',
  PRIMARY KEY (`id`),
  KEY `idx_site_id` (`site_id`),
  KEY `idx_request_date` (`site_id`,`request_date`),
  KEY `idx_request_user` (`site_id`,`request_user`)
) ENGINE=InnoDB AUTO_INCREMENT=94145776 DEFAULT CHARSET=utf8mb3;