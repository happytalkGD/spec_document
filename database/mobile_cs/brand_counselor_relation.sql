CREATE TABLE `brand_counselor_relation` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT 'id',
  `brand_id` int NOT NULL COMMENT 'brand.id',
  `source_site_id` bigint NOT NULL COMMENT '현재 site.id',
  `target_site_id` bigint NOT NULL COMMENT '전환 site.id',
  `source_user_id` int NOT NULL COMMENT '현재 users.id',
  `target_user_id` int NOT NULL COMMENT '전환 users.id',
  `is_switched` char(1) COLLATE utf8mb4_bin NOT NULL DEFAULT 'N' COMMENT '브랜드 전환 이력',
  `sort_order` int NOT NULL COMMENT '순서',
  `reg_date` datetime NOT NULL COMMENT '생성일자',
  `modify_date` datetime DEFAULT NULL COMMENT '수정일자',
  PRIMARY KEY (`id`),
  KEY `idx_brand_source_users_id` (`brand_id`,`source_site_id`,`source_user_id`),
  KEY `idx_brand_target_users_id` (`brand_id`,`target_site_id`,`target_user_id`),
  KEY `idx_source_target` (`source_site_id`,`target_site_id`,`source_user_id`,`target_user_id`) COMMENT '프론트에서 브랜드 전환 이벤트 발생 시 프론트에서 보낸 정보, DB 저장된 정보를 비교 할 때 사용'
) ENGINE=InnoDB AUTO_INCREMENT=658 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin COMMENT='브랜드-상담원-상담원 연결';