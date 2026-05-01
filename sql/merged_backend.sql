/*
SQLyog Community v13.3.1 (64 bit)
MySQL - 8.0.44 : Database - citywalk
*********************************************************************
*/

/*!40101 SET NAMES utf8 */;

/*!40101 SET SQL_MODE=''*/;

/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;
CREATE DATABASE /*!32312 IF NOT EXISTS*/`citywalk` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `citywalk`;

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='帖子收藏';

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='帖子点赞';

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

insert  into `user`(`id`,`userAccount`,`userPassword`,`unionId`,`mpOpenId`,`userName`,`userAvatar`,`userProfile`,`userRole`,`createTime`,`updateTime`,`isDelete`) values 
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
    difficulty ENUM('初级', '中等', '较高', '高', '困难') COMMENT '难度等级',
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
    difficulty ENUM('初级', '中等', '较高', '高', '困难') COMMENT '难度等级',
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
    difficulty ENUM('初级', '中级', '高级') COMMENT '难度等级',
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
-- 7. 用户活动记录表
-- =============================================
CREATE TABLE IF NOT EXISTS userActivities (
    id INT PRIMARY KEY AUTO_INCREMENT COMMENT '记录ID',
    userId BIGINT NOT NULL COMMENT '用户ID',
    activityId BIGINT NOT NULL COMMENT '活动ID',
    clubId BIGINT COMMENT '俱乐部ID',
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
    userId INT NOT NULL COMMENT '用户ID',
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
    userId INT NOT NULL COMMENT '用户ID',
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
    userId INT NOT NULL COMMENT '用户ID',
    activityId INT COMMENT '活动ID',
    courseId INT COMMENT '课程ID',
    clubId INT COMMENT '俱乐部ID',
    rating TINYINT(1) NOT NULL COMMENT '评分（1-5）',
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
    userId INT NOT NULL COMMENT '用户ID',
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
    userId INT NOT NULL COMMENT '用户ID',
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
    INDEX idx_order (orderType, orderId),
    INDEX idx_transactionId (transactionId),
    INDEX idx_status (status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='支付记录表';

-- =============================================
-- 13. 积分记录表
-- =============================================
CREATE TABLE IF NOT EXISTS pointRecords (
    id INT PRIMARY KEY AUTO_INCREMENT COMMENT '记录ID',
    userId INT NOT NULL COMMENT '用户ID',
    type ENUM('recharge', 'consume', 'refund', 'reward') NOT NULL COMMENT '类型',
    amount INT NOT NULL COMMENT '积分数量',
    balanceBefore INT NOT NULL COMMENT '变动前余额',
    balanceAfter INT NOT NULL COMMENT '变动后余额',
    description VARCHAR(200) COMMENT '描述',
    relatedOrderType VARCHAR(50) COMMENT '关联订单类型',
    relatedOrderId INT COMMENT '关联订单ID',
    createTime TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    FOREIGN KEY (userId) REFERENCES user(id) ON DELETE CASCADE,
    INDEX idx_userId (userId),
    INDEX idx_type (type),
    INDEX idx_createdAt (createTime)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='积分记录表';

-- =============================================
-- 14. 客服对话记录表
-- =============================================
CREATE TABLE IF NOT EXISTS customerServiceChats (
    id INT PRIMARY KEY AUTO_INCREMENT COMMENT '对话ID',
    userId INT COMMENT '用户ID（游客可为NULL）',
    clubId INT COMMENT '俱乐部ID',
    sessionId VARCHAR(100) NOT NULL COMMENT '会话ID',
    status ENUM('active', 'closed', 'archived') DEFAULT 'active' COMMENT '状态',
    createTime TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updateTime TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    closedAt TIMESTAMP NULL COMMENT '关闭时间',
    FOREIGN KEY (userId) REFERENCES user(id) ON DELETE SET NULL,
    FOREIGN KEY (clubId) REFERENCES clubs(id) ON DELETE CASCADE,
    INDEX idx_userId (userId),
    INDEX idx_clubId (clubId),
    INDEX idx_sessionId (sessionId),
    INDEX idx_status (status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='客服对话记录表';

-- =============================================
-- 15. 客服消息表
-- =============================================
CREATE TABLE IF NOT EXISTS customerServiceMessages (
    id INT PRIMARY KEY AUTO_INCREMENT COMMENT '消息ID',
    chatId INT NOT NULL COMMENT '对话ID',
    senderType ENUM('user', 'service', 'system') NOT NULL COMMENT '发送者类型',
    senderId INT COMMENT '发送者ID',
    content TEXT NOT NULL COMMENT '消息内容',
    messageType ENUM('text', 'image', 'file', 'quick_reply') DEFAULT 'text' COMMENT '消息类型',
    isRead TINYINT(1) DEFAULT 0 COMMENT '是否已读',
    createTime TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    FOREIGN KEY (chatId) REFERENCES customerServiceChats(id) ON DELETE CASCADE,
    INDEX idx_chatId (chatId),
    INDEX idx_senderType (senderType),
    INDEX idx_createdAt (createTime)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='客服消息表';

-- =============================================
-- 16. 视频新闻表
-- =============================================
CREATE TABLE IF NOT EXISTS videoNews (
    id INT PRIMARY KEY AUTO_INCREMENT COMMENT '新闻ID',
    title VARCHAR(200) NOT NULL COMMENT '标题',
    description TEXT COMMENT '描述',
    coverImage VARCHAR(500) COMMENT '封面图片URL',
    videoUrl VARCHAR(500) COMMENT '视频URL',
    videoType ENUM('upload', 'external') DEFAULT 'upload' COMMENT '视频类型',
    category VARCHAR(50) COMMENT '分类',
    author VARCHAR(50) COMMENT '作者',
    viewCount INT DEFAULT 0 COMMENT '浏览次数',
    likeCount INT DEFAULT 0 COMMENT '点赞次数',
    commentCount INT DEFAULT 0 COMMENT '评论次数',
    status ENUM('draft', 'published', 'archived') DEFAULT 'draft' COMMENT '状态',
    publishDate TIMESTAMP NULL COMMENT '发布时间',
    createTime TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updateTime TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    INDEX idx_category (category),
    INDEX idx_status (status),
    INDEX idx_publishDate (publishDate)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='视频新闻表';

-- =============================================
-- 17. 系统配置表
-- =============================================
CREATE TABLE IF NOT EXISTS systemConfigs (
    id INT PRIMARY KEY AUTO_INCREMENT COMMENT '配置ID',
    configKey VARCHAR(100) UNIQUE NOT NULL COMMENT '配置键',
    configValue TEXT COMMENT '配置值',
    configType ENUM('string', 'number', 'boolean', 'json') DEFAULT 'string' COMMENT '配置类型',
    description VARCHAR(200) COMMENT '描述',
    createTime TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updateTime TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    INDEX idx_configKey (configKey)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='系统配置表';

-- =============================================
-- 18. 活动与俱乐部关联表
-- =============================================
CREATE TABLE IF NOT EXISTS activityClubs (
    id INT PRIMARY KEY AUTO_INCREMENT COMMENT '关联ID',
    activityId INT NOT NULL COMMENT '活动ID',
    clubId INT NOT NULL COMMENT '俱乐部ID',
    price DECIMAL(10,2) COMMENT '俱乐部价格',
    createTime TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    FOREIGN KEY (activityId) REFERENCES activities(id) ON DELETE CASCADE,
    FOREIGN KEY (clubId) REFERENCES clubs(id) ON DELETE CASCADE,
    UNIQUE KEY uk_activity_club (activityId, clubId),
    INDEX idx_activityId (activityId),
    INDEX idx_clubId (clubId)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='活动与俱乐部关联表';

-- =============================================
-- 初始化数据
-- =============================================

-- 插入系统配置
INSERT INTO systemConfigs (configKey, configValue, configType, description) VALUES
('siteName', '户外俱乐部', 'string', '网站名称'),
('siteDescription', '探索自然的奇妙，开启您的户外冒险之旅', 'string', '网站描述'),
('contactEmail', 'contact@outdoorclub.com', 'string', '联系邮箱'),
('contactPhone', '400-888-8888', 'string', '联系电话'),
('pointsRechargeRatio', '1', 'number', '积分充值比例（1元=1积分）'),
('minPointsRecharge', '100', 'number', '最小充值积分'),
('paymentMethods', '["alipay", "wechat", "bank"]', 'json', '支持的支付方式')
ON DUPLICATE KEY UPDATE configValue=configValue;

-- =============================================
-- 创建视图
-- =============================================

-- 用户活动详情视图
CREATE OR REPLACE VIEW v_userActivitiesDetail AS
SELECT
    ua.id,
    ua.userId,
    u.userName,
    ua.activityId,
    a.name AS activityName,
    a.type AS activityType,
    a.location,
    a.difficulty,
    a.duration,
    ua.clubId,
    c.name AS clubName,
    ua.status,
    ua.registrationDate,
    ua.activityDate,
    ua.paymentStatus,
    ua.paymentAmount,
    ua.formData
FROM userActivities ua
LEFT JOIN user u ON ua.userId = u.id
LEFT JOIN activities a ON ua.activityId = a.id
LEFT JOIN clubs c ON ua.clubId = c.id;

-- 用户课程详情视图
CREATE OR REPLACE VIEW v_userCoursesDetail AS
SELECT
    uc.id,
    uc.userId,
    u.userName,
    uc.courseId,
    co.name AS courseName,
    co.category,
    co.difficulty,
    co.duration,
    co.price,
    uc.status,
    uc.registrationDate,
    uc.startDate,
    uc.endDate,
    uc.paymentStatus,
    uc.paymentAmount,
    uc.progress,
    uc.formData
FROM userCourses uc
LEFT JOIN user u ON uc.userId = u.id
LEFT JOIN courses co ON uc.courseId = co.id;

-- 俱乐部统计视图
CREATE OR REPLACE VIEW v_clubStatistics AS
SELECT
    c.id,
    c.name,
    c.rating,
    c.reviewCount,
    COUNT(DISTINCT cr.id) AS routeCount,
    COUNT(DISTINCT cg.id) AS guideCount,
    COUNT(DISTINCT ua.id) AS activityCount,
    COUNT(DISTINCT r.id) AS reviewCount
FROM clubs c
LEFT JOIN clubRoutes cr ON c.id = cr.clubId AND cr.status = 'active'
LEFT JOIN clubGuides cg ON c.id = cg.clubId AND cg.status = 'active'
LEFT JOIN userActivities ua ON c.id = ua.clubId
LEFT JOIN reviews r ON c.id = r.clubId AND r.status = 'approved'
WHERE c.status = 'active'
GROUP BY c.id;

-- =============================================
-- 创建存储过程
-- =============================================

DELIMITER //

-- 更新用户积分存储过程
CREATE PROCEDURE sp_updateUserPoints(
    IN p_userId INT,
    IN p_amount INT,
    IN p_type VARCHAR(20),
    IN p_description VARCHAR(200),
    IN p_relatedOrderType VARCHAR(50),
    IN p_relatedOrderId INT
)
BEGIN
    DECLARE v_balanceBefore INT;
    DECLARE v_balanceAfter INT;
    
    -- 获取当前余额
    SELECT points INTO v_balanceBefore FROM user WHERE id = p_userId;
    
    -- 计算新余额
    IF p_type IN ('recharge', 'reward', 'refund') THEN
        SET v_balanceAfter = v_balanceBefore + p_amount;
    ELSEIF p_type = 'consume' THEN
        SET v_balanceAfter = v_balanceBefore - p_amount;
    END IF;
    
    -- 更新用户积分
    UPDATE user SET points = v_balanceAfter WHERE id = p_userId;
    
    -- 插入积分记录
    INSERT INTO pointRecords (
        userId, type, amount, balanceBefore, balanceAfter,
        description, relatedOrderType, relatedOrderId
    ) VALUES (
        p_userId, p_type, p_amount, v_balanceBefore, v_balanceAfter,
        p_description, p_relatedOrderType, p_relatedOrderId
    );
    
    SELECT v_balanceAfter AS newBalance;
END //

-- 更新俱乐部评分存储过程
CREATE PROCEDURE sp_updateClubRating(
    IN p_clubId INT
)
BEGIN
    UPDATE clubs c
    SET
        rating = (SELECT AVG(rating) FROM reviews WHERE clubId = p_clubId AND status = 'approved'),
        reviewCount = (SELECT COUNT(*) FROM reviews WHERE clubId = p_clubId AND status = 'approved')
    WHERE c.id = p_clubId;
END //

DELIMITER ;

-- =============================================
-- 创建触发器
-- =============================================

DELIMITER //

-- 用户活动插入后更新活动参与人数
CREATE TRIGGER tr_userActivitiesInsert
AFTER INSERT ON userActivities
FOR EACH ROW
BEGIN
    IF NEW.status IN ('confirmed', 'in_progress', 'completed') THEN
        UPDATE activities
        SET currentParticipants = currentParticipants + 1
        WHERE id = NEW.activityId;
    END IF;
END //

-- 用户课程插入后更新课程参与人数
CREATE TRIGGER tr_userCoursesInsert
AFTER INSERT ON userCourses
FOR EACH ROW
BEGIN
    IF NEW.status IN ('confirmed', 'learning', 'completed') THEN
        UPDATE courses
        SET currentParticipants = currentParticipants + 1
        WHERE id = NEW.courseId;
    END IF;
END //

-- 评价插入后更新俱乐部评分
CREATE TRIGGER tr_reviewsInsert
AFTER INSERT ON reviews
FOR EACH ROW
BEGIN
    IF NEW.clubId IS NOT NULL AND NEW.status = 'approved' THEN
        CALL sp_updateClubRating(NEW.clubId);
    END IF;
END //

DELIMITER ;

-- =============================================
-- 数据库初始化完成
-- =============================================

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;