CREATE TABLE `ticket_step` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '티켓 단계 ID',
  `ticket_id` bigint NOT NULL COMMENT '티켓 ID',
  `ticket_category_id` int NOT NULL COMMENT '티켓 분류 ID',
  `status` tinyint DEFAULT '0' COMMENT '단계 상태값 (0: 대기, 1: 진행 중, 2: 완료)',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '생성 일시',
  `progress_at` datetime DEFAULT NULL COMMENT '스텝 진행(status: 1) 상태 시작 시간',
  `completed_at` datetime DEFAULT NULL COMMENT '완료 일시',
  `duration_seconds` int unsigned DEFAULT '0' COMMENT '해당 분류에서 머문 시간 (초 단위)',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_ticket_id` (`ticket_id`) USING BTREE,
  KEY `idx_ticket_category_id` (`ticket_category_id`) USING BTREE,
  KEY `idx_status` (`status`) USING BTREE,
  KEY `idx_created_at` (`created_at`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=4816 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='티켓 단계';