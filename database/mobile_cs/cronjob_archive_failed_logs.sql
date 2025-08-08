CREATE TABLE `cronjob_archive_failed_logs` (
  `id` int unsigned NOT NULL AUTO_INCREMENT COMMENT '고유번호',
  `batch_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '배치 이름',
  `try_date` date NOT NULL COMMENT '시도 일자',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'W' COMMENT '상태 : S(성공),  W(대기), F(실패)',
  `retry_count` int NOT NULL DEFAULT '0' COMMENT '재시도 횟수',
  `error_message` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci COMMENT '오류 메시지',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '실패 로그 생성 시간',
  `updated_at` datetime DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP COMMENT '실패 로그 변경 시간',
  PRIMARY KEY (`id`),
  KEY `cronjob_archive_failed_logs_batch_name_index` (`batch_name`,`try_date`),
  KEY `cronjob_archive_failed_logs_batch_name_status_index` (`batch_name`,`status`)
) ENGINE=InnoDB AUTO_INCREMENT=2587 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='cronjob archive 실패 로그 적재';