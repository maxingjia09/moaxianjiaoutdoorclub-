/*
户外俱乐部网站数据库 - 简化版
用于排查导入错误
*/

SET FOREIGN_KEY_CHECKS = 0;

-- 删除已存在的表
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

-- 用户表
CREATE TABLE IF NOT EXISTS `user` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `userAccount` varchar(256) NOT NULL COMMENT '账号',
  `userPassword` varchar(512) NOT NULL COMMENT '密码',
  `userName` varchar(256) DEFAULT NULL COMMENT '用户昵称',
  `userAvatar` varchar(1024) DEFAULT NULL COMMENT '用户头像',
  `userRole` varchar(256) NOT NULL DEFAULT 'user' COMMENT '用户角色',
  `createTime` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updateTime` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `isDelete` tinyint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户';

-- 活动表
CREATE TABLE IF NOT EXISTS activities (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    type ENUM('hiking', 'climbing', 'cycling', 'camping', 'mountain') NOT NULL,
    location VARCHAR(200) NOT NULL,
    description TEXT,
    difficulty ENUM('beginner', 'intermediate', 'advanced', 'expert', 'extreme'),
    duration VARCHAR(50),
    image VARCHAR(500),
    price DECIMAL(10, 2),
    maxParticipants INT,
    currentParticipants INT DEFAULT 0,
    status ENUM('draft', 'published', 'closed', 'cancelled') DEFAULT 'draft',
    createTime TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updateTime TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='活动表';

-- 俱乐部表
CREATE TABLE IF NOT EXISTS clubs (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    logo VARCHAR(500),
    image VARCHAR(500),
    rating DECIMAL(3,2) DEFAULT 0.00,
    reviewCount INT DEFAULT 0,
    founded VARCHAR(50),
    experience VARCHAR(50),
    guides VARCHAR(100),
    description TEXT,
    status ENUM('active', 'inactive') DEFAULT 'active',
    createTime TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updateTime TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='俱乐部表';

-- 俱乐部路线表
CREATE TABLE IF NOT EXISTS clubRoutes (
    id INT PRIMARY KEY AUTO_INCREMENT,
    clubId INT NOT NULL,
    name VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    description TEXT,
    difficulty ENUM('beginner', 'intermediate', 'advanced', 'expert', 'extreme'),
    duration VARCHAR(50),
    location VARCHAR(200),
    status ENUM('active', 'inactive') DEFAULT 'active',
    createTime TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (clubId) REFERENCES clubs(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='俱乐部路线表';

-- 俱乐部优势表
CREATE TABLE IF NOT EXISTS clubHighlights (
    id INT PRIMARY KEY AUTO_INCREMENT,
    clubId INT NOT NULL,
    highlightText VARCHAR(200) NOT NULL,
    sortOrder INT DEFAULT 0,
    createTime TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (clubId) REFERENCES clubs(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='俱乐部优势表';

-- 俱乐部向导表
CREATE TABLE IF NOT EXISTS clubGuides (
    id INT PRIMARY KEY AUTO_INCREMENT,
    clubId INT NOT NULL,
    name VARCHAR(50) NOT NULL,
    experience TEXT,
    specialties VARCHAR(500),
    rating DECIMAL(3,2) DEFAULT 0.00,
    activities INT DEFAULT 0,
    certifications VARCHAR(200),
    status ENUM('active', 'inactive') DEFAULT 'active',
    createTime TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (clubId) REFERENCES clubs(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='俱乐部向导表';

-- 课程表
CREATE TABLE IF NOT EXISTS courses (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    image VARCHAR(500),
    shortDescription VARCHAR(500),
    detailedDescription TEXT,
    difficulty ENUM('beginner', 'intermediate', 'advanced'),
    duration VARCHAR(50),
    category VARCHAR(50),
    price DECIMAL(10,2) NOT NULL,
    status ENUM('draft', 'published', 'closed', 'cancelled') DEFAULT 'draft',
    createTime TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='课程表';

-- 评价表
CREATE TABLE IF NOT EXISTS reviews (
    id INT PRIMARY KEY AUTO_INCREMENT,
    userId BIGINT NOT NULL,
    activityId INT,
    clubId INT,
    courseId INT,
    targetType VARCHAR(50),
    rating TINYINT NOT NULL,
    content TEXT,
    status ENUM('pending', 'approved', 'rejected') DEFAULT 'pending',
    createTime TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (userId) REFERENCES user(id) ON DELETE CASCADE,
    FOREIGN KEY (activityId) REFERENCES activities(id) ON DELETE CASCADE,
    FOREIGN KEY (clubId) REFERENCES clubs(id) ON DELETE CASCADE,
    FOREIGN KEY (courseId) REFERENCES courses(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='评价表';

-- 用户活动记录表
CREATE TABLE IF NOT EXISTS userActivities (
    id INT PRIMARY KEY AUTO_INCREMENT,
    userId BIGINT NOT NULL,
    activityId INT NOT NULL,
    status ENUM('pending', 'confirmed', 'completed', 'cancelled') DEFAULT 'pending',
    paymentStatus ENUM('unpaid', 'paid', 'refunded') DEFAULT 'unpaid',
    createTime TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (userId) REFERENCES user(id) ON DELETE CASCADE,
    FOREIGN KEY (activityId) REFERENCES activities(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户活动记录表';

-- 用户课程记录表
CREATE TABLE IF NOT EXISTS userCourses (
    id INT PRIMARY KEY AUTO_INCREMENT,
    userId BIGINT NOT NULL,
    courseId INT NOT NULL,
    status ENUM('pending', 'confirmed', 'learning', 'completed', 'cancelled') DEFAULT 'pending',
    progress INT DEFAULT 0,
    createTime TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (userId) REFERENCES user(id) ON DELETE CASCADE,
    FOREIGN KEY (courseId) REFERENCES courses(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户课程记录表';

-- 证书表
CREATE TABLE IF NOT EXISTS certificates (
    id INT PRIMARY KEY AUTO_INCREMENT,
    userId BIGINT NOT NULL,
    courseId INT NOT NULL,
    certificateNumber VARCHAR(100) UNIQUE NOT NULL,
    issueDate TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status ENUM('active', 'expired', 'revoked') DEFAULT 'active',
    FOREIGN KEY (userId) REFERENCES user(id) ON DELETE CASCADE,
    FOREIGN KEY (courseId) REFERENCES courses(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='证书表';

-- 支付记录表
CREATE TABLE IF NOT EXISTS payments (
    id INT PRIMARY KEY AUTO_INCREMENT,
    userId BIGINT NOT NULL,
    orderType ENUM('activity', 'course') NOT NULL,
    orderId INT NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    paymentStatus ENUM('pending', 'success', 'failed', 'refunded') DEFAULT 'pending',
    createTime TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (userId) REFERENCES user(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='支付记录表';

-- 插入测试数据
INSERT INTO `user`(`id`,`userAccount`,`userPassword`,`userName`,`userRole`,`createTime`,`updateTime`,`isDelete`) VALUES 
(1,'zhangsan','b03d227f78c0c79334fca76e7b8eb46a','张三','admin','2025-06-18 09:46:39','2025-06-27 14:03:30',0),
(2,'zhangsan1','b03d227f78c0c79334fca76e7b8eb46a','222222222222','user','2025-06-27 14:15:21','2025-06-27 14:16:22',0),
(3,'lisi','b03d227f78c0c79334fca76e7b8eb46a',NULL,'user','2025-06-27 16:20:53','2025-06-27 16:20:53',0);

INSERT INTO activities (name, type, location, description, difficulty, duration, price, image, status, maxParticipants) VALUES
('阳朔攀岩', 'climbing', '广西桂林', '阳朔是世界著名的攀岩胜地', 'intermediate', '2天', 498.00, 'ys.PNG', 'published', 50),
('雨崩徒步', 'hiking', '云南迪庆', '被称为香格里拉的秘境徒步路线', 'advanced', '4-5天', 698.00, 'yb.PNG', 'published', 30),
('虎跳峡徒步', 'hiking', '云南丽江', '世界十大经典徒步路线之一', 'intermediate', '2-3天', 498.00, 'htx.PNG', 'published', 40);

INSERT INTO clubs (name, rating, reviewCount, image, founded, experience, guides, description, status) VALUES
('巅峰户外俱乐部', 4.8, 236, 'peak-club-logo.svg', '2014年3月', '10年', '28名专业向导', '专注于高山攀登和雪山探险的专业户外机构', 'active'),
('探索者户外联盟', 4.6, 189, 'explorer-club-logo.svg', '2016年8月', '8年', '22名专业向导', '专注于野外生存技能培训和多样化探险活动', 'active'),
('勇者户外团队', 4.7, 156, 'brave-club-logo.svg', '2015年5月', '9年', '25名专业向导', '专注于全季节户外活动和青少年培训', 'active');

INSERT INTO clubHighlights (clubId, highlightText, sortOrder) VALUES
(1, '10年专业登山经验', 1),
(1, '国家级教练团队', 2),
(2, '8年野外探险经验', 1),
(2, '多样化探险活动', 2);

INSERT INTO clubRoutes (clubId, name, price, description, difficulty, duration, location, status) VALUES
(1, '四姑娘山二峰', 1698.00, '海拔5276米的入门级雪山', 'expert', '5-6天', '四川阿坝', 'active'),
(1, '哈巴雪山', 1298.00, '海拔5396米的入门级雪山', 'intermediate', '4-5天', '云南香格里拉', 'active'),
(2, '雨崩徒步', 698.00, '香格里拉的秘境徒步路线', 'advanced', '4-5天', '云南迪庆', 'active');

INSERT INTO clubGuides (clubId, name, experience, specialties, rating, activities, certifications, status) VALUES
(1, '张伟', '12年登山向导经验', '高山攀登,雪山救援,野外生存', 5.0, 580, '国家一级登山教练', 'active'),
(1, '李明', '10年专业登山经验', '高海拔攀登,团队训练,安全指导', 4.9, 450, '国际登山联盟认证', 'active'),
(2, '王芳', '9年野外生存专家', '野外生存,急救医疗,丛林探险', 4.9, 420, '国家野外生存教练', 'active');

INSERT INTO courses (name, image, shortDescription, detailedDescription, difficulty, duration, category, price, status) VALUES
('山地探索课程', 'sd.PNG', '适合初学者的山地探索技能培训', '专为户外运动初学者设计的基础培训课程', 'beginner', '5天', '山地运动', 2999.00, 'published'),
('山地救援课程', 'sd.PNG', '专业的山地救援技术培训', '专为户外救援人员设计的高级培训课程', 'advanced', '7天', '山地运动', 4999.00, 'published'),
('青少年课程', 'qsn.PNG', '专为青少年设计的户外教育课程', '培养团队合作能力和环境意识', 'beginner', '4天', '青少年教育', 1999.00, 'published');

SET FOREIGN_KEY_CHECKS = 1;
