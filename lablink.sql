/*
 Navicat Premium Dump SQL

 Source Server         : lablink
 Source Server Type    : MySQL
 Source Server Version : 80408 (8.4.8)
 Source Host           : localhost:3306
 Source Schema         : recommend_job

 Target Server Type    : MySQL
 Target Server Version : 80408 (8.4.8)
 File Encoding         : 65001

 Date: 05/04/2026 16:10:49
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for auth_group
-- ----------------------------
DROP TABLE IF EXISTS `auth_group`;
CREATE TABLE `auth_group`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `name`(`name` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of auth_group
-- ----------------------------

-- ----------------------------
-- Table structure for auth_group_permissions
-- ----------------------------
DROP TABLE IF EXISTS `auth_group_permissions`;
CREATE TABLE `auth_group_permissions`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `group_id` int NOT NULL,
  `permission_id` int NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `auth_group_permissions_group_id_permission_id_0cd325b0_uniq`(`group_id` ASC, `permission_id` ASC) USING BTREE,
  INDEX `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm`(`permission_id` ASC) USING BTREE,
  CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of auth_group_permissions
-- ----------------------------

-- ----------------------------
-- Table structure for auth_permission
-- ----------------------------
DROP TABLE IF EXISTS `auth_permission`;
CREATE TABLE `auth_permission`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `content_type_id` int NOT NULL,
  `codename` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `auth_permission_content_type_id_codename_01ab375a_uniq`(`content_type_id` ASC, `codename` ASC) USING BTREE,
  CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 161 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of auth_permission
-- ----------------------------
INSERT INTO `auth_permission` VALUES (85, 'Can add log entry', 1, 'add_logentry');
INSERT INTO `auth_permission` VALUES (86, 'Can change log entry', 1, 'change_logentry');
INSERT INTO `auth_permission` VALUES (87, 'Can delete log entry', 1, 'delete_logentry');
INSERT INTO `auth_permission` VALUES (88, 'Can view log entry', 1, 'view_logentry');
INSERT INTO `auth_permission` VALUES (89, 'Can add permission', 2, 'add_permission');
INSERT INTO `auth_permission` VALUES (90, 'Can change permission', 2, 'change_permission');
INSERT INTO `auth_permission` VALUES (91, 'Can delete permission', 2, 'delete_permission');
INSERT INTO `auth_permission` VALUES (92, 'Can view permission', 2, 'view_permission');
INSERT INTO `auth_permission` VALUES (93, 'Can add group', 3, 'add_group');
INSERT INTO `auth_permission` VALUES (94, 'Can change group', 3, 'change_group');
INSERT INTO `auth_permission` VALUES (95, 'Can delete group', 3, 'delete_group');
INSERT INTO `auth_permission` VALUES (96, 'Can view group', 3, 'view_group');
INSERT INTO `auth_permission` VALUES (97, 'Can add user', 4, 'add_user');
INSERT INTO `auth_permission` VALUES (98, 'Can change user', 4, 'change_user');
INSERT INTO `auth_permission` VALUES (99, 'Can delete user', 4, 'delete_user');
INSERT INTO `auth_permission` VALUES (100, 'Can view user', 4, 'view_user');
INSERT INTO `auth_permission` VALUES (101, 'Can add content type', 5, 'add_contenttype');
INSERT INTO `auth_permission` VALUES (102, 'Can change content type', 5, 'change_contenttype');
INSERT INTO `auth_permission` VALUES (103, 'Can delete content type', 5, 'delete_contenttype');
INSERT INTO `auth_permission` VALUES (104, 'Can view content type', 5, 'view_contenttype');
INSERT INTO `auth_permission` VALUES (105, 'Can add session', 6, 'add_session');
INSERT INTO `auth_permission` VALUES (106, 'Can change session', 6, 'change_session');
INSERT INTO `auth_permission` VALUES (107, 'Can delete session', 6, 'delete_session');
INSERT INTO `auth_permission` VALUES (108, 'Can view session', 6, 'view_session');
INSERT INTO `auth_permission` VALUES (109, 'Can add 实验室资源', 21, 'add_labresource');
INSERT INTO `auth_permission` VALUES (110, 'Can change 实验室资源', 21, 'change_labresource');
INSERT INTO `auth_permission` VALUES (111, 'Can delete 实验室资源', 21, 'delete_labresource');
INSERT INTO `auth_permission` VALUES (112, 'Can view 实验室资源', 21, 'view_labresource');
INSERT INTO `auth_permission` VALUES (113, 'Can add 课题组资料', 18, 'add_labfile');
INSERT INTO `auth_permission` VALUES (114, 'Can change 课题组资料', 18, 'change_labfile');
INSERT INTO `auth_permission` VALUES (115, 'Can delete 课题组资料', 18, 'delete_labfile');
INSERT INTO `auth_permission` VALUES (116, 'Can view 课题组资料', 18, 'view_labfile');
INSERT INTO `auth_permission` VALUES (117, 'Can add 留言板主帖', 13, 'add_boardthread');
INSERT INTO `auth_permission` VALUES (118, 'Can change 留言板主帖', 13, 'change_boardthread');
INSERT INTO `auth_permission` VALUES (119, 'Can delete 留言板主帖', 13, 'delete_boardthread');
INSERT INTO `auth_permission` VALUES (120, 'Can view 留言板主帖', 13, 'view_boardthread');
INSERT INTO `auth_permission` VALUES (121, 'Can add 课题组', 12, 'add_lab');
INSERT INTO `auth_permission` VALUES (122, 'Can change 课题组', 12, 'change_lab');
INSERT INTO `auth_permission` VALUES (123, 'Can delete 课题组', 12, 'delete_lab');
INSERT INTO `auth_permission` VALUES (124, 'Can view 课题组', 12, 'view_lab');
INSERT INTO `auth_permission` VALUES (125, 'Can add 资源库AI分析', 22, 'add_labresourceaianalysis');
INSERT INTO `auth_permission` VALUES (126, 'Can change 资源库AI分析', 22, 'change_labresourceaianalysis');
INSERT INTO `auth_permission` VALUES (127, 'Can delete 资源库AI分析', 22, 'delete_labresourceaianalysis');
INSERT INTO `auth_permission` VALUES (128, 'Can view 资源库AI分析', 22, 'view_labresourceaianalysis');
INSERT INTO `auth_permission` VALUES (129, 'Can add 留言回复', 14, 'add_boardreply');
INSERT INTO `auth_permission` VALUES (130, 'Can change 留言回复', 14, 'change_boardreply');
INSERT INTO `auth_permission` VALUES (131, 'Can delete 留言回复', 14, 'delete_boardreply');
INSERT INTO `auth_permission` VALUES (132, 'Can view 留言回复', 14, 'view_boardreply');
INSERT INTO `auth_permission` VALUES (133, 'Can add 前台用户', 9, 'add_userlist');
INSERT INTO `auth_permission` VALUES (134, 'Can change 前台用户', 9, 'change_userlist');
INSERT INTO `auth_permission` VALUES (135, 'Can delete 前台用户', 9, 'delete_userlist');
INSERT INTO `auth_permission` VALUES (136, 'Can view 前台用户', 9, 'view_userlist');
INSERT INTO `auth_permission` VALUES (137, 'Can add 资源版本', 20, 'add_labresourceversion');
INSERT INTO `auth_permission` VALUES (138, 'Can change 资源版本', 20, 'change_labresourceversion');
INSERT INTO `auth_permission` VALUES (139, 'Can delete 资源版本', 20, 'delete_labresourceversion');
INSERT INTO `auth_permission` VALUES (140, 'Can view 资源版本', 20, 'view_labresourceversion');
INSERT INTO `auth_permission` VALUES (141, 'Can add 组会日程', 16, 'add_labmeeting');
INSERT INTO `auth_permission` VALUES (142, 'Can change 组会日程', 16, 'change_labmeeting');
INSERT INTO `auth_permission` VALUES (143, 'Can delete 组会日程', 16, 'delete_labmeeting');
INSERT INTO `auth_permission` VALUES (144, 'Can view 组会日程', 16, 'view_labmeeting');
INSERT INTO `auth_permission` VALUES (145, 'Can add 课题组成员', 15, 'add_labmembership');
INSERT INTO `auth_permission` VALUES (146, 'Can change 课题组成员', 15, 'change_labmembership');
INSERT INTO `auth_permission` VALUES (147, 'Can delete 课题组成员', 15, 'delete_labmembership');
INSERT INTO `auth_permission` VALUES (148, 'Can view 课题组成员', 15, 'view_labmembership');
INSERT INTO `auth_permission` VALUES (149, 'Can add 站内通知', 19, 'add_notification');
INSERT INTO `auth_permission` VALUES (150, 'Can change 站内通知', 19, 'change_notification');
INSERT INTO `auth_permission` VALUES (151, 'Can delete 站内通知', 19, 'delete_notification');
INSERT INTO `auth_permission` VALUES (152, 'Can view 站内通知', 19, 'view_notification');
INSERT INTO `auth_permission` VALUES (153, 'Can add 课题组任务', 17, 'add_labtask');
INSERT INTO `auth_permission` VALUES (154, 'Can change 课题组任务', 17, 'change_labtask');
INSERT INTO `auth_permission` VALUES (155, 'Can delete 课题组任务', 17, 'delete_labtask');
INSERT INTO `auth_permission` VALUES (156, 'Can view 课题组任务', 17, 'view_labtask');
INSERT INTO `auth_permission` VALUES (157, 'Can add 任务提交附件', 23, 'add_labtaskattachment');
INSERT INTO `auth_permission` VALUES (158, 'Can change 任务提交附件', 23, 'change_labtaskattachment');
INSERT INTO `auth_permission` VALUES (159, 'Can delete 任务提交附件', 23, 'delete_labtaskattachment');
INSERT INTO `auth_permission` VALUES (160, 'Can view 任务提交附件', 23, 'view_labtaskattachment');

-- ----------------------------
-- Table structure for auth_user
-- ----------------------------
DROP TABLE IF EXISTS `auth_user`;
CREATE TABLE `auth_user`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `password` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_login` datetime(6) NULL DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `first_name` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_name` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(254) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `username`(`username` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of auth_user
-- ----------------------------
INSERT INTO `auth_user` VALUES (1, 'pbkdf2_sha256$260000$2NPGJqSuDFR32RY9OHlNbO$c1q66npQG/jj7N83+BcROLcSzBPGF5Iz3mODCDbOGSM=', '2024-09-30 03:12:02.888152', 1, '1', '', '', '', 1, 1, '2024-09-30 02:41:01.589772');
INSERT INTO `auth_user` VALUES (2, 'pbkdf2_sha256$260000$4Z9sD8cpkAZpu7lmXK4kNx$Dxph1e5cxDIeDuvzC4W/uBeLvtpXiibpz2LxfJ/9X78=', '2026-04-05 05:09:38.555269', 1, 'admin', '', '', '12345@123.com', 1, 1, '2026-04-04 09:05:05.297038');

-- ----------------------------
-- Table structure for auth_user_groups
-- ----------------------------
DROP TABLE IF EXISTS `auth_user_groups`;
CREATE TABLE `auth_user_groups`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `group_id` int NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `auth_user_groups_user_id_group_id_94350c0c_uniq`(`user_id` ASC, `group_id` ASC) USING BTREE,
  INDEX `auth_user_groups_group_id_97559544_fk_auth_group_id`(`group_id` ASC) USING BTREE,
  CONSTRAINT `auth_user_groups_group_id_97559544_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `auth_user_groups_user_id_6a12ed8b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of auth_user_groups
-- ----------------------------

-- ----------------------------
-- Table structure for auth_user_user_permissions
-- ----------------------------
DROP TABLE IF EXISTS `auth_user_user_permissions`;
CREATE TABLE `auth_user_user_permissions`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `permission_id` int NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq`(`user_id` ASC, `permission_id` ASC) USING BTREE,
  INDEX `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm`(`permission_id` ASC) USING BTREE,
  CONSTRAINT `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `auth_user_user_permissions_user_id_a95ead1b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of auth_user_user_permissions
-- ----------------------------

-- ----------------------------
-- Table structure for board_reply
-- ----------------------------
DROP TABLE IF EXISTS `board_reply`;
CREATE TABLE `board_reply`  (
  `reply_id` int NOT NULL AUTO_INCREMENT,
  `body` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `author_id` varchar(11) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `thread_id` int NOT NULL,
  PRIMARY KEY (`reply_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 20 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of board_reply
-- ----------------------------
INSERT INTO `board_reply` VALUES (7, '同学你好，这个问题很常见，我们课题组常用的方法是欠采样（随机负采样，保持正负样本 1:1 或 1:2），或者过采样（SMOTE、ADASYN），另外可以使用带权重的损失函数，给正样本更高的权重。我把采样代码发在资源库了，你可以参考。', '2026-04-05 03:48:23.717482', 'tea003', 8);
INSERT INTO `board_reply` VALUES (8, '我用了分层负采样，根据 miRNA 和疾病的度来采样，避免采样到容易预测的负样本，效果比随机采样好很多，AUC 提升了 3% 左右。', '2026-04-05 03:52:00.837196', 'stu007', 8);
INSERT INTO `board_reply` VALUES (9, '好的，谢谢老师和同学们，我已经理解了', '2026-04-05 03:53:14.156789', 'stu006', 8);
INSERT INTO `board_reply` VALUES (10, '很棒的结果！可以在下次组会上详细讲讲你的模型改进和实验设置，我们可以把这个模型作为课题组的基准模型。', '2026-04-05 03:55:47.222434', 'tea003', 9);
INSERT INTO `board_reply` VALUES (11, '求分享超参数设置！我用 GAT 跑的 AUC 只有 90% 左右，差很多。', '2026-04-05 03:56:12.767461', 'stu006', 9);
INSERT INTO `board_reply` VALUES (12, '我用了这个代码，跑通了！在我的数据集上 AUC 也有 92.8%，感谢分享。', '2026-04-05 03:59:15.218388', 'stu008', 9);
INSERT INTO `board_reply` VALUES (13, '收到', '2026-04-05 05:10:38.779408', 'xuesheng1', 7);
INSERT INTO `board_reply` VALUES (14, '同学你好，先检查奖励函数设计是否合理，可加入奖励塑形；另外适当减小学习率、增大经验回放池，也可以尝试加入全局状态信息，我把调参指南发在资料区了。', '2026-04-05 06:58:25.445691', 'tea003', 10);
INSERT INTO `board_reply` VALUES (15, '我之前也遇到过，加了梯度裁剪之后收敛快了很多，另外 batch size 调大一点也能稳定训练。', '2026-04-05 06:59:00.382186', 'stu009', 10);
INSERT INTO `board_reply` VALUES (16, '请问奖励函数是怎么设计的？我做的时候总出现局部最优的问题。', '2026-04-05 07:01:19.755508', 'stu006', 11);
INSERT INTO `board_reply` VALUES (17, '针对局部最优，我加了探索奖励和熵正则化，同时把奖励做了归一化缩放，还加入了阶段性稀疏奖励，避免模型过早收敛到局部最优解，你可以试试在奖励里加入小幅度的随机激励，提升探索性。', '2026-04-05 07:01:58.983647', 'stu009', 11);
INSERT INTO `board_reply` VALUES (18, '针对局部最优，我加了探索奖励和熵正则化，同时把奖励做了归一化缩放，还加入了阶段性稀疏奖励，避免模型过早收敛到局部最优解，你可以试试在奖励里加入小幅度的随机激励，提升探索性。', '2026-04-05 07:01:59.211202', 'stu009', 11);
INSERT INTO `board_reply` VALUES (19, '实践效果很不错，下次组会可以做专题分享，我们可以基于这个模型拓展到更多工业场景。', '2026-04-05 07:14:56.413993', 'tea003', 11);

-- ----------------------------
-- Table structure for board_thread
-- ----------------------------
DROP TABLE IF EXISTS `board_thread`;
CREATE TABLE `board_thread`  (
  `thread_id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `body` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `is_pinned` tinyint(1) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `author_id` varchar(11) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `lab_id` int NOT NULL,
  PRIMARY KEY (`thread_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 12 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of board_thread
-- ----------------------------
INSERT INTO `board_thread` VALUES (1, '????????', '????', 0, '2026-04-04 08:29:31.646626', 'daoshi', 1);
INSERT INTO `board_thread` VALUES (2, '??', '????', 0, '2026-04-04 08:39:15.488908', '1636622163', 1);
INSERT INTO `board_thread` VALUES (3, '??', '??????????????', 0, '2026-04-04 08:56:18.502167', 'daoshi', 2);
INSERT INTO `board_thread` VALUES (4, '?????CNN', '??', 1, '2026-04-04 11:23:52.883792', '1636622163', 2);
INSERT INTO `board_thread` VALUES (5, '【分享】通义千问开源模型微调实践', '给大家分享一下我最近用通义千问 14B 开源模型做垂直领域微调的经验，效果比 LLaMA-2 好很多，尤其是中文任务，相关代码已经上传到资源库了。', 0, '2026-04-04 18:05:56.276989', 'tea001', 6);
INSERT INTO `board_thread` VALUES (6, '眼底图像病灶检测模型优化经验', '给大家分享一下我在 iChallenge-PM 数据集上做病灶检测的经验，用了 YOLOv8 + 注意力机制，mAP 达到了 92%，相关代码和权重已经上传到资源库了。', 0, '2026-04-04 18:16:16.857105', 'tea001', 7);
INSERT INTO `board_thread` VALUES (7, '机器学习任务一', '完成加州房价预测任务，并在Kaggle上提交', 0, '2026-04-05 03:25:50.983656', 'daoshi1', 5);
INSERT INTO `board_thread` VALUES (8, '【求助】miRNA 数据集正负样本构建问题', '各位老师同学好，我在构建 miRNA - 疾病关联预测数据集的时候，正负样本不均衡，正样本只有 1 万多，负样本有几十万，有没有什么好的采样方法？', 0, '2026-04-05 03:48:03.190103', 'stu006', 8);
INSERT INTO `board_thread` VALUES (9, '【分享】GAT 模型在 miRNA - 疾病预测上的实验结果', '给大家分享一下我用 GAT 模型做 miRNA - 疾病关联预测的实验结果，AUC 达到了 93.5%，比 GCN 提升了 2%，相关代码和实验日志已经上传到资源库了。', 0, '2026-04-05 03:55:13.135886', 'stu007', 8);
INSERT INTO `board_thread` VALUES (10, '【求助】MAPPO 训练收敛速度过慢问题', '各位老师同学，我在跑多智能体协同任务时，MAPPO 模型训练了上万轮还是不收敛，奖励波动特别大，请问有调参或者结构优化的建议吗？', 0, '2026-04-05 06:57:58.099396', 'stu006', 9);
INSERT INTO `board_thread` VALUES (11, '【分享】工业调度 DQN 模型实战经验', '分享我完成的生产调度 DQN 模型，相比传统运筹算法，决策效率提升 30%，代码和数据集已上传资源库。', 0, '2026-04-05 06:59:55.194445', 'stu009', 9);

-- ----------------------------
-- Table structure for django_admin_log
-- ----------------------------
DROP TABLE IF EXISTS `django_admin_log`;
CREATE TABLE `django_admin_log`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `object_repr` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `action_flag` smallint UNSIGNED NOT NULL,
  `change_message` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `content_type_id` int NULL DEFAULT NULL,
  `user_id` int NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `django_admin_log_content_type_id_c4bce8eb_fk_django_co`(`content_type_id` ASC) USING BTREE,
  INDEX `django_admin_log_user_id_c564eba6_fk_auth_user_id`(`user_id` ASC) USING BTREE,
  CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `django_admin_log_user_id_c564eba6_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of django_admin_log
-- ----------------------------

-- ----------------------------
-- Table structure for django_content_type
-- ----------------------------
DROP TABLE IF EXISTS `django_content_type`;
CREATE TABLE `django_content_type`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `app_label` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `model` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `django_content_type_app_label_model_76bd3d3b_uniq`(`app_label` ASC, `model` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 24 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of django_content_type
-- ----------------------------
INSERT INTO `django_content_type` VALUES (1, 'admin', 'logentry');
INSERT INTO `django_content_type` VALUES (3, 'auth', 'group');
INSERT INTO `django_content_type` VALUES (2, 'auth', 'permission');
INSERT INTO `django_content_type` VALUES (4, 'auth', 'user');
INSERT INTO `django_content_type` VALUES (5, 'contenttypes', 'contenttype');
INSERT INTO `django_content_type` VALUES (14, 'job', 'boardreply');
INSERT INTO `django_content_type` VALUES (13, 'job', 'boardthread');
INSERT INTO `django_content_type` VALUES (7, 'job', 'jobdata');
INSERT INTO `django_content_type` VALUES (12, 'job', 'lab');
INSERT INTO `django_content_type` VALUES (18, 'job', 'labfile');
INSERT INTO `django_content_type` VALUES (16, 'job', 'labmeeting');
INSERT INTO `django_content_type` VALUES (15, 'job', 'labmembership');
INSERT INTO `django_content_type` VALUES (21, 'job', 'labresource');
INSERT INTO `django_content_type` VALUES (22, 'job', 'labresourceaianalysis');
INSERT INTO `django_content_type` VALUES (20, 'job', 'labresourceversion');
INSERT INTO `django_content_type` VALUES (17, 'job', 'labtask');
INSERT INTO `django_content_type` VALUES (23, 'job', 'labtaskattachment');
INSERT INTO `django_content_type` VALUES (19, 'job', 'notification');
INSERT INTO `django_content_type` VALUES (10, 'job', 'sendlist');
INSERT INTO `django_content_type` VALUES (8, 'job', 'spiderinfo');
INSERT INTO `django_content_type` VALUES (11, 'job', 'userexpect');
INSERT INTO `django_content_type` VALUES (9, 'job', 'userlist');
INSERT INTO `django_content_type` VALUES (6, 'sessions', 'session');

-- ----------------------------
-- Table structure for django_migrations
-- ----------------------------
DROP TABLE IF EXISTS `django_migrations`;
CREATE TABLE `django_migrations`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `app` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `applied` datetime(6) NOT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 29 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of django_migrations
-- ----------------------------
INSERT INTO `django_migrations` VALUES (1, 'contenttypes', '0001_initial', '2023-02-17 06:24:36.973478');
INSERT INTO `django_migrations` VALUES (2, 'auth', '0001_initial', '2023-02-17 06:25:25.774725');
INSERT INTO `django_migrations` VALUES (3, 'admin', '0001_initial', '2023-02-17 06:25:34.560833');
INSERT INTO `django_migrations` VALUES (4, 'admin', '0002_logentry_remove_auto_add', '2023-02-17 06:25:34.742294');
INSERT INTO `django_migrations` VALUES (5, 'admin', '0003_logentry_add_action_flag_choices', '2023-02-17 06:25:34.894299');
INSERT INTO `django_migrations` VALUES (6, 'contenttypes', '0002_remove_content_type_name', '2023-02-17 06:25:42.124035');
INSERT INTO `django_migrations` VALUES (7, 'auth', '0002_alter_permission_name_max_length', '2023-02-17 06:25:44.862348');
INSERT INTO `django_migrations` VALUES (8, 'auth', '0003_alter_user_email_max_length', '2023-02-17 06:25:45.687168');
INSERT INTO `django_migrations` VALUES (9, 'auth', '0004_alter_user_username_opts', '2023-02-17 06:25:45.825708');
INSERT INTO `django_migrations` VALUES (10, 'auth', '0005_alter_user_last_login_null', '2023-02-17 06:25:49.669260');
INSERT INTO `django_migrations` VALUES (11, 'auth', '0006_require_contenttypes_0002', '2023-02-17 06:25:49.844874');
INSERT INTO `django_migrations` VALUES (12, 'auth', '0007_alter_validators_add_error_messages', '2023-02-17 06:25:49.949260');
INSERT INTO `django_migrations` VALUES (13, 'auth', '0008_alter_user_username_max_length', '2023-02-17 06:25:52.963850');
INSERT INTO `django_migrations` VALUES (14, 'auth', '0009_alter_user_last_name_max_length', '2023-02-17 06:25:57.565794');
INSERT INTO `django_migrations` VALUES (15, 'auth', '0010_alter_group_name_max_length', '2023-02-17 06:25:58.328442');
INSERT INTO `django_migrations` VALUES (16, 'auth', '0011_update_proxy_permissions', '2023-02-17 06:25:58.627687');
INSERT INTO `django_migrations` VALUES (17, 'auth', '0012_alter_user_first_name_max_length', '2023-02-17 06:26:01.794639');
INSERT INTO `django_migrations` VALUES (18, 'sessions', '0001_initial', '2023-02-17 06:26:03.618668');
INSERT INTO `django_migrations` VALUES (19, 'job', '0001_initial', '2023-02-17 14:11:02.473704');
INSERT INTO `django_migrations` VALUES (20, 'job', '0002_lab_and_board', '2026-04-04 08:19:47.918309');
INSERT INTO `django_migrations` VALUES (21, 'job', '0003_auto_20260404_1622', '2026-04-04 08:23:19.832328');
INSERT INTO `django_migrations` VALUES (22, 'job', '0004_remove_recruitment_models', '2026-04-04 09:10:30.569947');
INSERT INTO `django_migrations` VALUES (23, 'job', '0005_lab_features_notifications_tasks', '2026-04-04 09:34:16.200550');
INSERT INTO `django_migrations` VALUES (24, 'job', '0006_lab_resource_library', '2026-04-04 12:50:37.920231');
INSERT INTO `django_migrations` VALUES (25, 'job', '0007_lab_resource_ai_analysis', '2026-04-04 16:54:32.246494');
INSERT INTO `django_migrations` VALUES (26, 'job', '0008_labresource_kind_other', '2026-04-04 19:14:13.513767');
INSERT INTO `django_migrations` VALUES (27, 'job', '0009_lab_task_attachment', '2026-04-05 07:04:35.919338');
INSERT INTO `django_migrations` VALUES (28, 'job', '0010_userlist_profile', '2026-04-05 07:29:16.503024');

-- ----------------------------
-- Table structure for django_session
-- ----------------------------
DROP TABLE IF EXISTS `django_session`;
CREATE TABLE `django_session`  (
  `session_key` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `session_data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `expire_date` datetime(6) NOT NULL,
  PRIMARY KEY (`session_key`) USING BTREE,
  INDEX `django_session_expire_date_a5c62663`(`expire_date` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of django_session
-- ----------------------------
INSERT INTO `django_session` VALUES ('2oc98d3fs6vf194f43b2u9r15b5st796', 'eyJ1c2VyX2lkIjoiMSIsInVzZXJfbmFtZSI6Ilx1NmQ0Ylx1OGJkNV8xIn0:1pT1lT:o67fkYA6MknLQ-Nxi4NqxRV2naq27FIRNlDqWYDZoEM', '2023-03-03 14:31:07.595210');
INSERT INTO `django_session` VALUES ('2xu7dqwcyewgj7db8mwowum6hk8n1g6o', 'eyJ1c2VyX2lkIjoiMSIsInVzZXJfbmFtZSI6Ilx1NmQ0Ylx1OGJkNV8xIn0:1pSvSk:JEY9rtW3eVLt-L-MGga4QKA8RCWBSJCoHwBp5Ba4N-c', '2023-03-03 07:47:22.808532');
INSERT INTO `django_session` VALUES ('4hg66m2as28rgjdzm4evw43g514afm33', '.eJyrViotTi2Kz0xRslIqLik1MDBV0oEI5SXmpgIFY0pNjQwtYkrNktNSgOwkC3OggqL8nFSIhpTUvBKlWgAgvhaX:1w9ICA:C4VEYwQAp8a8TgKmdlOIG6KhagWsb5AfU1K8z2k9ZoE', '2026-04-19 07:46:58.863433');
INSERT INTO `django_session` VALUES ('598y1wvj5c1h5dlzxb8qv3tlfgy2rc67', 'eyJ1c2VyX2lkIjoiMSIsInVzZXJfbmFtZSI6Ilx1NmQ0Ylx1OGJkNV8xIn0:1pTLLf:CR8kikzV1_gc6H6mhVFX271ebqFk0ez2oPVIP4HqLCU', '2023-03-04 11:25:47.085256');
INSERT INTO `django_session` VALUES ('5oo5gbq4bjiy8fmu0aa8wau7dmhyu8q7', 'eyJ1c2VyX2lkIjoiMSIsInVzZXJfbmFtZSI6Ilx1NmQ0Ylx1OGJkNV8xIn0:1pvzPg:Z_GsAyW26jtIZQH99-K0k5IFgFxLm9OJWcBWIC6xNeA', '2023-05-22 11:52:20.944159');
INSERT INTO `django_session` VALUES ('6feq2lpi7memkbxc1zhtfzdkywifhr7q', 'eyJ1c2VyX2lkIjoiMSIsInVzZXJfbmFtZSI6Ilx1NmQ0Ylx1OGJkNV8xIn0:1sv64l:f7h2TpMFhk4Lr7Qzz0_I_m2NnOJFMRGW32uALXhlBmA', '2024-10-14 02:23:51.296191');
INSERT INTO `django_session` VALUES ('8dd8vrff5tlivkx0uin6vaxtlfrhzzlm', 'eyJ1c2VyX2lkIjoiMSIsInVzZXJfbmFtZSI6Ilx1NmQ0Ylx1OGJkNV8xIn0:1pTH64:5wASVywctOFi-kKUF55dC29OQdjQAFGi1bbyx50ZImo', '2023-03-04 06:53:24.701206');
INSERT INTO `django_session` VALUES ('afci0vket42j4697qxenue5al1ya28kf', '.eJyrViotTi2Kz0xRslIqLik1MDBT0oEI5SXmpgIFY0otUsxNY0rNDAxTYkotzZJNgQqK8nNSIRpSUvNKlGoBHS4WaQ:1w9H1K:WIsZizbrMNx44-Qb6ffktY_Gtnw2M6t2ZufBjzDC34Y', '2026-04-19 06:31:42.191892');
INSERT INTO `django_session` VALUES ('biug7fnm6ezkzbfwfk0z78nm12ziob88', 'eyJ1c2VyX2lkIjoiMSIsInVzZXJfbmFtZSI6Ilx1NmQ0Ylx1OGJkNV8xIn0:1puXPR:Ina8ZBMmRXA5CFirtQ5BTIE0A1EDqbET_2kDWUoD6Eo', '2023-05-18 11:46:05.602261');
INSERT INTO `django_session` VALUES ('gwbuueazkvd49pr4kv59fj7zaz7jbsqb', '.eJyrViotTi2Kz0xRslIqLik1MLBU0oEI5SXmpgIFY0pNTYxNgGSSqUFMqUWaGUhBUX5OKkRDSmpeiVItABeHFjs:1w9Hc1:iDjXWCZVPM0gS2NJ7W3F2yx99k1cycoLUpWWTHtpmLg', '2026-04-19 07:09:37.541675');
INSERT INTO `django_session` VALUES ('nfiuqx0rpzln722uisetcbytg7a2du4u', '.eJyrViotTi2Kz0xRslIqLik1MDBR0oEI5SXmpgIFY0otzUwsQGQqkDRLMjIGKijKz0mFaEhJzStRqgUAGCEWQQ:1w9IB6:tF-YG86UDXfWNoHlOerUVpBHBBMJN1f5mHG9ujBDkwY', '2026-04-19 07:45:52.531239');
INSERT INTO `django_session` VALUES ('qb08pmh4fzj9h17oilfwpbr4yaivghkk', '.eJzFkMtuwyAQRX8lYp3YgMGPLLvvsqs6sgYPNKR-RLZZRf73Qp1IzUNZVJW6sEfDvRxm7om4UQ-VRbIljKyXroNW-750KQpVulyhrIJYgZv21fWFH2cK6k_dBQEP0H30Ud1302BVFCzRWR2j1x5183L2XgH2MO797RpYUdQ6RS554n-U0wxoITEFJTjjSkjBaEEVYmGkUcLkCaNAJRNcivwb2urOjZ71fipJWKck21VJytIJo5kvKU2NL5mC0GWCpiVZe4f1My9eA8PKwKa2Q93oRWzD5GOQ77CSCwwlMTTwJM_DIzzJ7rEqYOF4vFDd0CxSDNjaLj70Kg5xNHac4sUCiG_PXF4_O9WgAevBterxnL9df16v_mjleRdUbTGIjFL-AJ1yVL7kVOY3M9-hx4AOQWwm-yRQ_yFM8DzPi-lf4vz9zreJJrcHbN6R-Qu2_zdK:1sv6pO:wZGiQmVbV8Etfk2GAaBM4d3ekvPpLCceYY09lGaVHJo', '2024-10-14 03:12:02.914995');
INSERT INTO `django_session` VALUES ('u4zjuef3ecvuuatvaubatw31l3wswvwn', 'eyJ1c2VyX2lkIjoiMSIsInVzZXJfbmFtZSI6Ilx1NmQ0Ylx1OGJkNV8xIn0:1r6AtD:KFC94uq2i2rG4j5CsIFA57RIL6KSlKoueq1nnKPsuKk', '2023-12-07 14:41:11.588133');
INSERT INTO `django_session` VALUES ('undi86xztg4h79r3tqwa14rn810ikxv5', 'eyJ1c2VyX2lkIjoiZGFvc2hpIiwidXNlcl9uYW1lIjoiPz8_Iiwicm9sZSI6Im1lbnRvciJ9:1w92q2:pgFXbaAw0YY9fYY3ufe1-oKwwv1E3IzFUG2NVQgNtus', '2026-04-18 15:23:06.655148');
INSERT INTO `django_session` VALUES ('yn9v3pp8nrpv6jggowv6xeoib42ht3yn', 'eyJ1c2VyX2lkIjoiMSIsInVzZXJfbmFtZSI6Ilx1NmQ0Ylx1OGJkNV8xIn0:1pVwMT:1Hv8oKPLZkKP-zOO32fr1_3vAMg6-7YTmaX9eJxZc3Y', '2023-03-11 15:21:21.231153');
INSERT INTO `django_session` VALUES ('z7q7xnk2ycr0kt1q85z2427hdqsdujh0', '.eJyrViotTi2Kz0xRslIqLik1MDBT0oEI5SXmpgIFY0otUsxNY0rNDAxTYkotzZJNgQqK8nNSIRpSUvNKlGoBHS4WaQ:1w9I6b:DTR_ZWTorlq2HWO6LlDXBFQyIA0DQg_612d21VoZjZ8', '2026-04-19 07:41:13.550482');
INSERT INTO `django_session` VALUES ('zdj5mdvvjwricl6ue9agwecm587wkxd2', 'eyJ1c2VyX2lkIjoiMSIsInVzZXJfbmFtZSI6Ilx1NmQ0Ylx1OGJkNV8xIn0:1pSv6l:s7kmBdlDUe-jDlb9dmD-MHhljwqn3PijSNAKBMvY7Mw', '2023-03-03 07:24:39.307769');
INSERT INTO `django_session` VALUES ('zv3qbujt495ux9l3o7k8zk3wfiq07y6r', 'eyJ1c2VyX2lkIjoiMSIsInVzZXJfbmFtZSI6Ilx1NmQ0Ylx1OGJkNV8xIn0:1pSzTE:kKwmrado_KrJOJ2KJ8p9Ci4_xpZA1zJQ8ejaWQ2iMlk', '2023-03-03 12:04:08.922549');

-- ----------------------------
-- Table structure for lab
-- ----------------------------
DROP TABLE IF EXISTS `lab`;
CREATE TABLE `lab`  (
  `lab_id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `description` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `leader_id` varchar(11) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  PRIMARY KEY (`lab_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 10 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of lab
-- ----------------------------
INSERT INTO `lab` VALUES (1, '????', '?????????????', '2026-04-04 08:28:56.589512', 'daoshi');
INSERT INTO `lab` VALUES (2, '????', '????', '2026-04-04 08:40:00.075781', 'daoshi');
INSERT INTO `lab` VALUES (3, 'PCB????', '--??YOLOv11?DeepSeek??????????????', '2026-04-04 11:27:35.626441', 'daoshi');
INSERT INTO `lab` VALUES (4, '智能计算与认知学习课题组', '围绕深度学习、强化学习与小样本学习展开基础理论与应用研究，面向复杂场景智能决策、多模态数据理解等方向开展科研攻关，服务于智慧教育、工业智能等实际应用。', '2026-04-04 15:19:40.879497', 'mentor01');
INSERT INTO `lab` VALUES (5, '机器学习与数据挖掘课题组', '', '2026-04-04 16:10:51.296532', 'daoshi1');
INSERT INTO `lab` VALUES (6, '大语言模型与通用人工智能课题组', '聚焦大语言模型（LLM）、多模态大模型、智能 Agent 等通用人工智能核心技术，研究方向包括大模型微调、对齐、推理优化、垂直领域大模型落地（如教育、医疗）。课题组拥有丰富的科研项目与产业合作资源，注重培养学生的大模型工程能力与科研创新能力，适合对 NLP、大模型、AGI 感兴趣的同学加入。', '2026-04-04 17:36:47.415127', 'tea001');
INSERT INTO `lab` VALUES (7, '计算机视觉与多模态感知课题组', '围绕计算机视觉核心技术展开研究，涵盖图像分类、目标检测、3D 视觉、视频理解、多模态融合感知等方向，面向自动驾驶、智能监控、医学影像分析等实际场景。课题组注重理论与实践结合，培养学生的算法设计与工程落地能力，适合 CV 方向、希望从事视觉相关科研与就业的同学。', '2026-04-04 17:37:08.296941', 'tea001');
INSERT INTO `lab` VALUES (8, 'AI 驱动的生物信息学与精准医疗课题组', '结合人工智能与生物信息学，聚焦组学数据（基因组、转录组）分析、疾病关联预测、AI 辅助诊断、药物研发等方向，解决精准医疗领域的核心问题。课题组拥有生物医学与 AI 交叉研究背景，适合对 AI + 医疗、生物信息学、计算生物学感兴趣的同学，助力学生在交叉学科领域成长。', '2026-04-05 03:20:13.403479', 'tea003');
INSERT INTO `lab` VALUES (9, '强化学习与智能决策优化课题组', '以强化学习、博弈论、运筹优化为核心，研究智能决策、机器人控制、智能调度、自动驾驶决策等方向，面向工业、交通、机器人等领域的实际决策问题。课题组注重理论创新与工程实践，培养学生的决策算法设计与系统优化能力，适合对强化学习、智能控制感兴趣的同学。', '2026-04-05 06:34:31.848678', 'tea003');

-- ----------------------------
-- Table structure for lab_file
-- ----------------------------
DROP TABLE IF EXISTS `lab_file`;
CREATE TABLE `lab_file`  (
  `file_id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `category` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `file` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `external_url` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `lab_id` int NOT NULL,
  `uploader_id` varchar(11) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  PRIMARY KEY (`file_id`) USING BTREE,
  INDEX `lab_file_lab_id_1fb376a1_fk_lab_lab_id`(`lab_id` ASC) USING BTREE,
  INDEX `lab_file_uploader_id_1af0f648`(`uploader_id` ASC) USING BTREE,
  CONSTRAINT `lab_file_lab_id_1fb376a1_fk_lab_lab_id` FOREIGN KEY (`lab_id`) REFERENCES `lab` (`lab_id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of lab_file
-- ----------------------------
INSERT INTO `lab_file` VALUES (1, '??', 'rule', 'lab_files/2026/04/17404390_2_admission.pdf', '', '2026-04-04 09:42:18.440081', 2, 'daoshi');
INSERT INTO `lab_file` VALUES (2, '??', 'template', 'lab_files/2026/04/????.pdf', '', '2026-04-04 11:26:23.608096', 2, 'daoshi');
INSERT INTO `lab_file` VALUES (3, '《CV 课题组组规（2026 版）》', 'rule', 'lab_files/2026/04/组规.pdf', '', '2026-04-04 18:28:01.738192', 7, 'tea001');
INSERT INTO `lab_file` VALUES (4, '《CVPR/ICCV/ECCV 论文 LaTeX 模板》', 'template', '', 'https://www.overleaf.com/latex/templates/cvpr-2026-template', '2026-04-04 18:28:27.707738', 7, 'tea001');

-- ----------------------------
-- Table structure for lab_meeting
-- ----------------------------
DROP TABLE IF EXISTS `lab_meeting`;
CREATE TABLE `lab_meeting`  (
  `meeting_id` int NOT NULL AUTO_INCREMENT,
  `topic` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `start_at` datetime(6) NOT NULL,
  `meeting_url` varchar(500) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `created_by_id` varchar(11) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `lab_id` int NOT NULL,
  PRIMARY KEY (`meeting_id`) USING BTREE,
  INDEX `lab_meeting_lab_id_e9b97900_fk_lab_lab_id`(`lab_id` ASC) USING BTREE,
  INDEX `lab_meeting_created_by_id_ce871667`(`created_by_id` ASC) USING BTREE,
  CONSTRAINT `lab_meeting_lab_id_e9b97900_fk_lab_lab_id` FOREIGN KEY (`lab_id`) REFERENCES `lab` (`lab_id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 8 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of lab_meeting
-- ----------------------------
INSERT INTO `lab_meeting` VALUES (1, '??????', '2026-04-02 04:50:00.000000', 'https://meeting.tencent.com/dm/BsKUXRIPIIlk', '2026-04-04 09:44:06.332879', 'daoshi', 2);
INSERT INTO `lab_meeting` VALUES (2, '《图神经网络在生物信息学中的应用》', '2026-04-09 11:00:00.000000', 'https://meeting.tencent.com/dm/BioInfo20260409', '2026-04-04 19:08:45.991919', 'tea001', 7);
INSERT INTO `lab_meeting` VALUES (3, '《学生科研进展汇报》', '2026-04-24 23:00:00.000000', 'https://meeting.tencent.com/dm/CV20260425', '2026-04-04 19:09:40.540646', 'tea001', 7);
INSERT INTO `lab_meeting` VALUES (4, '《图神经网络在生物信息学中的应用》', '2026-04-09 11:00:00.000000', 'https://meeting.tencent.com/dm/BioInfo20260409', '2026-04-05 03:21:58.860663', 'tea003', 8);
INSERT INTO `lab_meeting` VALUES (5, '《学生科研进展汇报会》', '2026-04-23 13:00:00.000000', 'https://meeting.tencent.com/dm/BioInfo20260423', '2026-04-05 03:22:54.222158', 'tea003', 8);
INSERT INTO `lab_meeting` VALUES (6, '讨论本周工作进度', '2026-04-05 06:30:00.000000', 'https://meeting.tencent.com/dm/BsKUXRIPIIlk', '2026-04-05 03:27:59.580367', 'daoshi1', 5);
INSERT INTO `lab_meeting` VALUES (7, '组会汇报', '2026-04-17 05:55:00.000000', 'https://meeting.tencent.com/dm/BsKUXRIPIIlk', '2026-04-05 05:53:11.682071', 'daoshi1', 5);

-- ----------------------------
-- Table structure for lab_membership
-- ----------------------------
DROP TABLE IF EXISTS `lab_membership`;
CREATE TABLE `lab_membership`  (
  `membership_id` int NOT NULL AUTO_INCREMENT,
  `role_in_lab` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `status` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `application_message` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `reject_reason` varchar(500) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `lab_id` int NOT NULL,
  `user_id` varchar(11) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  PRIMARY KEY (`membership_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 27 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of lab_membership
-- ----------------------------
INSERT INTO `lab_membership` VALUES (1, 'mentor', 'approved', '', '', '2026-04-04 08:28:56.592404', '2026-04-04 08:28:56.592404', 1, 'daoshi');
INSERT INTO `lab_membership` VALUES (2, 'student', 'approved', '??????????', '', '2026-04-04 08:30:31.299037', '2026-04-04 08:31:18.329348', 1, '1636622163');
INSERT INTO `lab_membership` VALUES (3, 'mentor', 'approved', '', '', '2026-04-04 08:40:00.078932', '2026-04-04 08:40:00.078932', 2, 'daoshi');
INSERT INTO `lab_membership` VALUES (4, 'student', 'approved', '', '', '2026-04-04 08:58:57.366892', '2026-04-04 08:59:18.392339', 2, '1636622163');
INSERT INTO `lab_membership` VALUES (5, 'mentor', 'approved', '', '', '2026-04-04 11:27:35.631784', '2026-04-04 11:27:35.631784', 3, 'daoshi');
INSERT INTO `lab_membership` VALUES (6, 'student', 'approved', '????', '', '2026-04-04 11:29:25.557407', '2026-04-04 11:29:47.659104', 3, '1636622163');
INSERT INTO `lab_membership` VALUES (7, 'mentor', 'approved', '', '', '2026-04-04 15:19:40.900503', '2026-04-04 15:19:40.900503', 4, 'mentor01');
INSERT INTO `lab_membership` VALUES (8, 'mentor', 'approved', '', '', '2026-04-04 16:10:51.301027', '2026-04-04 16:10:51.301027', 5, 'daoshi1');
INSERT INTO `lab_membership` VALUES (9, 'student', 'approved', '', '', '2026-04-04 16:16:18.167778', '2026-04-04 16:16:41.468304', 5, 'xuesheng1');
INSERT INTO `lab_membership` VALUES (10, 'mentor', 'approved', '', '', '2026-04-04 17:36:47.446498', '2026-04-04 17:36:47.446498', 6, 'tea001');
INSERT INTO `lab_membership` VALUES (11, 'mentor', 'approved', '', '', '2026-04-04 17:37:08.325207', '2026-04-04 17:37:08.325207', 7, 'tea001');
INSERT INTO `lab_membership` VALUES (12, 'student', 'approved', '对大语言模型、智能 Agent 方向有浓厚兴趣，希望深入学习大模型微调与对齐技术，提升科研与工程实践能力。', '', '2026-04-04 18:13:10.638352', '2026-04-05 07:44:51.949230', 6, 'stu001');
INSERT INTO `lab_membership` VALUES (13, 'student', 'approved', '具备一定深度学习基础，希望在图像识别、多模态融合方向开展学习与研究，锻炼算法实现能力。', '', '2026-04-04 18:13:51.828037', '2026-04-05 07:44:53.786011', 7, 'stu001');
INSERT INTO `lab_membership` VALUES (14, 'mentor', 'approved', '', '', '2026-04-05 03:20:13.408728', '2026-04-05 03:20:13.408728', 8, 'tea003');
INSERT INTO `lab_membership` VALUES (15, 'student', 'approved', '计算机视觉与多模态感知课题组：对图像检测、医学影像方向感兴趣，希望系统学习 CV 算法，参与实际视觉项目。', '', '2026-04-05 03:33:41.944795', '2026-04-05 07:44:57.829185', 7, 'stu002');
INSERT INTO `lab_membership` VALUES (16, 'student', 'pending', '喜爱自然语言处理，希望在大模型文本理解、生成方向深入学习，提升算法设计与论文阅读能力。', '', '2026-04-05 03:34:06.075654', '2026-04-05 03:34:06.075654', 6, 'stu002');
INSERT INTO `lab_membership` VALUES (17, 'student', 'approved', '关注生命健康与 AI 交叉领域，希望学习疾病关联预测模型，为精准医疗贡献力量。', '', '2026-04-05 03:45:54.304421', '2026-04-05 03:46:19.037452', 8, 'stu006');
INSERT INTO `lab_membership` VALUES (18, 'student', 'approved', '对生物信息数据分析有兴趣，希望运用 AI 方法解决疾病预测与诊断问题。', '', '2026-04-05 03:50:57.364058', '2026-04-05 03:51:15.646858', 8, 'stu007');
INSERT INTO `lab_membership` VALUES (19, 'student', 'approved', '', '', '2026-04-05 03:58:25.629339', '2026-04-05 03:58:35.298489', 8, 'stu008');
INSERT INTO `lab_membership` VALUES (20, 'mentor', 'approved', '', '', '2026-04-05 06:34:31.848678', '2026-04-05 06:34:31.848678', 9, 'tea003');
INSERT INTO `lab_membership` VALUES (21, 'student', 'approved', '希望学习强化学习基础理论与算法，应用于智能推荐与资源调度场景。', '', '2026-04-05 06:36:22.828486', '2026-04-05 06:36:37.663790', 9, 'stu006');
INSERT INTO `lab_membership` VALUES (22, 'student', 'approved', '对运筹优化与强化学习结合感兴趣，希望解决实际调度与决策优化问题。', '', '2026-04-05 06:39:19.748590', '2026-04-05 06:40:48.555514', 9, 'stu009');
INSERT INTO `lab_membership` VALUES (23, 'student', 'pending', '对智能体决策、机器人控制感兴趣，希望在强化学习实践中提升算法能力。', '', '2026-04-05 06:40:16.507172', '2026-04-05 06:40:16.507172', 9, 'stu010');
INSERT INTO `lab_membership` VALUES (24, 'student', 'approved', '', '', '2026-04-05 07:44:18.722412', '2026-04-05 07:44:44.478880', 6, 'stu003');
INSERT INTO `lab_membership` VALUES (25, 'student', 'approved', '', '', '2026-04-05 07:46:00.608801', '2026-04-05 07:46:21.295732', 7, 'stu004');
INSERT INTO `lab_membership` VALUES (26, 'student', 'pending', '希望将深度学习用于生物序列分析，研究疾病关联预测模型与药物发现。', '', '2026-04-05 07:47:48.887447', '2026-04-05 07:47:48.887447', 8, 'stu005');

-- ----------------------------
-- Table structure for lab_resource
-- ----------------------------
DROP TABLE IF EXISTS `lab_resource`;
CREATE TABLE `lab_resource`  (
  `resource_id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `kind` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `description` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `project_name` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `created_by_id` varchar(11) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `lab_id` int NOT NULL,
  `lab_task_id` int NULL DEFAULT NULL,
  PRIMARY KEY (`resource_id`) USING BTREE,
  INDEX `lab_resource_lab_id_5d26fb32_fk_lab_lab_id`(`lab_id` ASC) USING BTREE,
  INDEX `lab_resource_lab_task_id_570c6927_fk_lab_task_task_id`(`lab_task_id` ASC) USING BTREE,
  INDEX `lab_resource_created_by_id_4ce77b21`(`created_by_id` ASC) USING BTREE,
  CONSTRAINT `lab_resource_lab_id_5d26fb32_fk_lab_lab_id` FOREIGN KEY (`lab_id`) REFERENCES `lab` (`lab_id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `lab_resource_lab_task_id_570c6927_fk_lab_task_task_id` FOREIGN KEY (`lab_task_id`) REFERENCES `lab_task` (`task_id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 16 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of lab_resource
-- ----------------------------
INSERT INTO `lab_resource` VALUES (2, '????', 'code', '', '', '2026-04-04 13:37:07.406357', '1636622163', 2, 1);
INSERT INTO `lab_resource` VALUES (3, '机器学习代码', 'code', '', '', '2026-04-04 16:13:06.890581', 'daoshi1', 5, NULL);
INSERT INTO `lab_resource` VALUES (4, '机器学习介绍', 'material', '机器学习：数据驱动的智能演进之路', '', '2026-04-04 17:02:01.341244', 'daoshi1', 5, NULL);
INSERT INTO `lab_resource` VALUES (5, '机器学习论文一', 'paper', '机器学习在数据分类中的应用研究', '', '2026-04-04 17:08:49.385808', 'daoshi1', 5, NULL);
INSERT INTO `lab_resource` VALUES (6, '医学影像病灶检测任务代码', 'code', '数据集准备：按照代码注释的文件夹结构，放入你的医学影像和标注文件（YOLO 格式标注）\r\n直接运行：一键完成模型训练、保存、推理，自动生成可视化检测结果\r\n可扩展性：支持多类病灶检测，只需修改NUM_CLASSES和标注文件\r\n模型选择：基于 Faster R-CNN（目标检测经典模型），适合医学影像病灶检测场景', '', '2026-04-04 19:02:17.231502', 'tea001', 7, 3);
INSERT INTO `lab_resource` VALUES (7, 'CIFAR-10 图像分类模型优化任务代码', 'code', '直接运行：无需额外数据，代码会自动下载 CIFAR-10 数据集，一键训练、验证、测试\r\n核心优化：包含数据增强、余弦退火学习率、早停、ResNet18 微调等经典优化策略\r\n输出结果：自动保存最优模型cifar10_optimized_model.pth和训练曲线cifar10_training_curves.png', '', '2026-04-04 19:04:38.325203', 'tea001', 7, 2);
INSERT INTO `lab_resource` VALUES (8, '房价预测数据集', 'dataset', '加州房价预测', '', '2026-04-05 03:24:03.628764', 'daoshi1', 5, NULL);
INSERT INTO `lab_resource` VALUES (9, 'multi_omics_analysis_v1.0', 'code', '功能：自动生成模拟基因组、转录组数据，完成质控、标准化、多组学融合、PCA 可视化、差异基因分析\r\n输出：PCA 聚类图、差异基因表格，结构简洁、可直接用于实验与演示', '', '2026-04-05 03:38:05.088161', 'tea003', 8, 4);
INSERT INTO `lab_resource` VALUES (10, 'ISMB2026_MultiOmics_Paper', 'paper', '这是一篇模拟 ISMB 2026 生物信息学顶会论文，主题为 AI + 医疗方向。\r\n内容：围绕多组学整合工具展开，包含摘要、引言、方法、结果、讨论、结论\r\n格式：标准会议论文结构，可直接用于作业、申报材料、成果展示\r\n定位：配套代码的学术成果说明，与代码功能完全对应', '', '2026-04-05 03:43:06.542089', 'tea003', 8, 4);
INSERT INTO `lab_resource` VALUES (11, '自动驾驶', 'material', '', '', '2026-04-05 04:53:11.535884', 'daoshi1', 5, NULL);
INSERT INTO `lab_resource` VALUES (12, '强化学习算法评估指标手册', 'material', '涵盖收敛速度、奖励值、决策成功率等 RL 模型评估标准', '模型评估', '2026-04-05 06:45:59.124008', 'tea003', 9, 6);
INSERT INTO `lab_resource` VALUES (13, '工业调度强化学习数据集', 'dataset', '包含生产调度、物流配送场景的状态 - 动作样本数据，用于模型训练', '智能调度', '2026-04-05 06:47:10.918656', 'tea003', 9, 6);
INSERT INTO `lab_resource` VALUES (14, 'DQN/MAPPO 强化学习代码', 'code', '基于 PyTorch 实现的经典 RL 算法，支持自定义环境与奖励函数', '基础 RL 算法', '2026-04-05 06:49:08.426483', 'tea003', 9, 6);
INSERT INTO `lab_resource` VALUES (15, '基于 DQN 与 MAPPO 的工业调度基础强化学习方法研究', 'paper', '工业调度；强化学习；改进 DQN；MAPPO；作业车间调度；智能制造', '', '2026-04-05 06:54:48.024448', 'stu006', 9, 6);

-- ----------------------------
-- Table structure for lab_resource_ai_analysis
-- ----------------------------
DROP TABLE IF EXISTS `lab_resource_ai_analysis`;
CREATE TABLE `lab_resource_ai_analysis`  (
  `analysis_id` int NOT NULL AUTO_INCREMENT,
  `analysis_type` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `status` varchar(16) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `result_text` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `result_meta` json NULL,
  `model_name` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `prompt_tokens` int UNSIGNED NULL DEFAULT NULL,
  `completion_tokens` int UNSIGNED NULL DEFAULT NULL,
  `error_message` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `base_version_id` int NULL DEFAULT NULL,
  `lab_id` int NOT NULL,
  `resource_id` int NOT NULL,
  `triggered_by_id` varchar(11) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `version_id` int NOT NULL,
  PRIMARY KEY (`analysis_id`) USING BTREE,
  INDEX `lab_resource_ai_anal_base_version_id_d702331e_fk_lab_resou`(`base_version_id` ASC) USING BTREE,
  INDEX `lab_resource_ai_analysis_lab_id_0a0c9df8_fk_lab_lab_id`(`lab_id` ASC) USING BTREE,
  INDEX `lab_resource_ai_anal_resource_id_bf76874a_fk_lab_resou`(`resource_id` ASC) USING BTREE,
  INDEX `lab_resource_ai_anal_version_id_a1fa4015_fk_lab_resou`(`version_id` ASC) USING BTREE,
  INDEX `lab_resource_ai_analysis_triggered_by_id_4a5d5ef5`(`triggered_by_id` ASC) USING BTREE,
  CONSTRAINT `lab_resource_ai_anal_base_version_id_d702331e_fk_lab_resou` FOREIGN KEY (`base_version_id`) REFERENCES `lab_resource_version` (`version_id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `lab_resource_ai_anal_resource_id_bf76874a_fk_lab_resou` FOREIGN KEY (`resource_id`) REFERENCES `lab_resource` (`resource_id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `lab_resource_ai_anal_version_id_a1fa4015_fk_lab_resou` FOREIGN KEY (`version_id`) REFERENCES `lab_resource_version` (`version_id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `lab_resource_ai_analysis_lab_id_0a0c9df8_fk_lab_lab_id` FOREIGN KEY (`lab_id`) REFERENCES `lab` (`lab_id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `lab_resource_ai_analysis_chk_1` CHECK (`prompt_tokens` >= 0),
  CONSTRAINT `lab_resource_ai_analysis_chk_2` CHECK (`completion_tokens` >= 0)
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of lab_resource_ai_analysis
-- ----------------------------
INSERT INTO `lab_resource_ai_analysis` VALUES (1, 'code_diff', 'done', '## 代码版本差异分析 (v1 → v2)\n\n### 1. 功能与行为变化\n\n*   **数据加载与特征编码**:\n    *   **功能一致**: 核心功能未变，均加载数据并进行分类特征编码。\n    *   **行为变化**: 编码器变量名从 `le` 改为更具描述性的 `label_enc`。编码后的特征列名从 `*_Encoded` 改为 `*_Code`，命名更简洁。\n\n*   **特征定义**:\n    *   **功能一致**: 定义了评委视角和粉丝视角两组特征。\n    *   **行为变化**: 特征列表变量名从 `features_judge`/`features_fan` 改为 `feat_judge`/`feat_fan`。`feat_fan` 列表的末尾去除了一个多余的逗号，并调整了顺序（微调，不影响功能）。\n\n*   **基准模型训练**:\n    *   **功能一致**: 使用5折交叉验证训练梯度提升回归模型，预测评委视角的成功指数。\n    *   **行为变化**:\n        1.  **模型参数调整**: `n_estimators` 从100增至120，`learning_rate` 从0.1降至0.08，`random_state` 从42改为2025。这可能会轻微改变模型的拟合速度和最终性能。\n        2.  **变量命名**: 预测结果列名从 `Pred_Judge_Success` 改为 `Judge_Pred_Success`，更符合命名习惯。\n        3.  **随机种子**: `KFold` 和模型的 `random_state` 均改为2025，确保了结果的可复现性，但与v1不同。\n\n*   **粉丝残差计算**:\n    *   **功能一致**: 计算实际成功指数与评委模型预测值之差。\n    *   **行为变化**: 残差列名从 `Fan_Residual` 改为 `Fan_Resid`。\n\n*   **投票份额估算**:\n    *   **功能一致**: 使用Softmax函数将每周内的粉丝残差转换为投票份额。\n    *   **行为变化**:\n        1.  **温度系数**: 从 `T = 2.0` 降至 `temp = 1.8`。这会使得最终的投票份额分布更加平缓，极端值（极高或极低残差）的优势被削弱。\n        2.  **函数与变量名**: 转换函数名从 `convert_residual_to_votes` 改为 `residual_to_vote_ratio`，结果列名从 `Estimated_Vote_Share` 改为 `Vote_Share_Est`。\n        3.  **代码简化**: 移除了函数内冗长的注释，代码更紧凑。\n\n*   **粉丝模型训练**:\n    *   **功能一致**: 训练模型，用粉丝视角特征解释粉丝残差。\n    *   **行为变化**:\n        1.  **模型参数调整**: `n_estimators` 从100增至120，`max_depth` 从3增至4，`learning_rate` 从0.05微调至0.06，`random_state` 改为2025。模型容量略有增加。\n        2.  **结果列名**: 预测值列名从 `Explained_Fan_Score` 改为 `Fan_Score_Pred`。\n\n*   **结果输出**:\n    *   **功能一致**: 可视化特征重要性并保存结果CSV文件。\n    *   **行为变化**:\n        1.  **可视化样式**: 图表颜色指定为 `#4a90e2`，网格线透明度调整。\n        2.  **输出文件**: 输出文件名从 `problem1_estimated_votes.csv` 改为 `problem1_estimated_votes_v2.csv`，避免了覆盖。\n        3.  **输出内容**: 预览结果时，列名随上述更改而更新。\n\n### 2. 潜在 Bug 或风险\n\n1.  **数据泄露风险 (仍存在)**: 在**基准模型训练**的交叉验证循环中，使用 `df.iloc[train_id][feat_judge]` 和 `df.iloc[val_id][feat_judge]` 是正确且安全的。然而，在后续的**粉丝模型训练**中，直接使用 `fan_model.fit(df[feat_fan], df[‘Fan_Resid‘])` **存在潜在的数据泄露风险**。因为 `‘Fan_Resid‘` 列是通过基准模型的**全数据集**交叉验证预测值计算得出的。虽然基准模型预测时使用了交叉验证，但 `‘Fan_Resid‘` 作为一个衍生列，其信息已经“见过”所有数据。更严谨的做法是使用相同的交叉验证折数，为粉丝模型也生成样本外预测（Out-of-Fold Predictions）来评估性能，或者至少将数据集划分为独立的训练集和测试集，确保 `‘Fan_Resid‘` 的计算和粉丝模型的训练/评估在不同数据子集上进行。\n2.  **随机种子变更**: 将 `random_state` 从42统一改为2025，虽然保证了v2内部的可复现性，但导致v1和v2的结果无法直接进行数值比较。如果目的是优化模型，这是合理的；如果目的是调试或对比v1/v2行为，则需注意。\n3.  **温度系数调整依据不明**: 温度系数从2.0调整为1.8，虽然注释说明了效果（分布更平缓），但缺乏调整的量化依据（例如，基于业务逻辑或验证集效果）。这更像是一个超参数，可能需要调优。\n\n### 3. 可读性与结构改进建议\n\n1.  **代码结构**:\n    *   **优点**: v2的代码结构更清晰，注释标题（如`V2 参数微调`）和打印信息（使用`=====`分隔）更具版本管理意识，变量命名更统一、简洁（`feat_`前缀，`_Code`后缀）。\n    *   **建议**: 可以考虑将不同的步骤（如数据编码、基准模型、粉丝模型）封装成独立的函数，特别是`residual_to_vote_ratio`已经函数化，这是个好做法。这能提升模块化，便于单元测试和代码复用。\n\n2.  **注释与文档**:\n    *   **优点**: v2移除了一些冗余注释（如Softmax公式的长篇解释），代码更干净。保留的关键注释（如`V2 微调温度系数`）很有用。\n    *   **建议**: 在文件开头或关键步骤处，可以添加一个简短的变更摘要，说明v2相对于v1的主要改动目标和预期影响，便于后续维护者理解。\n\n3.  **常量定义**:\n    *   **建议**: 将魔法数字（Magic Numbers）定义为文件顶部的常量，例如 `TEMPERATURE = 1.8`、`N_SPLITS = 5`、`RANDOM_SEED = 2025`。这能提高代码可读性和可维护性，修改时只需改动一处。\n\n### 4. 测试建议\n\n1.  **数据完整性检查**:\n    *   在加载数据后，建议添加检查：确认 `‘Success_Index‘` 等关键列无缺失值，`Season`和`Week`组合是否唯一等。\n    *   检查 `residual_to_vote_ratio` 函数计算结果：对每个`(Season, Week)`分组，其 `Vote_Share_Est` 之和应非常接近1.0（浮点数精度内）。\n\n2.  **模型稳定性测试**:\n    *   由于更改了`random_state`和模型参数，建议运行多次（可改变`random_state`）以观察RMSE和R²分数的方差，确保模型性能稳定，而非偶然结果。\n\n3.  **消融实验/回溯测试**:\n    *   如果可能，构建一个简单的回溯测试：利用估算出的 `Vote_Share_Est` 和历史淘汰信息，模拟比赛进程，检验模型估算的投票份额是否与实际的淘汰顺序有合理的相关性。\n    *   可以尝试将温度系数 `temp` 作为参数，在一个验证集上评估不同取值下投票份额分布的合理性（例如，是否过于集中或分散）。\n\n4.  **单元测试**:\n    *   **编码函数**: 测试`LabelEncoder`是否正确应用，例如，检查编码后的列是否为数值型，且没有引入意外的NaN。\n    *   **残差计算**: 测试 `Fan_Resid = Success_Index - Judge_Pred_Success` 是否成立。\n    *   **投票份额函数**: 为`residual_to_vote_ratio`函数编写单元测试，传入一个小的测试DataFrame，验证输出和是否为1，以及数值是否正确。\n\n5.  **交叉验证策略验证**:\n    *   如前所述，粉丝模型的评估存在数据泄露风险。建议设计一个实验：将原始数据按`Season`（或按时间）划分出严格的**保留测试集**。所有模型开发、参数调整（包括温度系数）、残差计算仅在**训练集**上进行（在训练集内做交叉验证）。最后在从未使用过的**测试集**上评估最终模型（粉丝模型）的R²分数，以及投票份额估算的合理性。这是评估模型泛化能力的关键。', NULL, 'deepseek-chat', 2973, 2006, '', '2026-04-04 16:57:59.275687', '2026-04-04 16:57:59.275687', 4, 5, 3, 'daoshi1', 5);
INSERT INTO `lab_resource_ai_analysis` VALUES (2, 'material_summary', 'failed', '', NULL, 'deepseek-chat', NULL, NULL, '未安装 pdfplumber，请 pip install pdfplumber', '2026-04-04 17:02:16.757836', '2026-04-04 17:02:16.762805', NULL, 5, 4, 'daoshi1', 6);
INSERT INTO `lab_resource_ai_analysis` VALUES (3, 'material_summary', 'done', '好的，根据您提供的资料《机器学习介绍（v1）》，我将为您整理如下：\n\n### 1. 内容摘要\n*   **核心定义**：机器学习是人工智能的核心分支，是一门交叉学科。其核心是让计算机无需显式编程，通过分析数据中的规律来自主学习、优化模型，从而进行预测和决策。\n*   **核心范式**：主要分为三大类：\n    *   **监督学习**：使用带标签的数据训练模型，解决分类（如信用评估）和回归（如房价预测）问题。\n    *   **无监督学习**：无需标签，旨在发现数据内在结构，用于聚类（如用户分群）和异常检测。\n    *   **强化学习**：智能体通过与环境的交互和试错来学习最优策略，典型应用如AlphaGo和自动驾驶。\n*   **应用领域**：已广泛应用于各行各业，成为产业升级的核心动力。例如：\n    *   金融领域的量化投资与欺诈检测。\n    *   医疗领域的影像辅助诊断与药物研发。\n    *   电子商务领域的个性化推荐。\n    *   工业制造领域的预测性维护。\n*   **发展趋势**：当前正处于从“感知智能”向“认知智能”跨越的阶段，主要趋势包括：\n    *   **大模型与多模态融合**：如Transformer架构统一处理文本、图像等多源数据。\n    *   **模型轻量化与边缘AI**：通过知识蒸馏等技术，让AI模型适配手机、IoT等端侧设备。\n    *   **数据利用范式革新**：自监督学习、少样本学习减少对人工标注数据的依赖。\n    *   **可信AI**：日益重视模型的可解释性、伦理对齐与隐私保护。\n*   **演进与未来**：机器学习已从一门独立学科发展为像水电一样的基础设施。未来，随着量子计算、神经符号融合等技术的发展，将在更多领域实现深度赋能。\n\n### 2. 关键词\n机器学习，人工智能，监督学习，无监督学习，强化学习，数据驱动，模型，算法，应用场景，发展趋势，可信AI\n\n### 3. 可能用途或适用场景\n*   **教学与科普**：可作为面向初学者（如高校学生、非技术背景从业者）的入门介绍材料，系统性地讲解机器学习的基本概念、分类和应用。\n*   **行业报告/方案引言**：在撰写关于人工智能、数字化转型的行业分析报告或项目方案时，此资料可作为背景介绍和技术概述部分。\n*   **产品/技术宣传材料**：适用于科技公司介绍其AI产品或技术能力时，用于向客户或公众解释其底层技术原理和行业价值。\n*   **内部培训资料**：用于企业内对非技术团队（如市场、销售、管理层）进行AI基础知识普及，帮助其理解公司相关战略和产品。\n*   **内容创作素材**：为博客文章、视频脚本、社交媒体帖子等提供关于机器学习的核心要点和结构化信息。\n\n---\n**关于资料完整性的说明**：\n您提供的资料正文内容完整，结构清晰，涵盖了机器学习的定义、核心范式、应用领域、发展趋势及未来展望，形成了一个逻辑自洽的介绍性文本。因此，以上整理基于完整的正文内容进行。', NULL, 'deepseek-chat', 1031, 668, '', '2026-04-04 17:05:10.045616', '2026-04-04 17:05:10.045616', NULL, 5, 4, 'daoshi1', 6);
INSERT INTO `lab_resource_ai_analysis` VALUES (4, 'material_summary', 'done', '好的，根据您提供的资料《机器学习介绍（v1）》，我将为您整理如下：\n\n### 1. 内容摘要\n*   **核心定义**：机器学习是人工智能的核心分支，是一门交叉学科。其核心是让计算机无需显式编程，通过分析数据中的规律来自主学习、优化模型，从而进行预测和决策。\n*   **核心范式**：主要分为三大类：\n    *   **监督学习**：使用带标签的数据训练模型，解决分类（如信用评估）和回归（如房价预测）问题。\n    *   **无监督学习**：无需标签，旨在发现数据内在结构，用于用户分群、异常检测等。\n    *   **强化学习**：智能体通过与环境的交互和试错来学习最优策略，典型应用如AlphaGo、自动驾驶。\n*   **应用领域**：已广泛应用于各行各业，成为产业升级的核心动力。例如：\n    *   **金融**：量化投资、欺诈检测。\n    *   **医疗**：医学影像识别、药物研发。\n    *   **电商**：个性化推荐。\n    *   **工业**：预测性维护。\n*   **发展趋势**：当前正处于从“感知智能”向“认知智能”跨越的阶段，主要趋势包括：\n    *   大模型与多模态融合。\n    *   模型轻量化与边缘AI。\n    *   数据利用范式革新（如自监督学习）。\n    *   对可信AI（可解释性、伦理、隐私）的重视。\n*   **未来展望**：机器学习被视为一种数据驱动的思维方式，未来将结合量子计算、神经符号融合等技术，在更多领域深度赋能，推动社会向更智能、高效的方向发展。\n\n### 2. 关键词\n机器学习，人工智能，监督学习，无监督学习，强化学习，数据驱动，模型，算法，应用场景，发展趋势，可信AI\n\n### 3. 可能用途或适用场景\n*   **教学科普**：可作为面向初学者（如高校学生、非技术背景从业者）的入门介绍材料，概述机器学习的基本概念、分类和应用。\n*   **行业报告/白皮书引言**：适合作为一份行业分析报告或技术白皮书的开篇章节，为读者建立宏观认知背景。\n*   **产品/方案介绍材料**：在向客户或合作伙伴介绍与AI/机器学习相关的产品或解决方案时，可用作背景知识铺垫，帮助对方理解技术价值。\n*   **内部培训资料**：用于企业内部的跨部门技术通识培训，帮助非研发部门（如市场、销售、运营）理解公司的技术基础和能力。\n*   **内容创作素材**：为博客文章、科普视频、社交媒体帖子等提供结构清晰、内容全面的核心信息骨架。\n\n---\n**关于资料完整性的说明**：您提供的资料正文内容完整，是一篇结构清晰、涵盖定义、分类、应用、趋势和展望的综合性介绍文章，没有明显的缺失部分。', NULL, 'deepseek-chat', 1031, 611, '', '2026-04-04 17:05:18.073705', '2026-04-04 17:05:18.073705', NULL, 5, 4, 'daoshi1', 6);
INSERT INTO `lab_resource_ai_analysis` VALUES (5, 'paper_diff', 'done', '根据您提供的论文两版本 unified diff，以下是对修改内容的分析：\n\n### 1. 主要变更\n*   **标题与摘要**：标题增加了版本标识。摘要部分大幅扩充，从“简要介绍”提升为“系统阐述”，并增加了研究背景的深度（如“数字化转型深度融合”）、技术优势的具体描述（如“非线性拟合”），以及研究目标的明确性（“提供理论参考与实践借鉴”）。\n*   **关键词**：新增了“无监督学习”、“算法优化”、“多领域应用”，更全面地覆盖了论文内容。\n*   **引言**：背景描述更具体，增加了“互联网、物联网”等技术背景，并明确点出“数据过载”与“价值挖掘困难”的挑战。对传统方法局限性和机器学习优势的论述更深入。\n*   **核心原理部分**：\n    *   结构更清晰，明确提出了“体系”概念，并补充了“半监督学习”。\n    *   算法介绍更详细：增加了**随机森林**算法，并对逻辑回归、决策树、支持向量机的优缺点和适用场景描述更具体（如逻辑回归举例“垃圾邮件识别”）。\n    *   新增了对**无监督学习**（K-均值、层次、密度聚类）和**半监督学习**的专门介绍。\n*   **应用案例**：\n    *   结构更清晰，增加了引导句。\n    *   内容更丰富：医疗领域增加了“深度学习融合”和“肺癌筛查”具体案例；金融领域补充了“欺诈交易检测”和“客户分层”；电商领域细化了数据类别和分类目的。\n*   **问题与展望**：\n    *   “问题”部分从3点扩充为4点，新增了“复杂高维数据、多模态数据分类难度大”以及“计算资源需求高”两点，并明确点出“黑箱模型”概念。\n    *   “展望”部分从笼统的优化方向，发展为四个具体方向：精准化、可解释化、轻量化、融合化，并提到了“知识蒸馏、量化”等技术，与“问题”部分形成更好呼应。\n*   **篇幅与细节**：全文篇幅显著增加，论述的深度、广度和专业性均有明显提升。\n\n### 2. 结构或论证上的改进\n*   **逻辑结构强化**：论文从“初稿”的概览式介绍，转变为V2版的系统化论述。引言提出挑战，第二部分构建理论体系，第三部分展示多领域应用，第四部分分析问题并展望未来，逻辑链条更完整。\n*   **论证深度增强**：对算法的分析从简单的优缺点罗列，深入到原理、适用场景、性能瓶颈（如SVM参数调节复杂）及优化手段（如决策树剪枝）。应用案例从简单举例变为结合具体算法和价值的深入分析。\n*   **内容体系化**：明确区分了监督、无监督、半监督三大学习体系，使分类算法的介绍更有条理。将“问题”与“展望”一一对应，体现了批判性思考和解决方案的针对性。\n*   **学术严谨性提升**：术语使用更准确（如“黑箱模型”、“泛化能力”），论述更客观（指出算法局限），体现了更严谨的学术态度。\n\n### 3. 仍建议改进之处\n尽管V2版改进巨大，但作为一篇论文，仍有可提升空间：\n*   **参考文献**：diff中显示“参考文献（初稿暂略）”，**这是当前最明显的缺失**。一篇完整的学术论文必须包含规范的参考文献，以支撑文中观点，体现研究基础。\n*   **图表辅助**：全文为纯文本论述。建议考虑增加图表，例如：机器学习分类算法的体系结构图、不同算法的性能对比表格、某个应用案例（如医疗影像分类）的技术流程图等，以增强可读性和说服力。\n*   **量化与实验**（若适用）：论文目前侧重于综述和应用分析。如果研究包含原创性工作或深度分析，建议增加实验部分，用具体数据集、评估指标（如准确率、召回率、F1分数）来量化比较不同算法的性能，使论证更具实证支撑。\n*   **语言细节**：\n    *   摘要中“的需求已渗透到……”存在语病，应为“的需求已渗透至……”或“海量数据高效分类的需求……”。\n    *   部分长句可稍作拆分，以提升阅读流畅性。\n*   **“注：文档部分内容可能由AI生成”**：此声明需谨慎处理。应确保所有核心观点、论证结构和具体案例均由作者主导完成，并符合学术诚信规范。最终成稿应考虑移除或根据实际情况进行规范说明。\n\n### 4. 关于Diff的充分性\n提供的diff**足以判断**上述主要变更、结构改进及大部分待改进点。它清晰地展示了从初稿到V2版在内容、结构和深度上的全面升级。然而，diff未包含参考文献的具体内容，因此无法评估其引用是否规范、充分。此外，论文的最终格式（如章节编号、图表位置）也无法通过此文本层diff获知。\n\n**总结**：V2版相对于初稿是一次质的飞跃，结构完整、论述深入，已具备学术论文的雏形。下一步工作应重点放在**补充参考文献、考虑增加图表**，并**精细打磨语言**。如果这是一篇综述论文，目前内容已相当充实；若涉及原创研究，则需补充实验设计与分析部分。', NULL, 'deepseek-chat', 2818, 1145, '', '2026-04-04 17:09:57.324318', '2026-04-04 17:09:57.324318', 7, 5, 5, 'daoshi1', 8);
INSERT INTO `lab_resource_ai_analysis` VALUES (6, 'paper_diff', 'done', '根据您提供的论文两个版本的 unified diff，我将从学术写作的角度，对变更内容进行分析和评估。\n\n### 1. 主要变更\n\nv2 版本相较于 v1 版本进行了**全面、根本性的重写和扩展**，从一个简单的工具介绍提升为一个完整的方法学论文。主要变更体现在：\n\n*   **标题与定位**：\n    *   **标题**：从“A Unified Python Library for Multi-Omics Data Integration...”变为“Deep Fusion of Multi-Omics Data for AI-Driven Healthcare: A Unified Super Framework”。新标题更具体（“Deep Fusion”）、更具冲击力（“Super Framework”），并明确了方法核心（深度学习）。\n    *   **会议Track**：从“AI + Healthcare / Computational Cancer Genomics”微调为“AI + Medical Bioinformatics / Computational Precision Medicine”，更贴合生物信息学会议语境。\n\n*   **摘要**：\n    *   **内容**：从概述一个“轻量级、易部署的库”转变为介绍一个集成了**深度学习（自编码器）、机器学习预测、生存分析**和**自动化报告生成**的“超级统一端到端框架”。\n    *   **结果**：增加了具体的**量化性能对比**（如轮廓系数、AUC、准确率），并与传统方法（早期拼接、PCA融合）进行了比较，使贡献更具说服力。\n\n*   **结构与内容深度**：\n    *   **大幅扩充**：全文从约92行扩展到272行，每个部分都得到了极大丰富。\n    *   **引言**：新增了“背景”和“动机与贡献”小节，系统性地阐述了领域挑战、现有工具不足，并清晰列出了本工作的5点具体贡献。\n    *   **材料与方法**：\n        *   **数据**：明确了支持三种组学数据（基因组CNV、转录组、表观基因组DNA甲基化），并详细描述了模拟数据的生成方法。\n        *   **方法**：详细描述了**深度自编码器的网络结构**（层数、神经元、激活函数、训练参数）、**自动化预处理流程**（QC、KNN插补、Combat校正）、**高级分析模块**（t-SNE、LASSO特征选择、生存分析、随机森林预测）以及**自动化输出**（9种图、5张表、HTML报告）。\n        *   **对比实验**：明确设立了与传统融合方法的对比实验环节。\n    *   **结果**：用**具体数据和表格**（如表1）支撑结论，分节报告了预处理效果、融合方法性能比较、生物标志物发现、生存分析结果和计算效率。\n    *   **讨论**：结构更完善，包含“主要发现与创新”、“与现有工具对比”、“局限性与未来工作”，体现了批判性思维。\n    *   **新增部分**：增加了完整的**参考文献**列表。\n\n### 2. 结构或论证上的改进\n\nv2 版本在学术严谨性、论证深度和完整性上有**质的飞跃**：\n\n1.  **问题定义更清晰**：引言部分明确列出了多组学数据整合的四大挑战（异质性、高维性、批次效应、缺乏统一流程），使研究动机非常扎实。\n2.  **贡献更具体、可衡量**：提出了5点明确的贡献，且通过量化指标（如轮廓系数提升、AUC达到0.92）来证明其价值，而非泛泛而谈“有效”或“高效”。\n3.  **方法描述具可重复性**：对自编码器架构、预处理步骤、算法参数（如KNN的k=5，训练50个epoch）的描述非常详细，足以让其他研究者复现实验。\n4.  **论证逻辑完整**：形成了“提出问题 -> 给出解决方案（详细方法）-> 通过对比实验验证方案有效性 -> 分析结果并讨论意义与局限”的完整科研论证链条。\n5.  **结果展示更专业**：采用表格对比、引用图表（尽管在diff中未显示图本身，但提到了Figure 1, Table 1等）、报告统计显著性（p值）等方式，符合高水平学术论文的规范。\n6.  **讨论更具深度**：不仅总结优点，还主动与现有工具（如MOFA+）比较，并坦诚讨论自身局限（如仅支持三种组学），指明了未来方向，展现了学术诚信和发展视野。\n\n### 3. 仍建议改进之处\n\n尽管v2版本已非常出色，但仍有可提升的空间：\n\n1.  **“超级框架”用词**：标题和正文中多次使用“Super Framework”、“super-unified”。在严谨的学术写作中，此类营销式词汇可能略显夸张。建议考虑使用更中性的表述，如“Comprehensive Framework”或“Integrated Framework”，将“超级”体现在具体的性能优势描述上。\n2.  **实验验证部分**：\n    *   **模拟数据主导**：主要评估基于模拟数据。虽然提到了“真实世界临床子集”，但未展示在其上的具体性能结果。**强烈建议**补充在至少一个公开真实数据集（如TCGA的某种癌症多组学数据）上的验证结果，以证明框架的泛化能力。\n    *   **对比基准的广度**：目前仅与早期拼接和PCA融合对比。应考虑与当前领域内更先进的基准方法对比，例如**MOFA+**（文中在讨论部分提到但未在结果中对比）、**SNF（相似性网络融合）** 或 **MOGONET** 等深度学习方法。这能更牢固地确立新方法的优势。\n3.  **方法细节**：\n    *   **自编码器设计的合理性**：为何选择64维的潜在空间？是否有进行超参数搜索或维度选择实验？简要说明理由能增加方法可信度。\n    *   **特征选择的连贯性**：使用LASSO从64维融合特征中筛选。这64维特征是否已具备可解释性？LASSO筛选出的42个特征如何映射回原始基因？这里的信息流需要更清晰的解释。\n4.  **写作与格式**：\n    *   **图表引用**：正文中多次出现“（Figure 1）”、“（Table 1）”，但在提供的纯文本diff中未见图表。在完整论文中，需确保图表编号正确，并在首次提及时予以引用。\n    *   **语言流畅性**：部分长句可适当拆分，以提升可读性。例如，摘要和引言中的一些复合长句。\n    *   **术语一致性**：检查并统一术语，如“AI-driven healthcare”和“AI in healthcare”。\n\n### 4. 基于Diff的判断充分性\n\n提供的diff**完全足以**判断论文的核心变更和提升。它展示了从标题、摘要到各个章节（引言、方法、结果、讨论、结论）的完整重写和扩充过程，清晰地揭示了作者将一篇简单的工具公告深化为一项扎实的方法学研究的全部努力。分析基于文本内容的实质性变化，结论可靠。\n\n**总结**：v2版本是一次极其成功的修订，论文的学术价值、严谨性和完整性得到了巨大提升。当前版本已具备向高水平会议（如ISMB）投稿的雏形。下一步改进应聚焦于**强化在真实数据集上的验证**、**扩展与更先进基准的对比**，并微调部分表述以更符合学术写作规范。', NULL, 'deepseek-chat', 7978, 1544, '', '2026-04-05 07:42:19.032943', '2026-04-05 07:42:19.032943', 13, 8, 10, 'stu006', 17);

-- ----------------------------
-- Table structure for lab_resource_version
-- ----------------------------
DROP TABLE IF EXISTS `lab_resource_version`;
CREATE TABLE `lab_resource_version`  (
  `version_id` int NOT NULL AUTO_INCREMENT,
  `version_no` int UNSIGNED NOT NULL,
  `file` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `change_note` varchar(500) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `resource_id` int NOT NULL,
  `uploader_id` varchar(11) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  PRIMARY KEY (`version_id`) USING BTREE,
  UNIQUE INDEX `lab_resource_version_resource_id_version_no_6c5e6fff_uniq`(`resource_id` ASC, `version_no` ASC) USING BTREE,
  INDEX `lab_resource_version_uploader_id_a921dc08`(`uploader_id` ASC) USING BTREE,
  CONSTRAINT `lab_resource_version_resource_id_e1aa0fe2_fk_lab_resou` FOREIGN KEY (`resource_id`) REFERENCES `lab_resource` (`resource_id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `lab_resource_version_chk_1` CHECK (`version_no` >= 0)
) ENGINE = InnoDB AUTO_INCREMENT = 26 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of lab_resource_version
-- ----------------------------
INSERT INTO `lab_resource_version` VALUES (2, 1, 'lab_resources/2026/04/problem1.py', '', '2026-04-04 13:37:07.412420', 2, '1636622163');
INSERT INTO `lab_resource_version` VALUES (3, 2, 'lab_resources/2026/04/dataPreprocess.py', '', '2026-04-04 13:37:48.498273', 2, '1636622163');
INSERT INTO `lab_resource_version` VALUES (4, 1, 'lab_resources/2026/04/problem1_sgAy7xi.py', '', '2026-04-04 16:13:06.899513', 3, 'daoshi1');
INSERT INTO `lab_resource_version` VALUES (5, 2, 'lab_resources/2026/04/problem1_-_副本.py', '代码结构更紧凑、可读性更强', '2026-04-04 16:57:08.590445', 3, 'daoshi1');
INSERT INTO `lab_resource_version` VALUES (6, 1, 'lab_resources/2026/04/机器学习数据驱动的智能演进之路.pdf', '', '2026-04-04 17:02:01.341244', 4, 'daoshi1');
INSERT INTO `lab_resource_version` VALUES (7, 1, 'lab_resources/2026/04/机器学习在数据分类中的应用研究初稿.pdf', '初稿', '2026-04-04 17:08:49.392498', 5, 'daoshi1');
INSERT INTO `lab_resource_version` VALUES (8, 2, 'lab_resources/2026/04/机器学习在数据分类中的应用研究V2版.pdf', '扩充内容、深化分析', '2026-04-04 17:09:23.565866', 5, 'daoshi1');
INSERT INTO `lab_resource_version` VALUES (9, 1, 'lab_resources/2026/04/medical_lesion_detection.py', '', '2026-04-04 19:02:17.255515', 6, 'tea001');
INSERT INTO `lab_resource_version` VALUES (10, 1, 'lab_resources/2026/04/cifar10_optimized_classification.py', '', '2026-04-04 19:04:38.350399', 7, 'tea001');
INSERT INTO `lab_resource_version` VALUES (11, 1, 'lab_resources/2026/04/house-prices-advanced-regression-techniques.zip', '', '2026-04-05 03:24:03.634949', 8, 'daoshi1');
INSERT INTO `lab_resource_version` VALUES (12, 1, 'lab_resources/2026/04/multi_omics_analysis_v1.0.py', 'multi_omics_analysis_code_v1.0 初始版本', '2026-04-05 03:38:05.096658', 9, 'tea003');
INSERT INTO `lab_resource_version` VALUES (13, 1, 'lab_resources/2026/04/ISMB2026_MultiOmics_Paper.pdf', '初稿', '2026-04-05 03:43:06.567829', 10, 'tea003');
INSERT INTO `lab_resource_version` VALUES (14, 2, 'lab_resources/2026/04/multi_omics_analysis_v2.0.py', '新增核心功能：缺失值填充、批次校正、无监督聚类、火山图 / 热图可视化、功能富集分析 工程化优化：自动创建结果目录、日志输出、异常处理、参数可配置 实用性提升：支持真实数据导入、兼容标准生物信息学分析流程 可视化增强：一键输出 4 种专业分析图表', '2026-04-05 04:04:01.872666', 9, 'stu007');
INSERT INTO `lab_resource_version` VALUES (16, 3, 'lab_resources/2026/04/multi_omics_analysis_v3.0_swUX3s5.py', '新增功能', '2026-04-05 04:08:09.380193', 9, 'stu007');
INSERT INTO `lab_resource_version` VALUES (17, 2, 'lab_resources/2026/04/Deep_Fusion_of_Multi-Omics_Data_for_AI-Driven_Healthcare__A_Unifie_bAhr0ym.pdf', '补充实验对比、创新点详解、结果分析', '2026-04-05 04:12:14.131309', 10, 'stu008');
INSERT INTO `lab_resource_version` VALUES (18, 1, 'lab_resources/2026/04/1yc5qd0f2c.png', '', '2026-04-05 04:53:11.550174', 11, 'daoshi1');
INSERT INTO `lab_resource_version` VALUES (19, 1, 'lab_resources/2026/04/强化学习算法评估指标手册.pdf', '', '2026-04-05 06:45:59.124008', 12, 'tea003');
INSERT INTO `lab_resource_version` VALUES (20, 1, 'lab_resources/2026/04/Dataset-benchmark-job-shop-scheduling-problem-master.zip', '', '2026-04-05 06:47:10.933901', 13, 'tea003');
INSERT INTO `lab_resource_version` VALUES (21, 1, 'lab_resources/2026/04/MAPPO_强化学习初版.py', '初始版本，包含 DQN、PPO、MAPPO', '2026-04-05 06:49:08.457172', 14, 'tea003');
INSERT INTO `lab_resource_version` VALUES (22, 2, 'lab_resources/2026/04/MAPPO_强化学习加强版.py', '这是进阶加强版，在原版基础上做了核心算法优化、功能增强、工业级鲁棒性、可视化、模型管理', '2026-04-05 06:51:19.237098', 14, 'stu006');
INSERT INTO `lab_resource_version` VALUES (23, 3, 'lab_resources/2026/04/MAPPO_强化学习最终版.py', '进阶 DQN 家族、CTDE 架构 MAPPO、自动适配 Gym / 自定义环境', '2026-04-05 06:52:22.298738', 14, 'stu006');
INSERT INTO `lab_resource_version` VALUES (24, 1, 'lab_resources/2026/04/基于_DQN_与_MAPPO_的工业调度基础强化学习方法研究.pdf', '初稿', '2026-04-05 06:54:48.055965', 15, 'stu006');
INSERT INTO `lab_resource_version` VALUES (25, 2, 'lab_resources/2026/04/基于改进_DQN_与_MAPPO_的工业智能调度强化学习方法研究.pdf', '对论文初稿的修改', '2026-04-05 06:56:54.310239', 15, 'stu006');

-- ----------------------------
-- Table structure for lab_task
-- ----------------------------
DROP TABLE IF EXISTS `lab_task`;
CREATE TABLE `lab_task`  (
  `task_id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `description` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `deadline` datetime(6) NOT NULL,
  `status` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `assignee_id` varchar(11) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `created_by_id` varchar(11) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `lab_id` int NOT NULL,
  PRIMARY KEY (`task_id`) USING BTREE,
  INDEX `lab_task_lab_id_923f7b96_fk_lab_lab_id`(`lab_id` ASC) USING BTREE,
  INDEX `lab_task_assignee_id_9395ae01`(`assignee_id` ASC) USING BTREE,
  INDEX `lab_task_created_by_id_1e1bac46`(`created_by_id` ASC) USING BTREE,
  CONSTRAINT `lab_task_lab_id_923f7b96_fk_lab_lab_id` FOREIGN KEY (`lab_id`) REFERENCES `lab` (`lab_id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of lab_task
-- ----------------------------
INSERT INTO `lab_task` VALUES (1, '??????PPT', '?????15???????', '2026-04-21 04:00:00.000000', 'submitted', '2026-04-04 09:45:16.849636', '2026-04-04 11:27:06.263155', '1636622163', 'daoshi', 2);
INSERT INTO `lab_task` VALUES (2, '《CIFAR-10 图像分类模型优化任务》', '基于 ResNet、ViT 等模型优化 CIFAR-10 分类性能，尝试数据增强、注意力机制等方法，目标准确率超过 95%', '2026-04-25 04:00:00.000000', 'todo', '2026-04-04 18:40:05.232575', '2026-04-04 18:40:05.232575', 'tea001', 'tea001', 7);
INSERT INTO `lab_task` VALUES (3, '《医学影像病灶检测任务》', '基于 iChallenge-PM 数据集，完成眼底图像病灶检测模型开发，实现病灶区域的自动识别与定位', '2026-05-20 08:00:00.000000', 'todo', '2026-04-04 18:40:39.167698', '2026-04-04 18:40:39.167698', 'tea001', 'tea001', 7);
INSERT INTO `lab_task` VALUES (4, '《多组学数据整合分析任务》', '整合基因组、转录组数据，构建疾病关联预测模型，挖掘潜在的疾病生物标志物', '2026-05-25 04:00:00.000000', 'todo', '2026-04-05 03:21:09.202158', '2026-04-05 03:21:09.202158', 'tea003', 'tea003', 8);
INSERT INTO `lab_task` VALUES (5, '读论文', '读这篇论文，做一个15分钟的汇报', '2026-04-05 10:00:00.000000', 'submitted', '2026-04-05 04:47:03.438827', '2026-04-05 07:05:39.794189', 'xuesheng1', 'daoshi1', 5);
INSERT INTO `lab_task` VALUES (6, '《基于 DQN 的智能调度决策模型开发》', '针对工业生产调度场景，搭建 DQN 强化学习模型，优化资源分配与生产效率', '2026-04-30 04:00:00.000000', 'todo', '2026-04-05 06:42:05.120754', '2026-04-05 06:42:05.120754', 'tea003', 'tea003', 9);

-- ----------------------------
-- Table structure for lab_task_attachment
-- ----------------------------
DROP TABLE IF EXISTS `lab_task_attachment`;
CREATE TABLE `lab_task_attachment`  (
  `attachment_id` int NOT NULL AUTO_INCREMENT,
  `file` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `note` varchar(500) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `task_id` int NOT NULL,
  `uploaded_by_id` varchar(11) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  PRIMARY KEY (`attachment_id`) USING BTREE,
  INDEX `lab_task_attachment_task_id_3cf527ed_fk_lab_task_task_id`(`task_id` ASC) USING BTREE,
  INDEX `lab_task_attachment_uploaded_by_id_a330d327`(`uploaded_by_id` ASC) USING BTREE,
  CONSTRAINT `lab_task_attachment_task_id_3cf527ed_fk_lab_task_task_id` FOREIGN KEY (`task_id`) REFERENCES `lab_task` (`task_id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of lab_task_attachment
-- ----------------------------
INSERT INTO `lab_task_attachment` VALUES (1, 'lab_task_submit/2026/04/2067280.png', '', '2026-04-05 07:05:33.841963', 5, 'xuesheng1');

-- ----------------------------
-- Table structure for notification
-- ----------------------------
DROP TABLE IF EXISTS `notification`;
CREATE TABLE `notification`  (
  `notification_id` int NOT NULL AUTO_INCREMENT,
  `kind` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `title` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `body` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `link_url` varchar(500) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `is_read` tinyint(1) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `user_id` varchar(11) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  PRIMARY KEY (`notification_id`) USING BTREE,
  INDEX `notification_user_id_1002fc38`(`user_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 25 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of notification
-- ----------------------------
INSERT INTO `notification` VALUES (1, 'board_reply', '?????? ? ????', '???', '/lab/2/board/3/', 1, '2026-04-04 11:23:32.991314', 'daoshi');
INSERT INTO `notification` VALUES (2, 'board_pinned', '???????? ? ????', '?????CNN', '/lab/2/board/4/', 1, '2026-04-04 11:25:54.933367', '1636622163');
INSERT INTO `notification` VALUES (3, 'join_approved', '???????PCB????', '??????????', '/lab/3/board/', 1, '2026-04-04 11:29:47.663463', '1636622163');
INSERT INTO `notification` VALUES (4, 'join_approved', '已加入课题组「机器学习与数据挖掘课题组」', '您的入组申请已通过。', '/lab/5/board/', 1, '2026-04-04 16:16:41.477000', 'xuesheng1');
INSERT INTO `notification` VALUES (5, 'join_approved', '已加入课题组「AI 驱动的生物信息学与精准医疗课题组」', '您的入组申请已通过。', '/lab/8/board/', 1, '2026-04-05 03:46:19.061891', 'stu006');
INSERT INTO `notification` VALUES (6, 'board_reply', '帖子有新回复 · AI 驱动的生物信息学与精准医疗课题组', '同学你好，这个问题很常见，我们课题组常用的方法是欠采样（随机负采样，保持正负样本 1:1 或 1:2），或者过采样（SMOTE、ADASYN），另外可以使用带权重的损失函数，给正样本更高的权重。我把采样代码发在资源库了，你可以参考。', '/lab/8/board/8/', 1, '2026-04-05 03:48:23.726828', 'stu006');
INSERT INTO `notification` VALUES (7, 'join_approved', '已加入课题组「AI 驱动的生物信息学与精准医疗课题组」', '您的入组申请已通过。', '/lab/8/board/', 0, '2026-04-05 03:51:15.646858', 'stu007');
INSERT INTO `notification` VALUES (8, 'board_reply', '帖子有新回复 · AI 驱动的生物信息学与精准医疗课题组', '我用了分层负采样，根据 miRNA 和疾病的度来采样，避免采样到容易预测的负样本，效果比随机采样好很多，AUC 提升了 3% 左右。', '/lab/8/board/8/', 1, '2026-04-05 03:52:00.845204', 'stu006');
INSERT INTO `notification` VALUES (9, 'board_reply', '帖子有新回复 · AI 驱动的生物信息学与精准医疗课题组', '很棒的结果！可以在下次组会上详细讲讲你的模型改进和实验设置，我们可以把这个模型作为课题组的基准模型。', '/lab/8/board/9/', 0, '2026-04-05 03:55:47.242359', 'stu007');
INSERT INTO `notification` VALUES (10, 'board_reply', '帖子有新回复 · AI 驱动的生物信息学与精准医疗课题组', '求分享超参数设置！我用 GAT 跑的 AUC 只有 90% 左右，差很多。', '/lab/8/board/9/', 0, '2026-04-05 03:56:12.773944', 'stu007');
INSERT INTO `notification` VALUES (11, 'join_approved', '已加入课题组「AI 驱动的生物信息学与精准医疗课题组」', '您的入组申请已通过。', '/lab/8/board/', 0, '2026-04-05 03:58:35.324696', 'stu008');
INSERT INTO `notification` VALUES (12, 'board_reply', '帖子有新回复 · AI 驱动的生物信息学与精准医疗课题组', '我用了这个代码，跑通了！在我的数据集上 AUC 也有 92.8%，感谢分享。', '/lab/8/board/9/', 0, '2026-04-05 03:59:15.221453', 'stu007');
INSERT INTO `notification` VALUES (13, 'board_reply', '帖子有新回复 · 机器学习与数据挖掘课题组', '收到', '/lab/5/board/7/', 1, '2026-04-05 05:10:38.788023', 'daoshi1');
INSERT INTO `notification` VALUES (14, 'join_approved', '已加入课题组「强化学习与智能决策优化课题组」', '您的入组申请已通过。', '/lab/9/board/', 1, '2026-04-05 06:36:37.670350', 'stu006');
INSERT INTO `notification` VALUES (15, 'join_approved', '已加入课题组「强化学习与智能决策优化课题组」', '您的入组申请已通过。', '/lab/9/board/', 0, '2026-04-05 06:40:48.580908', 'stu009');
INSERT INTO `notification` VALUES (16, 'board_reply', '帖子有新回复 · 强化学习与智能决策优化课题组', '同学你好，先检查奖励函数设计是否合理，可加入奖励塑形；另外适当减小学习率、增大经验回放池，也可以尝试加入全局状态信息，我把调参指南发在资料区了。', '/lab/9/board/10/', 1, '2026-04-05 06:58:25.471414', 'stu006');
INSERT INTO `notification` VALUES (17, 'board_reply', '帖子有新回复 · 强化学习与智能决策优化课题组', '我之前也遇到过，加了梯度裁剪之后收敛快了很多，另外 batch size 调大一点也能稳定训练。', '/lab/9/board/10/', 1, '2026-04-05 06:59:00.387947', 'stu006');
INSERT INTO `notification` VALUES (18, 'board_reply', '帖子有新回复 · 强化学习与智能决策优化课题组', '请问奖励函数是怎么设计的？我做的时候总出现局部最优的问题。', '/lab/9/board/11/', 0, '2026-04-05 07:01:19.776146', 'stu009');
INSERT INTO `notification` VALUES (19, 'board_reply', '帖子有新回复 · 强化学习与智能决策优化课题组', '实践效果很不错，下次组会可以做专题分享，我们可以基于这个模型拓展到更多工业场景。', '/lab/9/board/11/', 0, '2026-04-05 07:14:56.423122', 'stu009');
INSERT INTO `notification` VALUES (20, 'join_approved', '已加入课题组「大语言模型与通用人工智能课题组」', '您的入组申请已通过。', '/lab/6/board/', 0, '2026-04-05 07:44:44.501855', 'stu003');
INSERT INTO `notification` VALUES (21, 'join_approved', '已加入课题组「大语言模型与通用人工智能课题组」', '您的入组申请已通过。', '/lab/6/board/', 0, '2026-04-05 07:44:51.968041', 'stu001');
INSERT INTO `notification` VALUES (22, 'join_approved', '已加入课题组「计算机视觉与多模态感知课题组」', '您的入组申请已通过。', '/lab/7/board/', 0, '2026-04-05 07:44:53.809822', 'stu001');
INSERT INTO `notification` VALUES (23, 'join_approved', '已加入课题组「计算机视觉与多模态感知课题组」', '您的入组申请已通过。', '/lab/7/board/', 0, '2026-04-05 07:44:57.854642', 'stu002');
INSERT INTO `notification` VALUES (24, 'join_approved', '已加入课题组「计算机视觉与多模态感知课题组」', '您的入组申请已通过。', '/lab/7/board/', 0, '2026-04-05 07:46:21.320556', 'stu004');

-- ----------------------------
-- Table structure for user_list
-- ----------------------------
DROP TABLE IF EXISTS `user_list`;
CREATE TABLE `user_list`  (
  `user_id` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `pass_word` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `role` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `avatar` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `phone` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(254) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`user_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of user_list
-- ----------------------------
INSERT INTO `user_list` VALUES ('1', '??_1', '1', 'student', NULL, '', '');
INSERT INTO `user_list` VALUES ('1636622163', 'www', '1636622163Wyj.', 'student', NULL, '', '');
INSERT INTO `user_list` VALUES ('2', '??_2', '2', 'student', NULL, '', '');
INSERT INTO `user_list` VALUES ('daoshi', '???', '1636622163Wyj.', 'mentor', NULL, '', '');
INSERT INTO `user_list` VALUES ('daoshi1', '李老师', '123456', 'mentor', 'user_avatars/2026/04/花.jpg', '12322332312', '1234@1234.com');
INSERT INTO `user_list` VALUES ('mentor01', '??', '123456', 'mentor', NULL, '', '');
INSERT INTO `user_list` VALUES ('mentor02', '??', '123456', 'mentor', NULL, '', '');
INSERT INTO `user_list` VALUES ('stu001	', '张明宇', '123456', 'student', NULL, '', '');
INSERT INTO `user_list` VALUES ('stu001', '张明宇', '123456', 'student', NULL, '', '');
INSERT INTO `user_list` VALUES ('stu002', '李雨桐', '123456	', 'student', NULL, '', '');
INSERT INTO `user_list` VALUES ('stu003', '王浩宇', '123456', 'student', '', '', '');
INSERT INTO `user_list` VALUES ('stu004', '陈雨欣', '123456', 'student', '', '', '');
INSERT INTO `user_list` VALUES ('stu005', '刘泽宇', '123456', 'student', '', '', '');
INSERT INTO `user_list` VALUES ('stu006', '赵思雅', '123456', 'student', NULL, '', '');
INSERT INTO `user_list` VALUES ('stu007', '黄俊豪', '123456', 'student', NULL, '', '');
INSERT INTO `user_list` VALUES ('stu008', '周佳怡', '123456', 'student', NULL, '', '');
INSERT INTO `user_list` VALUES ('stu009', '吴子轩', '123456', 'student', NULL, '', '');
INSERT INTO `user_list` VALUES ('stu010', '郑佳宁', '123456', 'student', NULL, '', '');
INSERT INTO `user_list` VALUES ('tea001', '陈明远', '123456', 'mentor', NULL, '', '');
INSERT INTO `user_list` VALUES ('tea002', '李淑华', '123456	', 'student', NULL, '', '');
INSERT INTO `user_list` VALUES ('tea003', '张伟峰', '123456', 'mentor', NULL, '', '');
INSERT INTO `user_list` VALUES ('user001', '??', '123456', 'student', NULL, '', '');
INSERT INTO `user_list` VALUES ('user002', '??', '123456', 'student', NULL, '', '');
INSERT INTO `user_list` VALUES ('user003', '??', '123456', 'student', NULL, '', '');
INSERT INTO `user_list` VALUES ('user004', '??', '123456', 'student', NULL, '', '');
INSERT INTO `user_list` VALUES ('user005', '??', '123456', 'student', NULL, '', '');
INSERT INTO `user_list` VALUES ('user006', '??', '123456', 'student', NULL, '', '');
INSERT INTO `user_list` VALUES ('user007', '??', '123456', 'student', NULL, '', '');
INSERT INTO `user_list` VALUES ('user008', '??', '123456', 'student', NULL, '', '');
INSERT INTO `user_list` VALUES ('user009', '??', '123456', 'student', NULL, '', '');
INSERT INTO `user_list` VALUES ('user010', '??', '123456', 'student', NULL, '', '');
INSERT INTO `user_list` VALUES ('user011', '??', '123456', 'student', NULL, '', '');
INSERT INTO `user_list` VALUES ('user012', '??', '123456', 'student', NULL, '', '');
INSERT INTO `user_list` VALUES ('user013', '??', '123456', 'student', NULL, '', '');
INSERT INTO `user_list` VALUES ('user014', '??', '123456', 'student', NULL, '', '');
INSERT INTO `user_list` VALUES ('user015', '??', '123456', 'student', NULL, '', '');
INSERT INTO `user_list` VALUES ('user016', '??', '123456', 'student', NULL, '', '');
INSERT INTO `user_list` VALUES ('user017', '??', '123456', 'student', NULL, '', '');
INSERT INTO `user_list` VALUES ('user018', '??', '123456', 'student', NULL, '', '');
INSERT INTO `user_list` VALUES ('user019', '??', '123456', 'student', NULL, '', '');
INSERT INTO `user_list` VALUES ('user020', '??', '123456', 'student', NULL, '', '');
INSERT INTO `user_list` VALUES ('xuesheng1', '王梁', '123456', 'student', NULL, '', '');

SET FOREIGN_KEY_CHECKS = 1;
