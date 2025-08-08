CREATE TABLE `chat_list_report` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `chat_list_id` char(30) NOT NULL COMMENT 'chat_list.id',
  `type` varchar(5) NOT NULL COMMENT '유형 (FRT: 최초 응대, CCR: 상담원 연결 요청)',
  `report_at` datetime NOT NULL COMMENT '리포트 일시',
  `updated_at` datetime DEFAULT NULL COMMENT '수정일시',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `chat_list_id_type` (`chat_list_id`,`type`),
  KEY `created_at` (`report_at`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=29227923 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC COMMENT='상담방 리포트 테이블';