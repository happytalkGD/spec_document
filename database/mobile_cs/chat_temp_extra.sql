CREATE TABLE `chat_temp_extra` (
  `id` int unsigned NOT NULL AUTO_INCREMENT COMMENT '고유번호(자동)',
  `ct_id` int unsigned NOT NULL COMMENT 'chat_temp 테이블의 ct_id 필드값 (참조키)',
  `ext_key` varchar(45) COLLATE utf8mb4_general_ci NOT NULL COMMENT '임시 정보 Key',
  `ext_category` varchar(45) COLLATE utf8mb4_general_ci NOT NULL COMMENT '임시 정보 종류',
  `ext_data` text COLLATE utf8mb4_general_ci COMMENT '임시 정보 데이터',
  `ext_order` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '정렬이 필요한 경우 사용하기 위한 필드',
  `ext_time` datetime(6) NOT NULL COMMENT '등록/수정 시간',
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_ct_id_key` (`ct_id`,`ext_key`,`ext_category`),
  KEY `idx_ct_ex_id_category` (`ct_id`,`ext_category`,`ext_order`,`ext_time`),
  CONSTRAINT `chat_temp_extra_fk_1` FOREIGN KEY (`ct_id`) REFERENCES `chat_temp` (`ct_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=42928825 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='chat_temp 테이블의 자식 테이블로 방생성 전 임시로 저장되어야 하는 정보를 다루기 위한 테이블';