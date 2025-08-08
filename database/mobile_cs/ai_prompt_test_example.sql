CREATE TABLE `ai_prompt_test_example` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `industry` varchar(100) NOT NULL COMMENT '업종 선택 (예: 커머스)',
  `title` varchar(255) NOT NULL COMMENT '프롬프트 제목 또는 구분용 이름',
  `messages` json NOT NULL COMMENT '상담 대화 메시지 배열',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb3;