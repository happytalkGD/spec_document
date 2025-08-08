CREATE TABLE `template_check_list_group` (
  `id` int NOT NULL AUTO_INCREMENT,
  `template_id` int NOT NULL COMMENT '템플릿번호',
  `group_id` int NOT NULL COMMENT 'group id',
  PRIMARY KEY (`id`),
  KEY `template_id` (`template_id`)
) ENGINE=InnoDB AUTO_INCREMENT=25045 DEFAULT CHARSET=utf8mb3 COMMENT='템플릿 그룹';