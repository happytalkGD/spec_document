CREATE TABLE `site_volume` (
  `site_id` bigint NOT NULL,
  `volume` varchar(10) DEFAULT 'small' COMMENT 'xlarge 10000 ~ (1day)\n large  5000 ~ 10000\nmiddle 3000 ~ 5000\nsmall   1000 ~ 3000\nmini     ~ 1000',
  `reg_datetime` datetime DEFAULT NULL,
  `upd_datetime` datetime DEFAULT NULL,
  PRIMARY KEY (`site_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='사이트 데이터 크기';