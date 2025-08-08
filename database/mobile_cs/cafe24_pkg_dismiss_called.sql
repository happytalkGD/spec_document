CREATE TABLE `cafe24_pkg_dismiss_called` (
  `id` int NOT NULL AUTO_INCREMENT,
  `clientip` varchar(20) NOT NULL DEFAULT '' COMMENT '호출한 CLIENT IP',
  `data` varchar(500) NOT NULL COMMENT '수신데이터',
  `reg_date` datetime NOT NULL COMMENT '호출된 일시',
  PRIMARY KEY (`id`),
  KEY `idx_reg_date` (`reg_date`)
) ENGINE=InnoDB AUTO_INCREMENT=89 DEFAULT CHARSET=utf8mb3 COMMENT='카페24 패키지 해지 WEBHOOK 호출';