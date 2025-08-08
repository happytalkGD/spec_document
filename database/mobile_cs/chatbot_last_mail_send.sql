CREATE TABLE `chatbot_last_mail_send` (
  `site_id` bigint NOT NULL COMMENT '사이트 아이디',
  `feature` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '기능코드 (ChatbotMailFeatureConst.php 코드 정의)',
  `last_send_microtime` datetime(6) DEFAULT NULL COMMENT '마지막 메일 발송 일시 (마이크로타임)',
  PRIMARY KEY (`site_id`,`feature`),
  KEY `chatbot_last_mail_send_last_send_microtime_index` (`last_send_microtime`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='챗봇 관련 마지막 메일 발송';