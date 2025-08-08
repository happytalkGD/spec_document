CREATE TABLE `template_shortcut` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT 'PK',
  `template_id` int NOT NULL COMMENT 'template.id (FK)',
  `counselor_id` int NOT NULL COMMENT '단축키를 등록한 상담사 ID ',
  `shortcut` varchar(50) COLLATE utf8mb4_bin DEFAULT NULL COMMENT '단축키',
  `reg_date` datetime NOT NULL COMMENT '생성일자',
  `edit_date` datetime DEFAULT NULL COMMENT '수정일자',
  PRIMARY KEY (`id`),
  KEY `Index_template_id` (`template_id`),
  KEY `Index_counselor_id` (`counselor_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2759 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin COMMENT='템플릿 단축키';