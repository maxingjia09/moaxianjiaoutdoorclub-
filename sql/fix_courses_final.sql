-- 修复 courses 表 - 添加所有缺失字段

USE outdoorclub;

-- 检查并添加 prerequisites 字段
SET @exist := (SELECT COUNT(*) FROM information_schema.columns 
               WHERE table_name = 'courses' AND column_name = 'prerequisites' AND table_schema = 'outdoorclub');
SET @sql := IF(@exist = 0, 'ALTER TABLE courses ADD COLUMN prerequisites VARCHAR(200) COMMENT "前置要求" AFTER duration', 'SELECT "prerequisites already exists"');
PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

-- 检查并添加 targetAudience 字段
SET @exist := (SELECT COUNT(*) FROM information_schema.columns 
               WHERE table_name = 'courses' AND column_name = 'targetAudience' AND table_schema = 'outdoorclub');
SET @sql := IF(@exist = 0, 'ALTER TABLE courses ADD COLUMN targetAudience VARCHAR(200) COMMENT "目标人群" AFTER prerequisites', 'SELECT "targetAudience already exists"');
PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

-- 检查并添加 maxParticipants 字段
SET @exist := (SELECT COUNT(*) FROM information_schema.columns 
               WHERE table_name = 'courses' AND column_name = 'maxParticipants' AND table_schema = 'outdoorclub');
SET @sql := IF(@exist = 0, 'ALTER TABLE courses ADD COLUMN maxParticipants INT COMMENT "最大参与人数" AFTER price', 'SELECT "maxParticipants already exists"');
PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

-- 检查并添加 currentParticipants 字段
SET @exist := (SELECT COUNT(*) FROM information_schema.columns 
               WHERE table_name = 'courses' AND column_name = 'currentParticipants' AND table_schema = 'outdoorclub');
SET @sql := IF(@exist = 0, 'ALTER TABLE courses ADD COLUMN currentParticipants INT DEFAULT 0 COMMENT "当前参与人数" AFTER maxParticipants', 'SELECT "currentParticipants already exists"');
PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

-- 检查并添加 createTime 字段
SET @exist := (SELECT COUNT(*) FROM information_schema.columns 
               WHERE table_name = 'courses' AND column_name = 'createTime' AND table_schema = 'outdoorclub');
SET @sql := IF(@exist = 0, 'ALTER TABLE courses ADD COLUMN createTime TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT "创建时间"', 'SELECT "createTime already exists"');
PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

-- 检查并添加 updateTime 字段
SET @exist := (SELECT COUNT(*) FROM information_schema.columns 
               WHERE table_name = 'courses' AND column_name = 'updateTime' AND table_schema = 'outdoorclub');
SET @sql := IF(@exist = 0, 'ALTER TABLE courses ADD COLUMN updateTime TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT "更新时间"', 'SELECT "updateTime already exists"');
PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

-- 查看最终表结构
DESCRIBE courses;
