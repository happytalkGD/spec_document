CREATE TABLE `mbi_partner_credential` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `mbi_partner_id` int unsigned NOT NULL COMMENT 'mbi_partner.id',
  `key` char(36) NOT NULL COMMENT '식별키 (uuid-v4)',
  `secret` varchar(1000) NOT NULL COMMENT '암호화된 비밀키',
  `is_active` enum('Y','N') DEFAULT 'N' COMMENT '인증키 활성화 상태',
  `updated_at` datetime DEFAULT NULL COMMENT '갱신일시',
  `created_at` datetime NOT NULL COMMENT '생성일시',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_app_key` (`key`),
  KEY `idx_is_active` (`is_active`),
  KEY `idx_mbi_partner_id` (`mbi_partner_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb3 COMMENT='제휴사 인증 정보';