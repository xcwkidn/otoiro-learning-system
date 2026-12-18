-- ============================================================
-- OTOIRO 智能学习辅助系统 - 数据库结构脚本
-- 适用：MySQL 8.0+
-- 说明：本脚本会重建 otoiro 库中的业务表，请勿在已有生产数据上直接执行。
-- ============================================================

CREATE DATABASE IF NOT EXISTS `otoiro`
    DEFAULT CHARACTER SET utf8mb4
    COLLATE utf8mb4_0900_ai_ci;

USE `otoiro`;

SET NAMES utf8mb4;

DROP TABLE IF EXISTS `operate_log`;
DROP TABLE IF EXISTS `emp_log`;
DROP TABLE IF EXISTS `emp_expr`;
DROP TABLE IF EXISTS `student`;
DROP TABLE IF EXISTS `clazz`;
DROP TABLE IF EXISTS `emp`;
DROP TABLE IF EXISTS `dept`;

-- ------------------------------------------------------------
-- 部门表
-- ------------------------------------------------------------
CREATE TABLE `dept` (
    `id`          int unsigned NOT NULL AUTO_INCREMENT COMMENT '主键ID',
    `name`        varchar(10)  NOT NULL COMMENT '部门名称',
    `create_time` datetime     DEFAULT NULL COMMENT '创建时间',
    `update_time` datetime     DEFAULT NULL COMMENT '更新时间',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_dept_name` (`name`)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4
  COLLATE = utf8mb4_0900_ai_ci COMMENT = '部门表';

-- ------------------------------------------------------------
-- 员工表
-- ------------------------------------------------------------
CREATE TABLE `emp` (
    `id`          int unsigned NOT NULL AUTO_INCREMENT COMMENT '主键ID',
    `username`    varchar(20)  NOT NULL COMMENT '用户名',
    `password`    varchar(50)  DEFAULT '123456' COMMENT '密码（当前为明文，详见 README 已知限制）',
    `name`        varchar(10)  NOT NULL COMMENT '姓名',
    `gender`      tinyint unsigned NOT NULL COMMENT '性别：1 男，2 女',
    `phone`       char(11)     NOT NULL COMMENT '手机号',
    `job`         tinyint unsigned DEFAULT NULL COMMENT '职位：1 班主任，2 讲师，3 学工主管，4 教研主管，5 咨询师',
    `salary`      int unsigned DEFAULT NULL COMMENT '薪资',
    `image`       varchar(300) DEFAULT NULL COMMENT '头像地址',
    `entry_date`  date         DEFAULT NULL COMMENT '入职日期',
    `dept_id`     int unsigned DEFAULT NULL COMMENT '部门ID',
    `create_time` datetime     DEFAULT NULL COMMENT '创建时间',
    `update_time` datetime     DEFAULT NULL COMMENT '更新时间',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_emp_username` (`username`),
    UNIQUE KEY `uk_emp_phone` (`phone`),
    KEY `idx_emp_dept` (`dept_id`)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4
  COLLATE = utf8mb4_0900_ai_ci COMMENT = '员工表';

-- ------------------------------------------------------------
-- 员工工作经历表
-- ------------------------------------------------------------
CREATE TABLE `emp_expr` (
    `id`      int unsigned NOT NULL AUTO_INCREMENT COMMENT '主键ID',
    `emp_id`  int unsigned DEFAULT NULL COMMENT '员工ID',
    `begin`   date         DEFAULT NULL COMMENT '开始时间',
    `end`     date         DEFAULT NULL COMMENT '结束时间',
    `company` varchar(50)  DEFAULT NULL COMMENT '公司名称',
    `job`     varchar(50)  DEFAULT NULL COMMENT '职位',
    PRIMARY KEY (`id`),
    KEY `idx_emp_expr_emp` (`emp_id`)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4
  COLLATE = utf8mb4_0900_ai_ci COMMENT = '员工工作经历表';

-- ------------------------------------------------------------
-- 员工日志表
-- ------------------------------------------------------------
CREATE TABLE `emp_log` (
    `id`           int unsigned NOT NULL AUTO_INCREMENT COMMENT '主键ID',
    `operate_time` datetime      DEFAULT NULL COMMENT '操作时间',
    `info`         varchar(2000) DEFAULT NULL COMMENT '日志信息',
    PRIMARY KEY (`id`)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4
  COLLATE = utf8mb4_0900_ai_ci COMMENT = '员工日志表';

-- ------------------------------------------------------------
-- 操作日志表
-- ------------------------------------------------------------
CREATE TABLE `operate_log` (
    `id`              int unsigned NOT NULL AUTO_INCREMENT COMMENT '主键ID',
    `operate_emp_id`  int unsigned  DEFAULT NULL COMMENT '操作人ID',
    `operate_time`    datetime      DEFAULT NULL COMMENT '操作时间',
    `class_name`      varchar(100)  DEFAULT NULL COMMENT '操作类名',
    `method_name`     varchar(100)  DEFAULT NULL COMMENT '操作方法名',
    `method_params`   varchar(2000) DEFAULT NULL COMMENT '操作方法参数',
    `return_value`    varchar(2000) DEFAULT NULL COMMENT '操作方法返回值',
    `cost_time`       bigint unsigned DEFAULT NULL COMMENT '执行耗时（毫秒）',
    PRIMARY KEY (`id`),
    KEY `idx_operate_log_emp` (`operate_emp_id`)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4
  COLLATE = utf8mb4_0900_ai_ci COMMENT = '操作日志表';

-- ------------------------------------------------------------
-- 班级表
-- ------------------------------------------------------------
CREATE TABLE `clazz` (
    `id`          int unsigned NOT NULL AUTO_INCREMENT COMMENT '主键ID',
    `name`        varchar(30)  NOT NULL COMMENT '班级名称',
    `room`        varchar(20)  DEFAULT NULL COMMENT '班级教室',
    `begin_date`  date         DEFAULT NULL COMMENT '开课时间',
    `end_date`    date         DEFAULT NULL COMMENT '结课时间',
    `master_id`   int unsigned DEFAULT NULL COMMENT '班主任ID',
    `subject`     tinyint unsigned DEFAULT NULL COMMENT '学科：1 Java，2 前端，3 大数据，4 Python，5 Go，6 嵌入式',
    `create_time` datetime     DEFAULT NULL COMMENT '创建时间',
    `update_time` datetime     DEFAULT NULL COMMENT '更新时间',
    PRIMARY KEY (`id`),
    KEY `idx_clazz_master` (`master_id`)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4
  COLLATE = utf8mb4_0900_ai_ci COMMENT = '班级表';

-- ------------------------------------------------------------
-- 学员表
-- ------------------------------------------------------------
CREATE TABLE `student` (
    `id`               int unsigned NOT NULL AUTO_INCREMENT COMMENT '主键ID',
    `name`             varchar(30)  NOT NULL COMMENT '姓名',
    `no`               varchar(20)  DEFAULT NULL COMMENT '序号',
    `gender`           tinyint unsigned DEFAULT NULL COMMENT '性别：1 男，2 女',
    `phone`            char(11)     DEFAULT NULL COMMENT '手机号',
    `id_card`          char(18)     DEFAULT NULL COMMENT '身份证号',
    `is_college`       tinyint unsigned DEFAULT NULL COMMENT '是否院校学员：1 是，0 否',
    `address`          varchar(100) DEFAULT NULL COMMENT '联系地址',
    `degree`           tinyint unsigned DEFAULT NULL COMMENT '学历：1 初中，2 高中，3 大专，4 本科，5 硕士，6 博士',
    `graduation_date`  date         DEFAULT NULL COMMENT '毕业时间',
    `clazz_id`         int unsigned DEFAULT NULL COMMENT '班级ID',
    `violation_count`  smallint unsigned NOT NULL DEFAULT 0 COMMENT '违纪次数',
    `violation_score`  smallint unsigned NOT NULL DEFAULT 0 COMMENT '违纪扣分',
    `create_time`      datetime     DEFAULT NULL COMMENT '创建时间',
    `update_time`      datetime     DEFAULT NULL COMMENT '更新时间',
    PRIMARY KEY (`id`),
    KEY `idx_student_clazz` (`clazz_id`),
    KEY `idx_student_phone` (`phone`)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4
  COLLATE = utf8mb4_0900_ai_ci COMMENT = '学员表';
