/*
户外俱乐部网站数据库 - 合并版
基于 outdoorclub_backend_fixed.sql 的驼峰命名结构
融合 outdoorclub.sql 的测试数据
Database: outdoorclub
*/

/*!40101 SET NAMES utf8 */;
/*!40101 SET SQL_MODE='NO_AUTO_VALUE_ON_ZERO'*/;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

CREATE DATABASE /*!32312 IF NOT EXISTS*/`outdoorclub` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `outdoorclub`;

-- 先禁用外键检查，避免外键约束导致的导入问题
SET FOREIGN_KEY_CHECKS = 0;

-- 删除已存在的表（按照外键依赖的逆序）
DROP TABLE IF EXISTS payments;
DROP TABLE IF EXISTS aiRecommendations;
DROP TABLE IF EXISTS reviews;
DROP TABLE IF EXISTS certificates;
DROP TABLE IF EXISTS userCourses;
DROP TABLE IF EXISTS userActivities;
DROP TABLE IF EXISTS courses;
DROP TABLE IF EXISTS clubGuides;
DROP TABLE IF EXISTS clubHighlights;
DROP TABLE IF EXISTS clubRoutes;
DROP TABLE IF EXISTS clubs;
DROP TABLE IF EXISTS activities;
DROP TABLE IF EXISTS `user`;

