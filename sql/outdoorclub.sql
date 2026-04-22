-- 创建数据库
CREATE DATABASE IF NOT EXISTS outdoorclub DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE outdoorclub;

-- 活动表
CREATE TABLE IF NOT EXISTS activities (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255) NOT NULL,
    description TEXT,
    difficulty VARCHAR(50),
    duration VARCHAR(50),
    price DECIMAL(10, 2),
    image VARCHAR(255),
    create_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    update_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- 俱乐部表
CREATE TABLE IF NOT EXISTS clubs (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL,
    rating DECIMAL(3, 1),
    review_count INT,
    image VARCHAR(255),
    founded VARCHAR(50),
    experience VARCHAR(50),
    guides VARCHAR(255),
    description TEXT,
    create_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    update_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- 俱乐部亮点表
CREATE TABLE IF NOT EXISTS club_highlights (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    club_id BIGINT NOT NULL,
    content VARCHAR(255) NOT NULL,
    FOREIGN KEY (club_id) REFERENCES clubs(id) ON DELETE CASCADE
);

-- 路线表
CREATE TABLE IF NOT EXISTS routes (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    club_id BIGINT,
    name VARCHAR(255) NOT NULL,
    price DECIMAL(10, 2),
    description TEXT,
    difficulty VARCHAR(50),
    duration VARCHAR(50),
    location VARCHAR(255),
    FOREIGN KEY (club_id) REFERENCES clubs(id) ON DELETE CASCADE
);

-- 向导表
CREATE TABLE IF NOT EXISTS guides (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    club_id BIGINT NOT NULL,
    name VARCHAR(50) NOT NULL,
    experience TEXT,
    specialties VARCHAR(255),
    rating DECIMAL(3, 1),
    activities INT,
    certifications VARCHAR(255),
    FOREIGN KEY (club_id) REFERENCES clubs(id) ON DELETE CASCADE
);

-- 课程表
CREATE TABLE IF NOT EXISTS courses (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL,
    image VARCHAR(255),
    short_description VARCHAR(500),
    difficulty VARCHAR(50),
    duration VARCHAR(50),
    prerequisites VARCHAR(255),
    target_audience VARCHAR(255),
    category VARCHAR(100),
    price DECIMAL(10, 2),
    detailed_description TEXT,
    create_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    update_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- 评论表
CREATE TABLE IF NOT EXISTS reviews (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    target_id BIGINT NOT NULL,
    target_type VARCHAR(50) NOT NULL, -- activity, club, course
    user VARCHAR(100) NOT NULL,
    content TEXT NOT NULL,
    rating INT NOT NULL,
    date VARCHAR(20),
    create_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 用户表
CREATE TABLE IF NOT EXISTS users (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) NOT NULL,
    password VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    phone VARCHAR(20),
    create_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    update_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- 插入测试数据
-- 活动数据
INSERT INTO activities (name, location, description, difficulty, duration, price, image) VALUES
('阳朔攀岩', '广西桂林', '阳朔是世界著名的攀岩胜地，拥有数百条不同难度的攀岩线路。', '中级', '2天', 498.00, 'ys.PNG'),
('雨崩徒步', '云南迪庆', '被称为"香格里拉最后的秘境"的徒步路线，近距离接触梅里雪山的冰川和瀑布。', '较高', '4-5天', 698.00, 'yb.PNG'),
('虎跳峡徒步', '云南丽江', '世界十大经典徒步路线之一，欣赏金沙江的壮丽景色。', '中等', '2-3天', 498.00, 'htx.PNG'),
('四姑娘山二峰', '四川阿坝', '海拔5276米的入门级雪山，适合有一定徒步经验的登山爱好者。', '困难', '5-6天', 1698.00, 'sgns.PNG'),
('哈巴雪山', '云南香格里拉', '海拔5396米的入门级雪山，攀登路线相对简单。', '中等', '4-5天', 1298.00, 'hbsx.PNG');

-- 俱乐部数据
INSERT INTO clubs (name, rating, review_count, image, founded, experience, guides, description) VALUES
('巅峰户外俱乐部', 4.8, 236, 'peak-club-logo.svg', '2014年3月', '10年', '28名专业向导', '巅峰户外俱乐部成立于2014年3月，是一家专注于高山攀登和雪山探险的专业户外机构。'),
('探索者户外联盟', 4.6, 189, 'explorer-club-logo.svg', '2016年8月', '8年', '22名专业向导', '探索者户外联盟成立于2016年8月，是一家专注于野外生存技能培训和多样化探险活动的专业户外机构。'),
('勇者户外团队', 4.7, 156, 'brave-club-logo.svg', '2015年5月', '9年', '25名专业向导', '勇者户外团队成立于2015年5月，是一家专注于全季节户外活动和青少年培训的专业户外机构。');

-- 俱乐部亮点数据
INSERT INTO club_highlights (club_id, content) VALUES
(1, '10年专业登山经验'),
(1, '国家级教练团队'),
(1, '进口专业装备'),
(1, '5000+成功登山案例'),
(1, '安全记录行业领先'),
(2, '8年野外探险经验'),
(2, '国家级生存教练团队'),
(2, '多样化探险活动'),
(2, '3000+成功探险案例'),
(2, '野外生存技能培训'),
(3, '9年户外活动经验'),
(3, '国家级攀岩教练团队'),
(3, '全季节户外活动'),
(3, '4000+成功活动案例'),
(3, '青少年训练营专家');

-- 路线数据
INSERT INTO routes (club_id, name, price, description, difficulty, duration, location) VALUES
(1, '四姑娘山二峰', 1698.00, '海拔5276米的入门级雪山，适合有一定徒步经验的登山爱好者。', '困难', '5-6天', '四川阿坝'),
(1, '哈巴雪山', 1298.00, '海拔5396米的入门级雪山，位于云南省香格里拉市。', '中等', '4-5天', '云南香格里拉'),
(1, '玉龙雪山', 898.00, '海拔5596米的雪山，位于云南省丽江市。', '中等', '2-3天', '云南丽江'),
(1, '虎跳峡徒步', 498.00, '世界十大经典徒步路线之一，位于云南省丽江市。', '中等', '2-3天', '云南丽江'),
(1, '雨崩徒步', 698.00, '被称为"香格里拉最后的秘境"的徒步路线，位于云南省迪庆州。', '较高', '4-5天', '云南迪庆'),
(2, '雨崩徒步', 698.00, '被称为"香格里拉最后的秘境"的徒步路线，位于云南省迪庆州。', '较高', '4-5天', '云南迪庆'),
(2, '贡嘎西南坡徒步', 898.00, '贡嘎西南坡徒步路线位于四川省甘孜藏族自治州泸定县。', '高', '6-7天', '四川甘孜'),
(2, '虎跳峡徒步', 498.00, '世界十大经典徒步路线之一，位于云南省丽江市。', '中等', '2-3天', '云南丽江'),
(2, '喀纳斯徒步', 798.00, '喀纳斯徒步路线位于新疆阿勒泰地区布尔津县北部。', '中等', '3-4天', '新疆阿勒泰'),
(2, '森林探险', 498.00, '深入原始森林，学习野外生存技能，探索自然奥秘。', '简单', '1天', '云南丽江'),
(3, '阳朔攀岩基地', 498.00, '阳朔攀岩基地位于广西壮族自治区桂林市阳朔县，是世界闻名的攀岩胜地。', '初级到高级', '1-2天', '广西桂林'),
(3, '白河攀岩场', 398.00, '白河攀岩场位于北京市密云区白河峡谷，是北京周边最著名的攀岩场地。', '初级到中级', '1天', '北京密云'),
(3, '玉珠峰', 1998.00, '玉珠峰位于青海省格尔木市，是昆仑山脉东段的最高峰，海拔6178米。', '困难', '10-12天', '青海格尔木'),
(3, '岗什卡雪山', 1298.00, '岗什卡雪山位于青海省海北藏族自治州门源回族自治县，海拔5254.5米。', '中等', '7-9天', '青海海北'),
(3, '周末徒步', 298.00, '轻松的周末徒步路线，适合家庭和初学者。', '简单', '1天', '北京周边');

-- 向导数据
INSERT INTO guides (club_id, name, experience, specialties, rating, activities, certifications) VALUES
(1, '张伟', '12年登山向导经验，曾带领团队成功攀登珠穆朗玛峰、乞力马扎罗山等世界著名山峰。', '高山攀登,雪山救援,野外生存', 5.0, 580, '国家一级登山教练'),
(1, '李明', '10年专业登山经验，精通各类登山技巧，擅长高海拔攀登和团队协作。', '高海拔攀登,团队训练,安全指导', 4.9, 450, '国际登山联盟认证'),
(1, '王强', '8年雪山攀登经验，专注于四姑娘山和哈巴雪山的攀登路线。', '雪山攀登,路线规划,高海拔适应', 4.8, 380, '国家登山协会认证'),
(1, '刘芳', '7年户外探险经验，擅长徒步路线的规划和指导。', '徒步指导,野外生存,急救医疗', 4.9, 320, '国家野外生存教练'),
(1, '陈刚', '9年登山教练经验，专注于青少年登山培训。', '青少年培训,安全指导,体能训练', 4.8, 290, '国家登山一级教练'),
(2, '王芳', '9年野外生存专家，曾在特种部队服役，精通各类野外生存技能和急救知识。', '野外生存,急救医疗,丛林探险', 4.9, 420, '国家野外生存教练'),
(2, '陈强', '8年探险向导经验，擅长森林探险和山地露营，安全记录零事故。', '森林探险,露营指导,生态保护', 4.8, 380, '国际探险协会认证'),
(2, '李娟', '7年徒步向导经验，专注于虎跳峡和喀纳斯徒步路线。', '徒步指导,野外导航,动植物识别', 4.9, 350, '国家登山协会认证'),
(2, '张磊', '10年野外生存教练经验，专注于青少年野外生存培训。', '青少年培训,野外生存,团队建设', 4.8, 310, '国家野外生存一级教练'),
(2, '赵敏', '6年探险向导经验，擅长峡谷探险和野外摄影。', '峡谷探险,野外摄影,安全指导', 4.9, 280, '国际探险协会认证'),
(3, '刘洋', '11年攀岩教练经验，国家攀岩队退役运动员，多次获得全国攀岩比赛冠军。', '攀岩教学,青少年培训,团队建设', 5.0, 520, '国家攀岩一级教练'),
(3, '赵雪', '9年雪山攀登经验，成功攀登过多座5000米以上雪山，擅长高海拔攀登。', '雪山攀登,高海拔适应,安全指导', 4.9, 390, '国际登山向导认证'),
(3, '孙伟', '8年攀岩教练经验，专注于青少年攀岩培训。', '青少年培训,攀岩教学,体能训练', 4.8, 360, '国家攀岩一级教练'),
(3, '周婷', '7年户外活动向导经验，擅长徒步和露营活动。', '徒步指导,露营指导,团队建设', 4.9, 340, '国家登山协会认证'),
(3, '吴强', '10年户外活动教练经验，专注于企业团建和团队建设。', '企业团建,团队建设,户外拓展', 4.8, 320, '国家户外拓展教练');

-- 课程数据
INSERT INTO courses (name, image, short_description, difficulty, duration, prerequisites, target_audience, category, price, detailed_description) VALUES
('山地探索课程', 'sd.PNG', '适合初学者的山地探索技能培训，包括地图阅读、指南针使用和基础攀登技术。', '初级', '5天', '无需经验，适合所有年龄段', '户外运动初学者、徒步爱好者、自然探索者', '山地运动', 2999.00, '山地探索课程是专为户外运动初学者设计的基础培训课程，旨在帮助学员掌握山地探索的基本技能和安全知识。'),
('山地救援课程', 'sd.PNG', '专业的山地救援技术培训，学习紧急情况下的救援技巧和安全操作规范。', '高级', '7天', '需要具备一定的户外经验和体能', '户外救援人员、向导、资深户外爱好者', '山地运动', 4999.00, '山地救援课程是专为户外救援人员、向导和资深户外爱好者设计的高级培训课程，旨在教授学员在山地环境中进行紧急救援的专业技能和操作规范。'),
('山地生存课程', 'sc.PNG', '掌握野外生存技能，包括搭建庇护所、寻找水源、野外烹饪和应对恶劣天气。', '中级', '6天', '需要基本的户外经验', '户外爱好者、探险者、野外工作者', '生存技能', 3999.00, '山地生存课程是专为户外爱好者、探险者和野外工作者设计的中级培训课程，旨在教授学员在山地环境中生存的核心技能和应对策略。'),
('青少年课程', 'qsn.PNG', '专为青少年设计的户外教育课程，培养团队合作能力和环境意识。', '初级', '4天', '适合12-18岁青少年', '12-18岁青少年、学校团体、夏令营', '青少年教育', 1999.00, '青少年课程是专为12-18岁青少年设计的户外教育课程，旨在通过户外活动培养学员的团队合作能力、领导力、环境意识和自我挑战精神。');

-- 评论数据
INSERT INTO reviews (target_id, target_type, user, content, rating, date) VALUES
(1, 'activity', '张先生', '活动组织得非常好，向导很专业，风景也很美！', 5, '2024-11-20'),
(1, 'activity', '李女士', '第一次参加攀岩活动，非常刺激，教练很有耐心。', 4, '2024-10-15'),
(2, 'activity', '王先生', '雨崩徒步风景绝美，虽然很累但很值得！', 5, '2024-09-28'),
(1, 'club', '张先生', '教练非常专业，讲解细致，第一次登山体验很棒！', 5, '2024-11-20'),
(1, 'club', '李女士', '组织得很好，向导经验丰富，对路线非常熟悉。', 5, '2024-10-15'),
(1, 'club', '王先生', '性价比很高，装备齐全，服务周到。', 4, '2024-09-28'),
(1, 'course', '户外新手小张', '课程内容非常实用，导师很专业。', 5, '2024-11-20'),
(1, 'course', '徒步爱好者', '课程安排很合理，理论与实践结合得很好。', 4, '2024-10-25'),
(1, 'course', '自然探索者', '这是我第一次参加户外培训，体验太棒了！', 5, '2024-09-30');

-- 用户数据
INSERT INTO users (username, password, email, phone) VALUES
('admin', '123456', 'admin@outdoorclub.com', '13800138000'),
('user1', '123456', 'user1@outdoorclub.com', '13900139000'),
('user2', '123456', 'user2@outdoorclub.com', '13700137000');
