CREATE TABLE `site_profile_bot_info` (
  `site_id` bigint NOT NULL COMMENT 'site id',
  `info_key` char(45) COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT 'site_users_info info_key',
  `info_key_use` char(1) COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'Y' COMMENT 'Y : 사용 , N : 사용안함',
  `reg_timestamp` int NOT NULL DEFAULT '0' COMMENT '등록일',
  `udp_timestamp` int NOT NULL DEFAULT '0' COMMENT '수정일',
  `info_sort` tinyint NOT NULL DEFAULT '0',
  `info_custom_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '커스텀 명칭',
  UNIQUE KEY `UNI_SITE_INFO_KEY` (`site_id`,`info_key`),
  KEY `IDX_SITE_INFO_USE` (`site_id`,`info_key_use`),
  KEY `IDX_SORT` (`info_sort`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;