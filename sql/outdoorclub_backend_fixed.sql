/*
SQLyog Community v13.3.1 (64 bit)
MySQL - 8.0.44 : Database - citywalk
*********************************************************************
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
DROP TABLE IF EXISTS post_thumb;
DROP TABLE IF EXISTS post_favour;
DROP TABLE IF EXISTS post;
DROP TABLE IF EXISTS `user`;

/*Table structure for table `post` */

DROP TABLE IF EXISTS `post`;

CREATE TABLE `post` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT 'id',
  `title` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '标题',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci COMMENT '内容',
  `tags` varchar(1024) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '标签列表（json 数组）',
  `thumbNum` int NOT NULL DEFAULT '0' COMMENT '点赞数',
  `favourNum` int NOT NULL DEFAULT '0' COMMENT '收藏数',
  `userId` bigint NOT NULL COMMENT '创建用户 id',
  `createTime` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updateTime` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `isDelete` tinyint NOT NULL DEFAULT '0' COMMENT '是否删除',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_userId` (`userId`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='帖子';

/*Data for the table `post` */

/*Table structure for table `post_favour` */

DROP TABLE IF EXISTS `post_favour`;

CREATE TABLE `post_favour` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT 'id',
  `postId` bigint NOT NULL COMMENT '帖子 id',
  `userId` bigint NOT NULL COMMENT '创建用户 id',
  `createTime` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updateTime` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_postId` (`postId`) USING BTREE,
  KEY `idx_userId` (`userId`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='帖子收藏';

/*Data for the table `post_favour` */

/*Table structure for table `post_thumb` */

DROP TABLE IF EXISTS `post_thumb`;

CREATE TABLE `post_thumb` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT 'id',
  `postId` bigint NOT NULL COMMENT '帖子 id',
  `userId` bigint NOT NULL COMMENT '创建用户 id',
  `createTime` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updateTime` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_postId` (`postId`) USING BTREE,
  KEY `idx_userId` (`userId`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='帖子点赞';

/*Table structure for table `user` */

DROP TABLE IF EXISTS `user`;

CREATE TABLE `user` (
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

/*Data for the table `user` */

INSERT INTO `user`(`id`,`userAccount`,`userPassword`,`unionId`,`mpOpenId`,`userName`,`userAvatar`,`userProfile`,`userRole`,`createTime`,`updateTime`,`isDelete`) VALUES 
(1935152147047858177,'zhangsan','b03d227f78c0c79334fca76e7b8eb46a',NULL,NULL,'张三',NULL,NULL,'admin','2025-06-18 09:46:39','2025-06-27 14:03:30',0),
(1938481258256347138,'zhangsan1','b03d227f78c0c79334fca76e7b8eb46a',NULL,NULL,'222222222222','',NULL,'user','2025-06-27 14:15:21','2025-06-27 14:16:22',0),
(1938481322349506561,'zhangsan1','b03d227f78c0c79334fca76e7b8eb46a',NULL,NULL,'111','',NULL,'user','2025-06-27 14:15:37','2025-06-27 14:17:12',1),
(1938512849213009922,'lisi','b03d227f78c0c79334fca76e7b8eb46a',NULL,NULL,NULL,NULL,NULL,'user','2025-06-27 16:20:53','2025-06-27 16:20:53',0),
(1938513000694493186,'wangwu','b03d227f78c0c79334fca76e7b8eb46a',NULL,NULL,NULL,NULL,NULL,'user','2025-06-27 16:21:29','2025-06-27 16:21:29',0),
(1938516975548272642,'zhangziyi','b03d227f78c0c79334fca76e7b8eb46a',NULL,NULL,'章子怡',NULL,NULL,'user','2025-06-27 16:37:17','2025-06-27 16:37:17',0),
(1939569854321205250,'wangwang','b03d227f78c0c79334fca76e7b8eb46a',NULL,NULL,'王王',NULL,NULL,'user','2025-06-30 14:21:03','2025-06-30 14:21:03',0),
(2015629289921245185,'13070849125','14c8f4f580cb3653f62466011e59feaa',NULL,NULL,'13070849125',NULL,NULL,'user','2026-01-26 11:34:05','2026-01-26 11:34:05',0);

-- =============================================
-- 户外俱乐部网站数据库设计
-- Database: citywalk
-- Version: 1.0
-- Created: 2024
-- =============================================

-- =============================================
-- 1. 活动表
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
-- 2. 俱乐部表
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
-- 3. 俱乐部路线表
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
-- 4. 俱乐部优势表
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
-- 5. 俱乐部向导表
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
-- 6. 课程表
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
-- 7. 用户活动记录表（修复：统一使用INT类型）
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
-- 8. 用户课程记录表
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
-- 9. 证书表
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
-- 10. 评价表
-- =============================================
CREATE TABLE IF NOT EXISTS reviews (
    id INT PRIMARY KEY AUTO_INCREMENT COMMENT '评价ID',
    userId BIGINT NOT NULL COMMENT '用户ID',
    activityId INT COMMENT '活动ID',
    courseId INT COMMENT '课程ID',
    clubId INT COMMENT '俱乐部ID',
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
-- 11. AI推荐记录表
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
-- 12. 支付记录表
-- =============================================
CREATE TABLE IF NOT EXISTS payments (
    id INT PRIMARY KEY AUTO_INCREMENT COMMENT '支付ID',
    userId BIGINT NOT NULL COMMENT '用户ID',
    orderType ENUM('activity', 'course', 'points') NOT NULL COMMENT '订单类型',
    orderId INT NOT NULL COMMENT '订单ID',
    amount DECIMAL(10,2) NOT NULL COMMENT '支付金额',
    paymentMethod ENUM('alipay', 'wechat', 'bank', 'points') NOT NULL COMMENT '支付方式',
    transactionId VARCHAR(100) COMMENT '交易流水号',
    status ENUM('pending', 'success', 'failed', 'refunded') DEFAULT 'pending' COMMENT '支付状态',
    paidAt TIMESTAMP NULL COMMENT '支付时间',
    refundedAt TIMESTAMP NULL COMMENT '退款时间',
    createTime TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    FOREIGN KEY (userId) REFERENCES user(id) ON DELETE CASCADE,
    INDEX idx_userId (userId),
    INDEX idx_orderType (orderType),
    INDEX idx_status (status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='支付记录表';

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- 恢复外键检查
SET FOREIGN_KEY_CHECKS = 1;
