CREATE TABLE `status_c` (
  `site_id` bigint unsigned NOT NULL DEFAULT '0' COMMENT '사이트번호',
  `counselor_id` int unsigned NOT NULL DEFAULT '0' COMMENT '상담원번호',
  `timer` int unsigned NOT NULL DEFAULT '0' COMMENT '응대타이머',
  `cus_a_ready` int unsigned NOT NULL DEFAULT '0' COMMENT '고객답변대기중',
  `cus_a_request` int unsigned NOT NULL DEFAULT '0' COMMENT '응대필요',
  `not_read` int unsigned NOT NULL DEFAULT '0' COMMENT '읽지않은 대화방',
  `not_receipt` int unsigned NOT NULL DEFAULT '0' COMMENT '미접수',
  `coo_a_read` int unsigned NOT NULL DEFAULT '0' COMMENT '협력업체 답변확인',
  `coo_a_request` int unsigned NOT NULL DEFAULT '0' COMMENT '협력업체 응답 대기',
  `finished` int unsigned NOT NULL DEFAULT '0' COMMENT '상담완료',
  `date` date NOT NULL,
  KEY `counselor_id` (`counselor_id`,`date`),
  KEY `site_id` (`site_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='상담원용 상태 테이블';