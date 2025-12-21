-- 用户表
CREATE TABLE IF NOT EXISTS tab_user
(
    id                 BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '用户ID',
    username           VARCHAR(64)  NOT NULL UNIQUE COMMENT '用户名',
    phone              VARCHAR(32)  NOT NULL COMMENT '电话',
    email              VARCHAR(64) DEFAULT NULL COMMENT '邮箱',
    password           VARCHAR(255) NOT NULL COMMENT '密码',
    device_fingerprint VARCHAR(255) NOT NULL COMMENT '设备MD5指纹',
    login_time         DATETIME    DEFAULT NULL COMMENT '登录时间',
    heart_time         DATETIME    DEFAULT NULL COMMENT '心跳时间',
    logout_time        DATETIME    DEFAULT NULL COMMENT '登出时间',
    created_at         DATETIME    DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updated_at         DATETIME    DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',

    UNIQUE KEY uk_username (username),
    UNIQUE KEY uk_phone (phone)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='用户表';
