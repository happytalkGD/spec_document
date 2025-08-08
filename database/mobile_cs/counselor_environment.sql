CREATE TABLE `counselor_environment` (
  `counselor_id` bigint NOT NULL COMMENT '상담사 아이디',
  `site_id` bigint NOT NULL COMMENT '사이트 아이디',
  `environment` json NOT NULL COMMENT '상담사 설정 정보(JSON)',
  PRIMARY KEY (`counselor_id`,`site_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci COMMENT='상담사 설정 정보';