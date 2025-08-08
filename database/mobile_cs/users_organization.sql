CREATE TABLE `users_organization` (
  `users_id` int NOT NULL COMMENT '계정 아이디',
  `site_id` bigint NOT NULL COMMENT '사이트 아이디',
  `affiliation` varchar(20) DEFAULT NULL COMMENT '소속',
  `department` varchar(20) DEFAULT NULL COMMENT '부서',
  `team` varchar(20) DEFAULT NULL COMMENT '팀',
  `position` varchar(10) DEFAULT NULL COMMENT '직위(직급)',
  `responsibilities` varchar(40) DEFAULT NULL COMMENT '담당업무',
  `created_at` datetime DEFAULT NULL COMMENT '생성 일자',
  `created_by` int DEFAULT NULL COMMENT '생성자',
  `updated_at` datetime DEFAULT NULL COMMENT '업데이트 일자',
  `updated_by` int DEFAULT NULL COMMENT '수정자',
  PRIMARY KEY (`site_id`,`users_id`),
  KEY `users_organization_created_at_index` (`created_at`),
  KEY `users_organization_site_id_index` (`site_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='계정 조직관리 정보를 관리하는 테이블';