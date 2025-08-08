CREATE TABLE `fine_tuning_rate` (
  `id` int NOT NULL AUTO_INCREMENT,
  `site_id` bigint DEFAULT NULL,
  `total_count` int DEFAULT NULL COMMENT '현재 챗봇에 자연어 처리 등록된 전체 카운트',
  `wait_count` int DEFAULT NULL COMMENT '현재 챗봇에 자연어 처리 등록된 건들중 dialogflow not sync 카운트',
  `deploy_count` int DEFAULT NULL COMMENT '현재 챗봇에 자연어 처리 등록된 건들중 dialogflow sync 카운트',
  `request_count` int DEFAULT NULL COMMENT '등록시도 카운트\n답변율 = (duplicate_wait_count + duplicate_deploy_count) / (request_count - ignore_count) * 100',
  `duplicate_wait_count` int DEFAULT NULL COMMENT 'chatbot 에서 등록된 string 및 키워드로 기준으로 중복 리턴된 카운트',
  `duplicate_deploy_count` int DEFAULT NULL COMMENT 'dialogflow 에서 intent 중복으로 리턴된 카운트',
  `ignore_count` int DEFAULT NULL COMMENT 'request 에서 무시되는 count (에러, 싱크전 등등)',
  `reg_datetime` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_site_id_deploy_count` (`site_id`,`deploy_count`) COMMENT '사이트별 '
) ENGINE=InnoDB AUTO_INCREMENT=539400 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci COMMENT='수집항목 결과 테이블';