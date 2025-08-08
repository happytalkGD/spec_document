CREATE TABLE `custom_category_info` (
  `code` int NOT NULL AUTO_INCREMENT COMMENT '분류코드',
  `site_id` varchar(20) NOT NULL COMMENT '사이트 아이디',
  `p_code` int DEFAULT NULL COMMENT '상위 분류코드',
  `depth` char(1) NOT NULL COMMENT '분류 깊이',
  `name` varchar(30) NOT NULL COMMENT '분류명칭',
  `sort_key` int DEFAULT '0' COMMENT '정렬키',
  `del_yn` char(1) NOT NULL DEFAULT 'N' COMMENT '삭제여부',
  `update_date` datetime NOT NULL COMMENT '수정일',
  PRIMARY KEY (`code`,`site_id`),
  KEY `p_code` (`p_code`)
) ENGINE=InnoDB AUTO_INCREMENT=1001972 DEFAULT CHARSET=utf8mb3 COMMENT='custom 상담분류 코드';