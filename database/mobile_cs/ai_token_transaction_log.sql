CREATE TABLE `ai_token_transaction_log` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `site_id` bigint NOT NULL COMMENT '사이트 ID',
  `counselor_id` int NOT NULL COMMENT '상담사 ID',
  `transaction_type` varchar(1) NOT NULL COMMENT 'I=최초충전, M=정기충전, C=충전, U=차감, A=조정',
  `tokens` int NOT NULL COMMENT '토큰 수 (USE는 음수 가능)',
  `balance_after` int NOT NULL COMMENT '거래 후 잔액',
  `reference_table` varchar(100) DEFAULT NULL COMMENT '연결된 원본 테이블명 (예: chat_summary)',
  `reference_id` bigint DEFAULT NULL COMMENT '연결된 원본 테이블의 PK',
  `description` varchar(255) DEFAULT NULL COMMENT '설명 또는 사유',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '생성 시각',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3395 DEFAULT CHARSET=utf8mb3;