-- =============================================
-- 1. 用户表 (使用 outdoorclub_backend_fixed.sql 的结构)
-- =============================================
CREATE TABLE IF NOT EXISTS `user` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT 'id',
  `userAccount` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '账号',
  `userPassword` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '密码',
  `unionId` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '微信开放平台id',
  `mpOpenId` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '公众号openId',
  `userName` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户昵称',
  `userAvatar` varchar(1024) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户头像',
  `userProfile` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户简介',
  `userRole` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'user' COMMENT '用户角色：user/admin/ban',
  `createTime` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updateTime` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `isDelete` tinyint NOT NULL DEFAULT '0' COMMENT '是否删除',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_unionId` (`unionId`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=2015629289921245186 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='用户';

-- =============================================
-- 2. 活动表 (融合结构：添加 price 字段)
-- =============================================
CREATE TABLE IF NOT EXISTS activities (
    id INT PRIMARY KEY AUTO_INCREMENT COMMENT '活动ID',
    name VARCHAR(100) NOT NULL COMMENT '活动名称',
    type ENUM('hiking', 'climbing', 'cycling', 'camping', 'mountain') NOT NULL COMMENT '活动类型',
    location VARCHAR(200) NOT NULL COMMENT '活动地点',
    description TEXT COMMENT '活动描述',
    difficulty ENUM('beginner', 'intermediate', 'advanced', 'expert', 'extreme') COMMENT '难度等级',
    duration VARCHAR(50) COMMENT '活动时长',
    altitude VARCHAR(50) COMMENT '海拔（仅雪山攀登）',
    height VARCHAR(50) COMMENT '高度（仅攀岩）',
    image VARCHAR(500) COMMENT '活动图片URL',
    price DECIMAL(10, 2) COMMENT '活动价格',
    maxParticipants INT COMMENT '最大参与人数',
    currentParticipants INT DEFAULT 0 COMMENT '当前参与人数',
    status ENUM('draft', 'published', 'closed', 'cancelled') DEFAULT 'draft' COMMENT '活动状态',
    createTime TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updateTime TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    INDEX idx_type (type),
    INDEX idx_difficulty (difficulty),
    INDEX idx_status (status),
    INDEX idx_location (location)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='活动表';

-- =============================================
-- 3. 俱乐部表
-- =============================================
CREATE TABLE IF NOT EXISTS clubs (
    id INT PRIMARY KEY AUTO_INCREMENT COMMENT '俱乐部ID',
    name VARCHAR(100) NOT NULL COMMENT '俱乐部名称',
    logo VARCHAR(500) COMMENT '俱乐部Logo URL',
    image VARCHAR(500) COMMENT '俱乐部图片URL',
    rating DECIMAL(3,2) DEFAULT 0.00 COMMENT '评分',
    reviewCount INT DEFAULT 0 COMMENT '评价数量',
    founded VARCHAR(50) COMMENT '成立时间',
    experience VARCHAR(50) COMMENT '经验年限',
    guides VARCHAR(100) COMMENT '向导数量',
    description TEXT COMMENT '俱乐部描述',
    contactPhone VARCHAR(20) COMMENT '联系电话',
    contactEmail VARCHAR(100) COMMENT '联系邮箱',
    address VARCHAR(500) COMMENT '地址',
    status ENUM('active', 'inactive') DEFAULT 'active' COMMENT '状态',
    createTime TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updateTime TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    INDEX idx_status (status),
    INDEX idx_rating (rating)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='俱乐部表';

-- =============================================
-- 4. 俱乐部路线表
-- =============================================
CREATE TABLE IF NOT EXISTS clubRoutes (
    id INT PRIMARY KEY AUTO_INCREMENT COMMENT '路线ID',
    clubId INT NOT NULL COMMENT '俱乐部ID',
    name VARCHAR(100) NOT NULL COMMENT '路线名称',
    price DECIMAL(10,2) NOT NULL COMMENT '价格',
    description TEXT COMMENT '路线描述',
    difficulty ENUM('beginner', 'intermediate', 'advanced', 'expert', 'extreme') COMMENT '难度等级',
    duration VARCHAR(50) COMMENT '活动时长',
    location VARCHAR(200) COMMENT '路线地点',
    image VARCHAR(500) COMMENT '路线图片URL',
    status ENUM('active', 'inactive') DEFAULT 'active' COMMENT '状态',
    createTime TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updateTime TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    FOREIGN KEY (clubId) REFERENCES clubs(id) ON DELETE CASCADE,
    INDEX idx_clubId (clubId),
    INDEX idx_status (status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='俱乐部路线表';

-- =============================================
-- 5. 俱乐部优势表 (原 club_highlights)
-- =============================================
CREATE TABLE IF NOT EXISTS clubHighlights (
    id INT PRIMARY KEY AUTO_INCREMENT COMMENT '优势ID',
    clubId INT NOT NULL COMMENT '俱乐部ID',
    highlightText VARCHAR(200) NOT NULL COMMENT '优势文本',
    sortOrder INT DEFAULT 0 COMMENT '排序',
    createTime TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    FOREIGN KEY (clubId) REFERENCES clubs(id) ON DELETE CASCADE,
    INDEX idx_clubId (clubId)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='俱乐部优势表';

-- =============================================
-- 6. 俱乐部向导表 (原 guides)
-- =============================================
CREATE TABLE IF NOT EXISTS clubGuides (
    id INT PRIMARY KEY AUTO_INCREMENT COMMENT '向导ID',
    clubId INT NOT NULL COMMENT '俱乐部ID',
    name VARCHAR(50) NOT NULL COMMENT '向导姓名',
    experience TEXT COMMENT '经验描述',
    specialties JSON COMMENT '专长（JSON数组）',
    rating DECIMAL(3,2) DEFAULT 0.00 COMMENT '评分',
    activities INT DEFAULT 0 COMMENT '活动次数',
    certifications VARCHAR(200) COMMENT '认证资质',
    avatar VARCHAR(500) COMMENT '头像URL',
    status ENUM('active', 'inactive') DEFAULT 'active' COMMENT '状态',
    createTime TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updateTime TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    FOREIGN KEY (clubId) REFERENCES clubs(id) ON DELETE CASCADE,
    INDEX idx_clubId (clubId),
    INDEX idx_status (status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='俱乐部向导表';

-- =============================================
-- 7. 课程表 (融合结构)
-- =============================================
CREATE TABLE IF NOT EXISTS courses (
    id INT PRIMARY KEY AUTO_INCREMENT COMMENT '课程ID',
    name VARCHAR(100) NOT NULL COMMENT '课程名称',
    image VARCHAR(500) COMMENT '课程图片URL',
    shortDescription VARCHAR(500) COMMENT '简短描述',
    detailedDescription TEXT COMMENT '详细描述',
    difficulty ENUM('beginner', 'intermediate', 'advanced') COMMENT '难度等级',
    duration VARCHAR(50) COMMENT '课程时长',
    prerequisites VARCHAR(200) COMMENT '前置要求',
    targetAudience VARCHAR(200) COMMENT '目标人群',
    category VARCHAR(50) COMMENT '课程分类',
    price DECIMAL(10,2) NOT NULL COMMENT '价格',
    maxParticipants INT COMMENT '最大参与人数',
    currentParticipants INT DEFAULT 0 COMMENT '当前参与人数',
    status ENUM('draft', 'published', 'closed', 'cancelled') DEFAULT 'draft' COMMENT '课程状态',
    createTime TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updateTime TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    INDEX idx_category (category),
    INDEX idx_difficulty (difficulty),
    INDEX idx_status (status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='课程表';

-- =============================================
-- 8. 用户活动记录表
-- =============================================
CREATE TABLE IF NOT EXISTS userActivities (
    id INT PRIMARY KEY AUTO_INCREMENT COMMENT '记录ID',
    userId BIGINT NOT NULL COMMENT '用户ID',
    activityId INT NOT NULL COMMENT '活动ID',
    clubId INT COMMENT '俱乐部ID',
    status ENUM('pending', 'confirmed', 'in_progress', 'completed', 'cancelled') DEFAULT 'pending' COMMENT '状态',
    registrationDate TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '报名日期',
    activityDate DATE COMMENT '活动日期',
    formData JSON COMMENT '报名表单数据（JSON）',
    paymentStatus ENUM('unpaid', 'paid', 'refunded') DEFAULT 'unpaid' COMMENT '支付状态',
    paymentAmount DECIMAL(10,2) COMMENT '支付金额',
    paymentTime TIMESTAMP NULL COMMENT '支付时间',
    createTime TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updateTime TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    FOREIGN KEY (userId) REFERENCES user(id) ON DELETE CASCADE,
    FOREIGN KEY (activityId) REFERENCES activities(id) ON DELETE CASCADE,
    FOREIGN KEY (clubId) REFERENCES clubs(id) ON DELETE SET NULL,
    INDEX idx_userId (userId),
    INDEX idx_activityId (activityId),
    INDEX idx_status (status),
    INDEX idx_paymentStatus (paymentStatus)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='用户活动记录表';

-- =============================================
-- 9. 用户课程记录表
-- =============================================
CREATE TABLE IF NOT EXISTS userCourses (
    id INT PRIMARY KEY AUTO_INCREMENT COMMENT '记录ID',
    userId BIGINT NOT NULL COMMENT '用户ID',
    courseId INT NOT NULL COMMENT '课程ID',
    status ENUM('pending', 'confirmed', 'learning', 'completed', 'cancelled') DEFAULT 'pending' COMMENT '状态',
    registrationDate TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '报名日期',
    startDate DATE COMMENT '开始日期',
    endDate DATE COMMENT '结束日期',
    formData JSON COMMENT '报名表单数据（JSON）',
    paymentStatus ENUM('unpaid', 'paid', 'refunded') DEFAULT 'unpaid' COMMENT '支付状态',
    paymentAmount DECIMAL(10,2) COMMENT '支付金额',
    paymentTime TIMESTAMP NULL COMMENT '支付时间',
    progress INT DEFAULT 0 COMMENT '学习进度（0-100）',
    createTime TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updateTime TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    FOREIGN KEY (userId) REFERENCES user(id) ON DELETE CASCADE,
    FOREIGN KEY (courseId) REFERENCES courses(id) ON DELETE CASCADE,
    INDEX idx_userId (userId),
    INDEX idx_courseId (courseId),
    INDEX idx_status (status),
    INDEX idx_paymentStatus (paymentStatus)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='用户课程记录表';

-- =============================================
-- 10. 证书表
-- =============================================
CREATE TABLE IF NOT EXISTS certificates (
    id INT PRIMARY KEY AUTO_INCREMENT COMMENT '证书ID',
    userId BIGINT NOT NULL COMMENT '用户ID',
    courseId INT NOT NULL COMMENT '课程ID',
    certificateNumber VARCHAR(100) UNIQUE NOT NULL COMMENT '证书编号',
    certificateType ENUM('course', 'activity', 'achievement') DEFAULT 'course' COMMENT '证书类型',
    issueDate TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '颁发日期',
    expiryDate TIMESTAMP NULL COMMENT '过期日期',
    status ENUM('active', 'expired', 'revoked') DEFAULT 'active' COMMENT '状态',
    certificateUrl VARCHAR(500) COMMENT '证书文件URL',
    createTime TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    FOREIGN KEY (userId) REFERENCES user(id) ON DELETE CASCADE,
    FOREIGN KEY (courseId) REFERENCES courses(id) ON DELETE CASCADE,
    INDEX idx_userId (userId),
    INDEX idx_courseId (courseId),
    INDEX idx_certificateNumber (certificateNumber),
    INDEX idx_status (status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='证书表';

-- =============================================
-- 11. 评价表 (融合结构)
-- =============================================
CREATE TABLE IF NOT EXISTS reviews (
    id INT PRIMARY KEY AUTO_INCREMENT COMMENT '评价ID',
    userId BIGINT NOT NULL COMMENT '用户ID',
    activityId INT COMMENT '活动ID',
    courseId INT COMMENT '课程ID',
    clubId INT COMMENT '俱乐部ID',
    targetType VARCHAR(50) COMMENT '评价目标类型 (activity/club/course)',
    rating TINYINT NOT NULL COMMENT '评分（1-5）',
    content TEXT COMMENT '评价内容',
    status ENUM('pending', 'approved', 'rejected') DEFAULT 'pending' COMMENT '审核状态',
    createTime TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updateTime TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    FOREIGN KEY (userId) REFERENCES user(id) ON DELETE CASCADE,
    FOREIGN KEY (activityId) REFERENCES activities(id) ON DELETE CASCADE,
    FOREIGN KEY (courseId) REFERENCES courses(id) ON DELETE CASCADE,
    FOREIGN KEY (clubId) REFERENCES clubs(id) ON DELETE CASCADE,
    INDEX idx_userId (userId),
    INDEX idx_activityId (activityId),
    INDEX idx_courseId (courseId),
    INDEX idx_clubId (clubId),
    INDEX idx_rating (rating),
    INDEX idx_status (status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='评价表';

-- =============================================
-- 12. AI推荐记录表
-- =============================================
CREATE TABLE IF NOT EXISTS aiRecommendations (
    id INT PRIMARY KEY AUTO_INCREMENT COMMENT '推荐ID',
    userId BIGINT NOT NULL COMMENT '用户ID',
    userInfo JSON COMMENT '用户信息（JSON）',
    recommendations JSON COMMENT '推荐结果（JSON）',
    recommendationType ENUM('activity', 'route', 'course') DEFAULT 'activity' COMMENT '推荐类型',
    createTime TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    FOREIGN KEY (userId) REFERENCES user(id) ON DELETE CASCADE,
    INDEX idx_userId (userId),
    INDEX idx_type (recommendationType)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='AI推荐记录表';

-- =============================================
-- 13. 支付记录表
-- =============================================
CREATE TABLE IF NOT EXISTS payments (
    id INT PRIMARY KEY AUTO_INCREMENT COMMENT '支付ID',
    userId BIGINT NOT NULL COMMENT '用户ID',
    orderType ENUM('activity', 'course', 'product') NOT NULL COMMENT '订单类型',
    orderId INT NOT NULL COMMENT '订单ID',
    paymentMethod VARCHAR(50) COMMENT '支付方式',
    paymentStatus ENUM('pending', 'success', 'failed', 'refunded') DEFAULT 'pending' COMMENT '支付状态',
    amount DECIMAL(10,2) NOT NULL COMMENT '支付金额',
    transactionId VARCHAR(100) COMMENT '第三方交易号',
    paidTime TIMESTAMP NULL COMMENT '支付时间',
    createTime TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updateTime TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    FOREIGN KEY (userId) REFERENCES user(id) ON DELETE CASCADE,
    INDEX idx_userId (userId),
    INDEX idx_orderType (orderType),
    INDEX idx_paymentStatus (paymentStatus),
    INDEX idx_transactionId (transactionId)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='支付记录表';

-- =============================================
-- 插入测试数据 (保持外键检查关闭)
-- =============================================

-- 用户数据 (来自 outdoorclub_backend_fixed.sql)
INSERT INTO `user`(`id`,`userAccount`,`userPassword`,`unionId`,`mpOpenId`,`userName`,`userAvatar`,`userProfile`,`userRole`,`createTime`,`updateTime`,`isDelete`) VALUES 
(1935152147047858177,'zhangsan','b03d227f78c0c79334fca76e7b8eb46a',NULL,NULL,'张三',NULL,NULL,'admin','2025-06-18 09:46:39','2025-06-27 14:03:30',0),
(1938481258256347138,'zhangsan1','b03d227f78c0c79334fca76e7b8eb46a',NULL,NULL,'222222222222','',NULL,'user','2025-06-27 14:15:21','2025-06-27 14:16:22',0),
(1938481322349506561,'zhangsan1','b03d227f78c0c79334fca76e7b8eb46a',NULL,NULL,'111','',NULL,'user','2025-06-27 14:15:37','2025-06-27 14:17:12',1),
(1938512849213009922,'lisi','b03d227f78c0c79334fca76e7b8eb46a',NULL,NULL,NULL,NULL,NULL,'user','2025-06-27 16:20:53','2025-06-27 16:20:53',0),
(1938513000694493186,'wangwu','b03d227f78c0c79334fca76e7b8eb46a',NULL,NULL,NULL,NULL,NULL,'user','2025-06-27 16:21:29','2025-06-27 16:21:29',0),
(1938516975548272642,'zhangziyi','b03d227f78c0c79334fca76e7b8eb46a',NULL,NULL,'章子怡',NULL,NULL,'user','2025-06-27 16:37:17','2025-06-27 16:37:17',0),
(1939569854321205250,'wangwang','b03d227f78c0c79334fca76e7b8eb46a',NULL,NULL,'王王',NULL,NULL,'user','2025-06-30 14:21:03','2025-06-30 14:21:03',0),
(2015629289921245185,'13070849125','14c8f4f580cb3653f62466011e59feaa',NULL,NULL,'13070849125',NULL,NULL,'user','2026-01-26 11:34:05','2026-01-26 11:34:05',0);

-- 活动数据 (来自 outdoorclub.sql，转换为驼峰命名和ENUM值)
INSERT INTO activities (name, type, location, description, difficulty, duration, price, image, status, maxParticipants, currentParticipants) VALUES
('阳朔攀岩', 'climbing', '广西桂林', '阳朔是世界著名的攀岩胜地，拥有数百条不同难度的攀岩线路。', 'intermediate', '2天', 498.00, 'ys.PNG', 'published', 50, 0),
('雨崩徒步', 'hiking', '云南迪庆', '被称为"香格里拉最后的秘境"的徒步路线，近距离接触梅里雪山的冰川和瀑布。', 'advanced', '4-5天', 698.00, 'yb.PNG', 'published', 30, 0),
('虎跳峡徒步', 'hiking', '云南丽江', '世界十大经典徒步路线之一，欣赏金沙江的壮丽景色。', 'intermediate', '2-3天', 498.00, 'htx.PNG', 'published', 40, 0),
('四姑娘山二峰', 'mountain', '四川阿坝', '海拔5276米的入门级雪山，适合有一定徒步经验的登山爱好者。', 'expert', '5-6天', 1698.00, 'sgns.PNG', 'published', 20, 0),
('哈巴雪山', 'mountain', '云南香格里拉', '海拔5396米的入门级雪山，攀登路线相对简单。', 'intermediate', '4-5天', 1298.00, 'hbsx.PNG', 'published', 25, 0);

-- 俱乐部数据
INSERT INTO clubs (name, rating, reviewCount, image, founded, experience, guides, description, status) VALUES
('巅峰户外俱乐部', 4.8, 236, 'peak-club-logo.svg', '2014年3月', '10年', '28名专业向导', '巅峰户外俱乐部成立于2014年3月，是一家专注于高山攀登和雪山探险的专业户外机构。', 'active'),
('探索者户外联盟', 4.6, 189, 'explorer-club-logo.svg', '2016年8月', '8年', '22名专业向导', '探索者户外联盟成立于2016年8月，是一家专注于野外生存技能培训和多样化探险活动的专业户外机构。', 'active'),
('勇者户外团队', 4.7, 156, 'brave-club-logo.svg', '2015年5月', '9年', '25名专业向导', '勇者户外团队成立于2015年5月，是一家专注于全季节户外活动和青少年培训的专业户外机构。', 'active');

-- 俱乐部亮点数据
INSERT INTO clubHighlights (clubId, highlightText, sortOrder) VALUES
(1, '10年专业登山经验', 1),
(1, '国家级教练团队', 2),
(1, '进口专业装备', 3),
(1, '5000+成功登山案例', 4),
(1, '安全记录行业领先', 5),
(2, '8年野外探险经验', 1),
(2, '国家级生存教练团队', 2),
(2, '多样化探险活动', 3),
(2, '3000+成功探险案例', 4),
(2, '野外生存技能培训', 5),
(3, '9年户外活动经验', 1),
(3, '国家级攀岩教练团队', 2),
(3, '全季节户外活动', 3),
(3, '4000+成功活动案例', 4),
(3, '青少年训练营专家', 5);

-- 路线数据
INSERT INTO clubRoutes (clubId, name, price, description, difficulty, duration, location, status) VALUES
(1, '四姑娘山二峰', 1698.00, '海拔5276米的入门级雪山，适合有一定徒步经验的登山爱好者。', 'expert', '5-6天', '四川阿坝', 'active'),
(1, '哈巴雪山', 1298.00, '海拔5396米的入门级雪山，位于云南省香格里拉市。', 'intermediate', '4-5天', '云南香格里拉', 'active'),
(1, '玉龙雪山', 898.00, '海拔5596米的雪山，位于云南省丽江市。', 'intermediate', '2-3天', '云南丽江', 'active'),
(1, '虎跳峡徒步', 498.00, '世界十大经典徒步路线之一，位于云南省丽江市。', 'intermediate', '2-3天', '云南丽江', 'active'),
(1, '雨崩徒步', 698.00, '被称为"香格里拉最后的秘境"的徒步路线，位于云南省迪庆州。', 'advanced', '4-5天', '云南迪庆', 'active'),
(2, '雨崩徒步', 698.00, '被称为"香格里拉最后的秘境"的徒步路线，位于云南省迪庆州。', 'advanced', '4-5天', '云南迪庆', 'active'),
(2, '贡嘎西南坡徒步', 898.00, '贡嘎西南坡徒步路线位于四川省甘孜藏族自治州泸定县。', 'extreme', '6-7天', '四川甘孜', 'active'),
(2, '虎跳峡徒步', 498.00, '世界十大经典徒步路线之一，位于云南省丽江市。', 'intermediate', '2-3天', '云南丽江', 'active'),
(2, '喀纳斯徒步', 798.00, '喀纳斯徒步路线位于新疆阿勒泰地区布尔津县北部。', 'intermediate', '3-4天', '新疆阿勒泰', 'active'),
(2, '森林探险', 498.00, '深入原始森林，学习野外生存技能，探索自然奥秘。', 'beginner', '1天', '云南丽江', 'active'),
(3, '阳朔攀岩基地', 498.00, '阳朔攀岩基地位于广西壮族自治区桂林市阳朔县，是世界闻名的攀岩胜地。', 'intermediate', '1-2天', '广西桂林', 'active'),
(3, '白河攀岩场', 398.00, '白河攀岩场位于北京市密云区白河峡谷，是北京周边最著名的攀岩场地。', 'intermediate', '1天', '北京密云', 'active'),
(3, '玉珠峰', 1998.00, '玉珠峰位于青海省格尔木市，是昆仑山脉东段的最高峰，海拔6178米。', 'expert', '10-12天', '青海格尔木', 'active'),
(3, '岗什卡雪山', 1298.00, '岗什卡雪山位于青海省海北藏族自治州门源回族自治县，海拔5254.5米。', 'intermediate', '7-9天', '青海海北', 'active'),
(3, '周末徒步', 298.00, '轻松的周末徒步路线，适合家庭和初学者。', 'beginner', '1天', '北京周边', 'active');

-- 向导数据
INSERT INTO clubGuides (clubId, name, experience, specialties, rating, activities, certifications, status) VALUES
(1, '张伟', '12年登山向导经验，曾带领团队成功攀登珠穆朗玛峰、乞力马扎罗山等世界著名山峰。', '["高山攀登", "雪山救援", "野外生存"]', 5.0, 580, '国家一级登山教练', 'active'),
(1, '李明', '10年专业登山经验，精通各类登山技巧，擅长高海拔攀登和团队协作。', '["高海拔攀登", "团队训练", "安全指导"]', 4.9, 450, '国际登山联盟认证', 'active'),
(1, '王强', '8年雪山攀登经验，专注于四姑娘山和哈巴雪山的攀登路线。', '["雪山攀登", "路线规划", "高海拔适应"]', 4.8, 380, '国家登山协会认证', 'active'),
(1, '刘芳', '7年户外探险经验，擅长徒步路线的规划和指导。', '["徒步指导", "野外生存", "急救医疗"]', 4.9, 320, '国家野外生存教练', 'active'),
(1, '陈刚', '9年登山教练经验，专注于青少年登山培训。', '["青少年培训", "安全指导", "体能训练"]', 4.8, 290, '国家登山一级教练', 'active'),
(2, '王芳', '9年野外生存专家，曾在特种部队服役，精通各类野外生存技能和急救知识。', '["野外生存", "急救医疗", "丛林探险"]', 4.9, 420, '国家野外生存教练', 'active'),
(2, '陈强', '8年探险向导经验，擅长森林探险和山地露营，安全记录零事故。', '["森林探险", "露营指导", "生态保护"]', 4.8, 380, '国际探险协会认证', 'active'),
(2, '李娟', '7年徒步向导经验，专注于虎跳峡和喀纳斯徒步路线。', '["徒步指导", "野外导航", "动植物识别"]', 4.9, 350, '国家登山协会认证', 'active'),
(2, '张磊', '10年野外生存教练经验，专注于青少年野外生存培训。', '["青少年培训", "野外生存", "团队建设"]', 4.8, 310, '国家野外生存一级教练', 'active'),
(2, '赵敏', '6年探险向导经验，擅长峡谷探险和野外摄影。', '["峡谷探险", "野外摄影", "安全指导"]', 4.9, 280, '国际探险协会认证', 'active'),
(3, '刘洋', '11年攀岩教练经验，国家攀岩队退役运动员，多次获得全国攀岩比赛冠军。', '["攀岩教学", "青少年培训", "团队建设"]', 5.0, 520, '国家攀岩一级教练', 'active'),
(3, '赵雪', '9年雪山攀登经验，成功攀登过多座5000米以上雪山，擅长高海拔攀登。', '["雪山攀登", "高海拔适应", "安全指导"]', 4.9, 390, '国际登山向导认证', 'active'),
(3, '孙伟', '8年攀岩教练经验，专注于青少年攀岩培训。', '["青少年培训", "攀岩教学", "体能训练"]', 4.8, 360, '国家攀岩一级教练', 'active'),
(3, '周婷', '7年户外活动向导经验，擅长徒步和露营活动。', '["徒步指导", "露营指导", "团队建设"]', 4.9, 340, '国家登山协会认证', 'active'),
(3, '吴强', '10年户外活动教练经验，专注于企业团建和团队建设。', '["企业团建", "团队建设", "户外拓展"]', 4.8, 320, '国家户外拓展教练', 'active');

-- 课程数据
INSERT INTO courses (name, image, shortDescription, detailedDescription, difficulty, duration, prerequisites, targetAudience, category, price, status, maxParticipants) VALUES
('山地探索课程', 'sd.PNG', '适合初学者的山地探索技能培训，包括地图阅读、指南针使用和基础攀登技术。', '山地探索课程是专为户外运动初学者设计的基础培训课程，旨在帮助学员掌握山地探索的基本技能和安全知识。', 'beginner', '5天', '无需经验，适合所有年龄段', '户外运动初学者、徒步爱好者、自然探索者', '山地运动', 2999.00, 'published', 20),
('山地救援课程', 'sd.PNG', '专业的山地救援技术培训，学习紧急情况下的救援技巧和安全操作规范。', '山地救援课程是专为户外救援人员、向导和资深户外爱好者设计的高级培训课程，旨在教授学员在山地环境中进行紧急救援的专业技能和操作规范。', 'advanced', '7天', '需要具备一定的户外经验和体能', '户外救援人员、向导、资深户外爱好者', '山地运动', 4999.00, 'published', 15),
('山地生存课程', 'sc.PNG', '掌握野外生存技能，包括搭建庇护所、寻找水源、野外烹饪和应对恶劣天气。', '山地生存课程是专为户外爱好者、探险者和野外工作者设计的中级培训课程，旨在教授学员在山地环境中生存的核心技能和应对策略。', 'intermediate', '6天', '需要基本的户外经验', '户外爱好者、探险者、野外工作者', '生存技能', 3999.00, 'published', 20),
('青少年课程', 'qsn.PNG', '专为青少年设计的户外教育课程，培养团队合作能力和环境意识。', '青少年课程是专为12-18岁青少年设计的户外教育课程，旨在通过户外活动培养学员的团队合作能力、领导力、环境意识和自我挑战精神。', 'beginner', '4天', '适合12-18岁青少年', '12-18岁青少年、学校团体、夏令营', '青少年教育', 1999.00, 'published', 30);

-- 评价数据 (使用第一个用户的ID)
INSERT INTO reviews (userId, activityId, clubId, courseId, targetType, rating, content, status) VALUES
(1935152147047858177, 1, NULL, NULL, 'activity', 5, '活动组织得非常好，向导很专业，风景也很美！', 'approved'),
(1935152147047858177, 1, NULL, NULL, 'activity', 4, '第一次参加攀岩活动，非常刺激，教练很有耐心。', 'approved'),
(1935152147047858177, 2, NULL, NULL, 'activity', 5, '雨崩徒步风景绝美，虽然很累但很值得！', 'approved'),
(1935152147047858177, NULL, 1, NULL, 'club', 5, '教练非常专业，讲解细致，第一次登山体验很棒！', 'approved'),
(1935152147047858177, NULL, 1, NULL, 'club', 5, '组织得很好，向导经验丰富，对路线非常熟悉。', 'approved'),
(1935152147047858177, NULL, 1, NULL, 'club', 4, '性价比很高，装备齐全，服务周到。', 'approved'),
(1935152147047858177, NULL, NULL, 1, 'course', 5, '课程内容非常实用，导师很专业。', 'approved'),
(1935152147047858177, NULL, NULL, 1, 'course', 4, '课程安排很合理，理论与实践结合得很好。', 'approved'),
(1935152147047858177, NULL, NULL, 1, 'course', 5, '这是我第一次参加户外培训，体验太棒了！', 'approved');

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;
