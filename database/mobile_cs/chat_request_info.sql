CREATE TABLE `chat_request_info` (
  `chat_request_id` int NOT NULL,
  `info_key` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `info_value` text CHARACTER SET utf8mb4 COLLATE utf8mb4_bin,
  `reg_date` datetime DEFAULT NULL,
  `upd_date` datetime DEFAULT NULL,
  UNIQUE KEY `chat_request_id_info_key` (`chat_request_id`,`info_key`) USING BTREE,
  KEY `chat_request_id` (`chat_request_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC COMMENT='고객 상담요청, 할당전 - 파라메터 확장 테이블';