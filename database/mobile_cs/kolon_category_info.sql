CREATE TABLE `kolon_category_info` (
  `code` varchar(30) NOT NULL DEFAULT '' COMMENT '코드',
  `p_code` varchar(30) DEFAULT NULL COMMENT '상위코드',
  `name` varchar(100) NOT NULL DEFAULT '' COMMENT '코드명',
  `del_yn` char(1) DEFAULT 'N' COMMENT '삭제여부',
  `update_date` datetime NOT NULL COMMENT '수정일',
  PRIMARY KEY (`code`),
  KEY `p_code` (`p_code`,`del_yn`),
  KEY `name` (`name`,`del_yn`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='코오롱 카테고리';