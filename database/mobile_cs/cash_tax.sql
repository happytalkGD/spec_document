CREATE TABLE `cash_tax` (
  `id` int NOT NULL AUTO_INCREMENT,
  `site_id` bigint unsigned NOT NULL COMMENT '사이트 번호',
  `cash` bigint NOT NULL DEFAULT '0' COMMENT '톡캐시 사용금액',
  `ad_id` int DEFAULT NULL COMMENT '처리자(null은 시스템)',
  `status` char(1) DEFAULT 'W' COMMENT '상태(W: 대기, C: 취소, S: 완료, F: 실패)',
  `status_date` datetime DEFAULT NULL COMMENT '상태 변경 일시',
  `reg_date` datetime DEFAULT NULL COMMENT '생성(W) 일시',
  `cancel_date` datetime DEFAULT NULL COMMENT '취소(C) 일시',
  `success_date` datetime DEFAULT NULL COMMENT '성공(S) 일시',
  `fail_date` datetime DEFAULT NULL COMMENT '실패(F) 일시',
  `org_cash` bigint DEFAULT '0' COMMENT '수정전 톡캐시(org)',
  `edit_uid` varchar(30) DEFAULT NULL COMMENT '수정 ID',
  `edit_date` datetime DEFAULT NULL COMMENT '수정일시',
  PRIMARY KEY (`id`),
  KEY `site_id` (`site_id`),
  KEY `idx_edit_uid` (`edit_uid`),
  KEY `idx_edit_date` (`edit_date`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=36486 DEFAULT CHARSET=utf8mb3 COMMENT='톡캐시 세금계산서';