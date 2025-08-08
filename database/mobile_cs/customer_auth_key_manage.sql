CREATE TABLE `customer_auth_key_manage` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `site_id` bigint NOT NULL,
  `unique_key` varchar(255) NOT NULL DEFAULT '',
  `reg_date` datetime NOT NULL,
  `auth_num` tinyint NOT NULL,
  `link_url` varchar(255) NOT NULL DEFAULT '',
  `link_name` varchar(255) NOT NULL DEFAULT '',
  `link_msg` varchar(255) NOT NULL DEFAULT '',
  `link_img` varchar(255) NOT NULL DEFAULT '',
  `use_yn` varchar(1) NOT NULL DEFAULT 'N' COMMENT '사용여부 N: 미사용, Y:사용',
  `channel` varchar(255) NOT NULL DEFAULT '0||1||2||' COMMENT '채널 0:해피톡, 1:네이버톡톡, 2:카카오톡',
  PRIMARY KEY (`id`),
  KEY `site_id` (`site_id`),
  KEY `unique_key` (`unique_key`)
) ENGINE=InnoDB AUTO_INCREMENT=752 DEFAULT CHARSET=utf8mb3;