CREATE TABLE `end_user_trigger` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `site_id` bigint NOT NULL COMMENT 'site.id',
  `old_user_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '이전 site_users_id.users_id',
  `user_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '현재 site_users_id.users_id',
  `shoot` int NOT NULL DEFAULT '0',
  `updated_at` datetime NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UNI_UPD_TYPE_N_USER` (`site_id`,`old_user_id`,`user_id`) USING BTREE,
  KEY `updated_at` (`updated_at`) USING BTREE,
  KEY `idx_site_id_user_id` (`site_id`,`user_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=2335751 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin ROW_FORMAT=DYNAMIC COMMENT='고객 정보 변경 트리거 활용 테이블';