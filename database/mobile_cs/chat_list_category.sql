CREATE TABLE `chat_list_category` (
  `chat_list_id` char(30) NOT NULL,
  `category_id` int DEFAULT NULL,
  `category_name` varchar(100) DEFAULT NULL,
  `division_id` int DEFAULT NULL,
  `division_name` varchar(100) DEFAULT NULL,
  `etc_assign` varchar(100) DEFAULT NULL,
  `reg_datetime` datetime DEFAULT NULL,
  PRIMARY KEY (`chat_list_id`),
  KEY `chat_list_idx` (`chat_list_id`,`category_id`,`division_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='카테고리 매핑 정보';