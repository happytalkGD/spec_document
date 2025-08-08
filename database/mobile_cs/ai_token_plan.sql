CREATE TABLE `ai_token_plan` (
  `plan_id` bigint NOT NULL AUTO_INCREMENT COMMENT '요금제 ID',
  `name` varchar(50) NOT NULL COMMENT '요금제명',
  `monthly_charge_tokens` int NOT NULL COMMENT '월 충전 토큰 수',
  `description` varchar(255) DEFAULT NULL COMMENT '비고',
  `use_yn` char(1) NOT NULL DEFAULT 'Y' COMMENT '사용 여부(Y/N)',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '생성일',
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '수정일',
  PRIMARY KEY (`plan_id`),
  UNIQUE KEY `uq_ai_token_plan_name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb3 COMMENT='AI 토큰 충전 플랜';