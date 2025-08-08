CREATE TABLE `lfmall_codebook` (
  `codetype` varchar(20) NOT NULL,
  `code` varchar(30) NOT NULL,
  `codename` varchar(100) DEFAULT NULL,
  `etccode1` varchar(1500) DEFAULT NULL,
  `etccode2` varchar(30) DEFAULT NULL,
  `etccode3` varchar(30) DEFAULT NULL,
  `etccode4` varchar(30) DEFAULT NULL,
  `ischangable` varchar(1) DEFAULT NULL,
  `parentcode` varchar(20) DEFAULT NULL,
  `codedepth` varchar(1) DEFAULT NULL,
  `sortkey` int DEFAULT NULL,
  `parenttype` varchar(20) DEFAULT NULL,
  `isuseyn` varchar(1) DEFAULT NULL,
  `update_date` datetime DEFAULT NULL,
  PRIMARY KEY (`codetype`,`code`),
  KEY `index_issueyn` (`codetype`,`code`,`isuseyn`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='lfmall 상담분류 코드';