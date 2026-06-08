/*
 Navicat Premium Dump SQL

 Source Server         : localhost
 Source Server Type    : MySQL
 Source Server Version : 80027 (8.0.27)
 Source Host           : localhost:3306
 Source Schema         : pet_hospital

 Target Server Type    : MySQL
 Target Server Version : 80027 (8.0.27)
 File Encoding         : 65001

 Date: 08/06/2026 16:50:02
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for disease_medication
-- ----------------------------
DROP TABLE IF EXISTS `disease_medication`;
CREATE TABLE `disease_medication`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `disease_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `medication_id` bigint NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `medication_id`(`medication_id` ASC) USING BTREE,
  CONSTRAINT `disease_medication_ibfk_1` FOREIGN KEY (`medication_id`) REFERENCES `medication` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 35 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '病情药品映射' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of disease_medication
-- ----------------------------
INSERT INTO `disease_medication` VALUES (1, '皮肤病', 10);
INSERT INTO `disease_medication` VALUES (2, '皮肤病', 2);
INSERT INTO `disease_medication` VALUES (3, '皮肤病', 11);
INSERT INTO `disease_medication` VALUES (4, '感冒发烧', 1);
INSERT INTO `disease_medication` VALUES (5, '感冒发烧', 20);
INSERT INTO `disease_medication` VALUES (6, '感冒发烧', 21);
INSERT INTO `disease_medication` VALUES (7, '寄生虫', 6);
INSERT INTO `disease_medication` VALUES (8, '寄生虫', 7);
INSERT INTO `disease_medication` VALUES (9, '寄生虫', 8);
INSERT INTO `disease_medication` VALUES (10, '寄生虫', 9);
INSERT INTO `disease_medication` VALUES (11, '腹泻呕吐', 22);
INSERT INTO `disease_medication` VALUES (12, '腹泻呕吐', 23);
INSERT INTO `disease_medication` VALUES (13, '腹泻呕吐', 24);
INSERT INTO `disease_medication` VALUES (14, '骨折外伤', 25);
INSERT INTO `disease_medication` VALUES (15, '骨折外伤', 26);
INSERT INTO `disease_medication` VALUES (16, '骨折外伤', 2);
INSERT INTO `disease_medication` VALUES (17, '骨折外伤', 31);
INSERT INTO `disease_medication` VALUES (18, '术后护理', 4);
INSERT INTO `disease_medication` VALUES (19, '术后护理', 2);
INSERT INTO `disease_medication` VALUES (20, '术后护理', 13);
INSERT INTO `disease_medication` VALUES (21, '耳螨中耳炎', 12);
INSERT INTO `disease_medication` VALUES (22, '耳螨中耳炎', 6);
INSERT INTO `disease_medication` VALUES (23, '耳螨中耳炎', 14);
INSERT INTO `disease_medication` VALUES (24, '口腔炎', 15);
INSERT INTO `disease_medication` VALUES (25, '口腔炎', 27);
INSERT INTO `disease_medication` VALUES (26, '口腔炎', 28);
INSERT INTO `disease_medication` VALUES (27, '疫苗注射', 16);
INSERT INTO `disease_medication` VALUES (28, '疫苗注射', 17);
INSERT INTO `disease_medication` VALUES (29, '疫苗注射', 18);
INSERT INTO `disease_medication` VALUES (30, '疫苗注射', 19);
INSERT INTO `disease_medication` VALUES (31, '常规体检', 29);
INSERT INTO `disease_medication` VALUES (32, '常规体检', 25);
INSERT INTO `disease_medication` VALUES (33, '常规体检', 23);
INSERT INTO `disease_medication` VALUES (34, '常规体检', 30);

-- ----------------------------
-- Table structure for medication
-- ----------------------------
DROP TABLE IF EXISTS `medication`;
CREATE TABLE `medication`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `category` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '抗生素/消炎/驱虫/疫苗/外用/营养/其他',
  `description` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `usage_instruction` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '用法用量',
  `unit_price` decimal(10, 2) NULL DEFAULT 0.00,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 33 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '药品目录' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of medication
-- ----------------------------
INSERT INTO `medication` VALUES (1, '阿莫西林', '抗生素', '广谱青霉素类抗生素', '口服，每日2次，按体重5-10mg/kg', 35.00);
INSERT INTO `medication` VALUES (2, '头孢氨苄', '抗生素', '第一代头孢菌素', '口服，每日2次，按体重15mg/kg', 48.00);
INSERT INTO `medication` VALUES (3, '恩诺沙星', '抗生素', '氟喹诺酮类抗菌药', '口服/注射，每日1次', 55.00);
INSERT INTO `medication` VALUES (4, '美洛昔康', '消炎', '非甾体抗炎药，用于关节炎', '口服，每日1次，按体重0.1mg/kg', 62.00);
INSERT INTO `medication` VALUES (5, '泼尼松龙', '消炎', '糖皮质激素类抗炎药', '口服，每日1-2次，遵医嘱', 40.00);
INSERT INTO `medication` VALUES (6, '伊维菌素', '驱虫', '广谱抗寄生虫药', '皮下注射/口服，每2周1次', 28.00);
INSERT INTO `medication` VALUES (7, '吡喹酮片', '驱虫', '抗绦虫、吸虫', '口服，单次按体重5mg/kg', 22.00);
INSERT INTO `medication` VALUES (8, '芬苯达唑', '驱虫', '广谱驱虫，蛔虫钩虫鞭虫', '口服，连续3天', 18.00);
INSERT INTO `medication` VALUES (9, '福来恩滴剂', '驱虫', '外用驱蚤、蜱虫', '每月1次，滴于肩胛骨间皮肤', 85.00);
INSERT INTO `medication` VALUES (10, '皮炎平软膏', '外用', '用于皮肤炎症、湿疹', '外用，每日涂抹患处2-3次', 15.00);
INSERT INTO `medication` VALUES (11, '酮康唑洗剂', '外用', '抗真菌洗剂，用于皮肤癣菌', '外用，每周洗浴2次', 38.00);
INSERT INTO `medication` VALUES (12, '耳康滴耳液', '外用', '治疗耳螨、中耳炎', '滴耳，每日2次，每次2-3滴', 32.00);
INSERT INTO `medication` VALUES (13, '碘伏消毒液', '外用', '皮肤消毒、伤口处理', '外用，涂抹伤口周围', 12.00);
INSERT INTO `medication` VALUES (14, '氧氟沙星滴耳液', '外用', '抗生素滴耳液', '滴耳，每日2-3次', 28.00);
INSERT INTO `medication` VALUES (15, '口腔炎喷雾', '外用', '口腔溃疡、牙龈炎', '喷患处，每日3-4次', 36.00);
INSERT INTO `medication` VALUES (16, '狂犬疫苗', '疫苗', '预防狂犬病', '皮下注射，每年1次', 120.00);
INSERT INTO `medication` VALUES (17, '猫三联疫苗', '疫苗', '预防猫瘟、杯状、疱疹病毒', '皮下注射，首免2针，后每年1次', 180.00);
INSERT INTO `medication` VALUES (18, '犬五联疫苗', '疫苗', '预防犬瘟、细小等5种病', '皮下注射，首免3针，后每年1次', 200.00);
INSERT INTO `medication` VALUES (19, '犬八联疫苗', '疫苗', '预防犬8种常见传染病', '皮下注射，首免3针，后每年1次', 280.00);
INSERT INTO `medication` VALUES (20, '双黄连', '其他', '清热解毒中药制剂', '口服，每日3次', 25.00);
INSERT INTO `medication` VALUES (21, '布洛芬混悬液', '其他', '解热镇痛', '口服，按体重遵医嘱', 30.00);
INSERT INTO `medication` VALUES (22, '蒙脱石散', '其他', '止泻、保护肠道黏膜', '口服，每日2-3次', 20.00);
INSERT INTO `medication` VALUES (23, '益生菌粉', '营养', '调节肠道菌群', '拌入食物/饮水中，每日1次', 45.00);
INSERT INTO `medication` VALUES (24, '奥美拉唑', '其他', '抑制胃酸、止吐', '口服，每日1次', 55.00);
INSERT INTO `medication` VALUES (25, '钙片', '营养', '补钙强骨', '口服，每日1片', 68.00);
INSERT INTO `medication` VALUES (26, '云南白药', '其他', '活血化瘀、止血', '外用/口服，遵医嘱', 42.00);
INSERT INTO `medication` VALUES (27, '甲硝唑片', '抗生素', '抗厌氧菌、滴虫', '口服，每日2次', 25.00);
INSERT INTO `medication` VALUES (28, '维生素B族', '营养', '补充B族维生素', '口服，每日1片', 35.00);
INSERT INTO `medication` VALUES (29, '复合维生素', '营养', '综合补充维生素矿物质', '口服，每日1片', 58.00);
INSERT INTO `medication` VALUES (30, '鱼油软胶囊', '营养', 'Omega-3脂肪酸补充', '口服，每日1-2粒', 88.00);
INSERT INTO `medication` VALUES (31, '绷带套装', '外用', '弹性绷带+纱布+胶带', '外伤包扎使用', 22.00);
INSERT INTO `medication` VALUES (32, '镇静安神片', '其他', '缓解宠物焦虑、紧张', '口服，每日1-2次，遵医嘱', 48.00);

-- ----------------------------
-- Table structure for pet_info
-- ----------------------------
DROP TABLE IF EXISTS `pet_info`;
CREATE TABLE `pet_info`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `pet_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `type_id` bigint NOT NULL,
  `gender` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '公/母/未知',
  `age` int NULL DEFAULT 0 COMMENT '年龄（月）',
  `color` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '',
  `photo_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '照片URL路径',
  `health_status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '健康' COMMENT '健康/待诊/治疗中/已绝育',
  `is_neutered` tinyint(1) NULL DEFAULT 0 COMMENT '是否绝育',
  `is_in_heat` tinyint(1) NULL DEFAULT 0 COMMENT '是否发情期',
  `medical_history` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '过往病史',
  `current_treatment` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '当前治疗情况',
  `is_adoptable` tinyint(1) NULL DEFAULT 0 COMMENT '可领养（残疾宠物）',
  `is_purchasable` tinyint(1) NULL DEFAULT 0 COMMENT '可购买（健康宠物）',
  `price` decimal(10, 2) NULL DEFAULT 0.00 COMMENT '购买价格',
  `status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '在院' COMMENT '在院/已领养/已售出',
  `created_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `type_id`(`type_id` ASC) USING BTREE,
  CONSTRAINT `pet_info_ibfk_1` FOREIGN KEY (`type_id`) REFERENCES `pet_type` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 16 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '宠物信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pet_info
-- ----------------------------
INSERT INTO `pet_info` VALUES (1, '小柴', 1, '公', 8, '赤色', '/upload/45419545.png', '健康', 0, 0, '', '', 0, 1, 3800.00, '在院', '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_info` VALUES (2, '团团', 10, '母', 6, '蓝灰色', '/upload/663eec5c.png', '健康', 0, 0, '', '', 0, 1, 4200.00, '在院', '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_info` VALUES (3, '棉花糖', 19, '母', 4, '白色', '/upload/0bae6675.png', '健康', 0, 0, '', '', 0, 1, 280.00, '已售出', '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_info` VALUES (4, '胖胖', 21, '公', 2, '金黄色', '/upload/3aa4410a.png', '健康', 0, 0, '', '', 0, 1, 88.00, '在院', '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_info` VALUES (5, '小太阳', 16, '公', 10, '黄绿色', '/upload/f2d6af82.png', '健康', 0, 1, '', '', 0, 1, 580.00, '在院', '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_info` VALUES (6, '布丁', 1, '母', 12, '黑色', '/upload/6b6b48be.png', '已绝育', 1, 0, '2025年曾患皮肤病，已治愈', '', 0, 1, 3500.00, '在院', '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_info` VALUES (7, '奶盖', 10, '公', 3, '乳白色', '/upload/a181db81.png', '待诊', 0, 0, '右后腿轻微跛行', '正在观察，每日热敷', 1, 0, 0.00, '在院', '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_info` VALUES (8, '蹦蹦', 19, '公', 5, '棕色', '/upload/19a58cca.png', '治疗中', 0, 0, '左耳感染耳螨', '耳康滴耳液每日2次', 1, 0, 0.00, '已领养', '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_info` VALUES (9, '樱桃', 16, '母', 7, '灰色', '/upload/8ba94abb.png', '已绝育', 1, 0, '2025年翅膀受伤已痊愈', '', 0, 1, 520.00, '在院', '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_info` VALUES (10, '豆豆', 1, '公', 36, '赤色', '/upload/7639dcf7.png', '治疗中', 0, 0, '老年犬，患关节炎', '美洛昔康止痛+钙片补充', 0, 0, 0.00, '在院', '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_info` VALUES (11, '雪球', 19, '母', 3, '纯白', '/upload/f7d9ef95.png', '待诊', 0, 0, '食欲不振，疑似消化问题', '益生菌调理观察', 1, 0, 0.00, '在院', '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_info` VALUES (12, '乐乐', 4, '公', 5, '棕色', '/upload/20610273.png', '健康', 0, 0, '', '', 0, 1, 2500.00, '在院', '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_info` VALUES (13, '喵酱', 12, '母', 4, '橘白', '/upload/22d9d0cd.png', '健康', 0, 0, '', '', 0, 0, 0.00, '在院', '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_info` VALUES (14, '小蓝', 16, '公', 3, '蓝色', '/upload/fadd0b97.png', '健康', 0, 0, '', '', 0, 1, 120.00, '在院', '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_info` VALUES (15, '花花', 22, '母', 2, '三花色', '/upload/b57ab3f2.png', '健康', 0, 0, '', '', 0, 1, 150.00, '在院', '2026-06-08 16:28:28', '2026-06-08 16:28:28');

-- ----------------------------
-- Table structure for pet_order
-- ----------------------------
DROP TABLE IF EXISTS `pet_order`;
CREATE TABLE `pet_order`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `order_no` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '订单编号',
  `user_id` bigint NOT NULL,
  `pet_id` bigint NOT NULL,
  `order_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'ADOPTION/PURCHASE',
  `amount` decimal(10, 2) NULL DEFAULT 0.00,
  `status` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT 'PENDING_PAYMENT' COMMENT 'PENDING_PAYMENT/PAID/COMPLETED/CANCELLED',
  `profile_id` bigint NULL DEFAULT NULL COMMENT '下单时使用的个人信息ID',
  `created_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `order_no`(`order_no` ASC) USING BTREE,
  INDEX `user_id`(`user_id` ASC) USING BTREE,
  INDEX `pet_id`(`pet_id` ASC) USING BTREE,
  INDEX `profile_id`(`profile_id` ASC) USING BTREE,
  CONSTRAINT `pet_order_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `sys_user` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `pet_order_ibfk_2` FOREIGN KEY (`pet_id`) REFERENCES `pet_info` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `pet_order_ibfk_3` FOREIGN KEY (`profile_id`) REFERENCES `user_profile` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '订单表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pet_order
-- ----------------------------
INSERT INTO `pet_order` VALUES (1, 'XH20260608164655DEDB', 1, 3, 'PURCHASE', 280.00, 'COMPLETED', 1, '2026-06-08 16:46:55');
INSERT INTO `pet_order` VALUES (2, 'XH202606081647229C58', 1, 8, 'ADOPTION', 0.00, 'COMPLETED', 2, '2026-06-08 16:47:22');

-- ----------------------------
-- Table structure for pet_type
-- ----------------------------
DROP TABLE IF EXISTS `pet_type`;
CREATE TABLE `pet_type`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `type_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `category` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '犬/猫/鸟/其他',
  `description` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '',
  `image_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '图片URL路径',
  `created_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 104 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '宠物类型表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pet_type
-- ----------------------------
INSERT INTO `pet_type` VALUES (1, '中华田园犬', '犬', '忠诚护主，体质强健，最接地气的本土犬种。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (2, '柴犬', '犬', '日本古老犬种，性格忠诚活泼，标志性卷尾和豆豆眉。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (3, '哈士奇', '犬', '西伯利亚雪橇犬，外表帅气内心逗比，精力旺盛。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (4, '金毛犬', '犬', '金毛寻回犬，性格温顺友善，家庭伴侣犬首选。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (5, '拉布拉多', '犬', '拉布拉多寻回犬，导盲犬首选，聪明温和。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (6, '柯基', '犬', '威尔士柯基犬，小短腿大屁股，活泼聪明。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (7, '泰迪', '犬', '贵宾犬可爱造型，卷毛小巧，聪明粘人。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (8, '比熊', '犬', '棉花糖般的白色卷毛，活泼可爱不掉毛。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (9, '萨摩耶', '犬', '微笑天使，通体雪白，性格温顺友善。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (10, '博美', '犬', '体型小巧的狐狸犬，毛茸茸像小球，活泼机敏。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (11, '法斗', '犬', '法国斗牛犬，蝙蝠耳憨态可掬，适合公寓饲养。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (12, '英斗', '犬', '英国斗牛犬，满脸褶子表情包，沉稳忠诚。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (13, '边牧', '犬', '边境牧羊犬，智商犬类第一，敏捷灵活。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (14, '德牧', '犬', '德国牧羊犬，警犬之王，忠诚勇敢护主。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (15, '秋田犬', '犬', '日本国犬，忠犬八公原型，沉稳高贵。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (16, '巴哥', '犬', '巴哥犬，满脸褶子无辜脸，温顺粘人。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (17, '雪纳瑞', '犬', '小胡子造型独特，不掉毛，聪明活泼。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (18, '马尔济斯', '犬', '纯白长毛小精灵，优雅温顺，贵族犬种。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (19, '约克夏', '犬', '丝质长毛小可爱，体型小胆子大。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (20, '吉娃娃', '犬', '世界上最小的犬种，大眼睛苹果头。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (21, '杜宾', '犬', '体型优美气质高贵，优秀护卫犬。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (22, '松狮', '犬', '蓝紫色舌头，像毛茸茸的小熊，性格独立。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (23, '阿拉斯加', '犬', '大型雪橇犬，毛量丰厚，憨厚亲人。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (24, '中华田园猫', '猫', '体质好不挑食，花色多样，本土最普遍的猫。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (25, '英短蓝猫', '猫', '英国短毛猫蓝色系，圆脸圆眼，温顺安静。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (26, '英短蓝白', '猫', '蓝白双色英国短毛，粉鼻子蓝眼睛。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (27, '英短银渐层', '猫', '银色渐变毛色，自带眼线，气质优雅。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (28, '美短虎斑', '猫', '美国短毛虎斑纹，体格健壮，独立友善。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (29, '布偶猫', '猫', '仙女颜值，蓝眼重点色，性格像狗一样粘人。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (30, '暹罗猫', '猫', '泰国皇室猫种，蓝眼挖煤脸，活泼话多。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (31, '加菲猫', '猫', '异国短毛猫，扁脸大眼呆萌表情包。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (32, '金渐层', '猫', '金色渐变英国短毛，贵气十足，圆润可爱。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (33, '银点', '猫', '银色重点色英短，蓝眼白毛仙气飘飘。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (34, '蓝猫', '猫', '俄罗斯蓝猫，灰蓝色短毛翡翠绿眼。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (35, '矮脚猫', '猫', '曼基康矮脚猫，短腿萌物，跑起来像小火车。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (36, '豹猫', '猫', '家养合法豹猫，身上有豹纹斑点，野性美。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (37, '曼基康', '猫', '短腿猫始祖，腿短身长，活泼好动。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (38, '波斯猫', '猫', '长毛扁脸贵妇猫，性格高冷优雅。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (39, '无毛猫', '猫', '斯芬克斯猫，全身无毛，性格粘人温暖。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (40, '卷耳猫', '猫', '美国卷耳猫，耳朵向后优雅翻卷。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (41, '折耳猫', '猫', '苏格兰折耳猫，耳朵前折趴着像小精灵。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (42, '垂耳兔', '兔', '耳朵柔软下垂，性格温驯黏人，室内饲养首选。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (43, '侏儒兔', '兔', '体型最小的兔种之一，圆脸短耳萌态十足。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (44, '安哥拉兔', '兔', '长毛兔种，毛量惊人，像一团会动的棉花糖。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (45, '狮子兔', '兔', '头部周围有鬃毛，像小狮子一样威风可爱。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (46, '道奇兔', '兔', '荷兰道奇兔，黑白分明，穿着小燕尾服。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (47, '肉兔', '兔', '大白兔，体型较大，性格温顺，饲养简单。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (48, '猫猫兔', '猫', '长毛垂耳兔，脸像猫咪，毛茸茸的温柔精灵。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (49, '海棠兔', '兔', '眼部有黑眼圈像熊猫，也叫熊猫兔。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (50, '金丝熊', '小型萌宠', '叙利亚仓鼠，体型最大的仓鼠，毛色金黄性格温和。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (51, '三线仓鼠', '小型萌宠', '背部三条黑线，体型小巧，最常见的宠物仓鼠。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (52, '一线仓鼠', '小型萌宠', '背部一条线，比三线稍大，性格温顺。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (53, '布丁仓鼠', '小型萌宠', '奶黄色像布丁一样，圆滚滚超级可爱。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (54, '银狐仓鼠', '小型萌宠', '纯白毛色，银狐般美丽，性格温和亲人。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (55, '老公公仓鼠', '小型萌宠', '长胡须像老公公，体型最小，行动敏捷。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (56, '豚鼠', '小型萌宠', '荷兰猪/天竺鼠，圆滚滚无尾，叫声可爱。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (57, '龙猫', '小型萌宠', '毛丝鼠，精灵般大耳朵，毛发柔软浓密。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (58, '魔王松鼠', '小型萌宠', '体型较大的宠物松鼠，聪明亲人，冬季耳尖长毛。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (59, '红腹松鼠', '小型萌宠', '腹部红色，活泼好动，与人亲近。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (60, '通心粉鼠', '小型萌宠', '尾巴像通心粉一样胖胖的，沙漠小精灵。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (61, '沙鼠', '小型萌宠', '蒙古沙鼠，好动好奇，善于挖掘。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (62, '八齿鼠', '小型萌宠', '南美小型啮齿，聪明亲人，善于发声交流。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (63, '蜜袋鼯', '小型萌宠', '会滑翔的小飞鼠，大眼睛超萌，夜间活跃。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (64, '非洲迷你刺猬', '小型萌宠', '体型只有手掌大，腹白背刺，夜间小精灵。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (65, '安格鲁宠物貂', '小型萌宠', '身体细长好动贪玩，好奇心旺盛的毛绒精灵。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (66, '玄凤鹦鹉', '鸟', '澳洲小型凤头鹦鹉，脸颊红色圆斑，聪明亲人。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (67, '虎皮鹦鹉', '鸟', '体型小巧色彩丰富，最适合新手饲养的入门鸟。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (68, '牡丹鹦鹉', '鸟', '爱情鸟，成双成对，羽毛艳丽多彩。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (69, '小太阳鹦鹉', '鸟', '绿色小鹦鹉，亲人粘人，阳光般温暖活泼。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (70, '金丝雀', '鸟', '鸣声婉转动听，羽毛金黄艳丽，观赏性极佳。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (71, '百灵鸟', '鸟', '草原歌王，鸣啭多变悦耳，善于模仿。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (72, '八哥', '鸟', '善学人语，聪明伶俐，中国传统笼养鸟。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (73, '鹩哥', '鸟', '学舌能力最强的鸟之一，嗓音清亮。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (74, '白文鸟', '鸟', '纯白如雪的小文鸟，温顺可爱易繁殖。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (75, '灰文鸟', '鸟', '灰白相间，嘴红如珊瑚，乖巧亲人。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (76, '珍珠鸟', '鸟', '体型最小的宠物鸟之一，脸颊有珍珠斑。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (77, '观赏鸽', '鸟', '羽毛华丽多彩，姿态优雅，和平的象征。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (78, '矮脚观赏鸡', '鸟', '体型迷你，羽毛漂亮，庭院观赏新宠。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (79, '珍珠鸡', '鸟', '羽毛有珍珠斑点，可观赏可食用。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (80, '中华草龟', '爬行/两栖', '本土最常见的宠物龟，寓意长寿吉祥。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (81, '巴西红耳龟', '爬行/两栖', '红耳龟，适应性强，饲养简单寿命长。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (82, '麝香龟', '爬行/两栖', '体型小巧，受惊时散发麝香味，水栖龟。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (83, '豹纹守宫', '爬行/两栖', '最受欢迎的宠物壁虎，温顺易养，花色多样。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (84, '鬃狮蜥', '爬行/两栖', '性格温顺不咬人，会挥手打招呼，爬宠入门首选。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (85, '玉米蛇', '爬行/两栖', '颜色多变小巧温顺，最受欢迎的宠物蛇。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (86, '角蛙', '爬行/两栖', '圆滚滚大嘴蛙，像宠物小精灵，呆萌好养。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (87, '东方蝾螈', '爬行/两栖', '国产水栖蝾螈，黑色身体橘红肚皮，水缸宠物。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (88, '金鱼', '鱼', '中国传统观赏鱼，品种繁多色彩绚丽。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (89, '锦鲤', '鱼', '日本锦鲤，色彩斑斓体型优美，庭院王者。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (90, '斗鱼', '鱼', '泰国斗鱼，鳍大如裙色彩绚丽，一缸一条。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (91, '孔雀鱼', '鱼', '百万鱼，繁殖力强，尾巴像孔雀开屏。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (92, '斑马鱼', '鱼', '蓝银色条纹如斑马，易养好繁殖。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (93, '红绿灯鱼', '鱼', '身体有红蓝荧光条，群游效果梦幻。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (94, '龙鱼', '鱼', '亚洲龙鱼，霸气威严，风水招财神鱼。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (95, '玛丽鱼', '鱼', '胎生鱼，体色多样，温和好养。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (96, '月光鱼', '鱼', '体色如月光银白，小巧温和易繁殖。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (97, '蝈蝈', '虫', '鸣声响亮清脆，中国传统鸣虫，夏日之声。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (98, '蛐蛐', '虫', '斗蟋蟀传统文化，鸣声悦耳，好斗勇猛。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (99, '观赏虾', '虫', '樱花虾、极火虾等，草缸精灵颜色艳丽。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (100, '观赏蟹', '虫', '辣椒蟹、恶魔蟹等，小巧可爱易饲养。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (101, '白玉蜗牛', '虫', '通体雪白如玉，触角萌萌，懒洋洋的桌面宠物。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (102, '智利火玫瑰蜘蛛', '虫', '毛茸茸的捕鸟蛛，性格温顺颜色艳丽，爬宠入门首选。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');
INSERT INTO `pet_type` VALUES (103, '雨林蝎', '虫', '亚洲雨林蝎，体型威武钳子大，但毒性弱较安全。', NULL, '2026-06-08 16:28:28', '2026-06-08 16:28:28');

-- ----------------------------
-- Table structure for prescription
-- ----------------------------
DROP TABLE IF EXISTS `prescription`;
CREATE TABLE `prescription`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `pet_id` bigint NOT NULL,
  `medication_id` bigint NOT NULL,
  `dosage` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '剂量',
  `frequency` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '频次',
  `start_date` date NULL DEFAULT NULL,
  `end_date` date NULL DEFAULT NULL,
  `notes` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `created_by` bigint NULL DEFAULT NULL COMMENT '开方医生ID',
  `created_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `pet_id`(`pet_id` ASC) USING BTREE,
  INDEX `medication_id`(`medication_id` ASC) USING BTREE,
  INDEX `created_by`(`created_by` ASC) USING BTREE,
  CONSTRAINT `prescription_ibfk_1` FOREIGN KEY (`pet_id`) REFERENCES `pet_info` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `prescription_ibfk_2` FOREIGN KEY (`medication_id`) REFERENCES `medication` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `prescription_ibfk_3` FOREIGN KEY (`created_by`) REFERENCES `sys_user` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '处方表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of prescription
-- ----------------------------
INSERT INTO `prescription` VALUES (1, 1, 23, '每次一包', '每日2次', '2026-06-08', '2026-06-30', '吃完3周复诊', 1, '2026-06-08 16:48:29');

-- ----------------------------
-- Table structure for sys_user
-- ----------------------------
DROP TABLE IF EXISTS `sys_user`;
CREATE TABLE `sys_user`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `nickname` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `role` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'USER' COMMENT 'ADMIN/USER',
  `created_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `username`(`username` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '用户表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_user
-- ----------------------------
INSERT INTO `sys_user` VALUES (1, 'admin', '$2b$12$GsOScIztXOdhYsUNftTmMOdFkm/T1NLH/KlwPSeCW81bmnlhMV3Ga', '小黑院长', 'ADMIN', '2026-06-08 16:28:28');
INSERT INTO `sys_user` VALUES (2, 'user1', '$2b$12$8kfn.FOHLbeaBjd3QZDlZu5ec7xyGLomRhWE3rUMr0spO/ol4PKEW', '宠物爱好者', 'USER', '2026-06-08 16:28:28');

-- ----------------------------
-- Table structure for user_profile
-- ----------------------------
DROP TABLE IF EXISTS `user_profile`;
CREATE TABLE `user_profile`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` bigint NOT NULL,
  `real_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '真实姓名',
  `phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '电话',
  `occupation` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '职业',
  `address` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '家庭住址',
  `employment_status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '待业/就业中',
  `created_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `user_id`(`user_id` ASC) USING BTREE,
  CONSTRAINT `user_profile_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `sys_user` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '用户资料表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of user_profile
-- ----------------------------
INSERT INTO `user_profile` VALUES (1, 1, 'xi dong', '960328', '学生', '翻斗花园2002', '就业中', '2026-06-08 16:46:55');
INSERT INTO `user_profile` VALUES (2, 1, 'xi dong', '960328', '12312', '21312321', '就业中', '2026-06-08 16:47:22');

SET FOREIGN_KEY_CHECKS = 1;
