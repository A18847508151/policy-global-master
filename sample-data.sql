-- 手动初始化示例数据（可直接在 MySQL 执行）
-- 注意：请先执行 schema.sql 完成建表

START TRANSACTION;

-- 角色（如 schema.sql 已插入，这里会忽略）
INSERT IGNORE INTO roles(code, name) VALUES ('ADMIN','管理员'),('USER','普通用户');

-- 管理员用户（bcrypt 密码: admin123）
-- 生成方式举例：Spring Security BCryptPasswordEncoder
-- $2a$10$R3Ck1v3b1b1RKqCk9v5I4eYc8Y2h1e7IBxZc1T0A7P1hJX7L2mT2W 对应明文 admin123
INSERT INTO users(username, password_hash, nickname, status)
VALUES ('admin', '$2a$10$R3Ck1v3b1b1RKqCk9v5I4eYc8Y2h1e7IBxZc1T0A7P1hJX7L2mT2W', '超级管理员', 1)
ON DUPLICATE KEY UPDATE nickname=VALUES(nickname);

-- 绑定管理员角色
INSERT IGNORE INTO user_roles(user_id, role_id)
SELECT u.id, r.id FROM users u, roles r WHERE u.username='admin' AND r.code='ADMIN';

-- 机构示例
INSERT INTO policy_og(org_name, sample_url) VALUES
('国家发展改革委','https://www.ndrc.gov.cn/'),
('科技部','https://www.most.gov.cn/')
ON DUPLICATE KEY UPDATE sample_url=VALUES(sample_url);

-- 获取机构ID（示例仅说明，实际 SQL 执行不会输出变量；可在客户端分步查询）
-- SELECT id FROM policy_og WHERE org_name='国家发展改革委';

-- 政策示例（需替换为你本地可访问的 PDF 链接）
INSERT INTO policy_data(zh_title, original_title, summary, publish_date, source_url, pdf_url, org_id, clicks)
SELECT '关于推动数字经济高质量发展的若干意见', 'Opinions on Promoting High-Quality Development of Digital Economy', '提出了若干推动数字经济高质量发展的政策措施。', '2024-08-15', 'https://www.ndrc.gov.cn/', 'https://www.w3.org/WAI/ER/tests/xhtml/testfiles/resources/pdf/dummy.pdf', o.id, 5
FROM policy_og o WHERE o.org_name='国家发展改革委'
ON DUPLICATE KEY UPDATE summary=VALUES(summary);

COMMIT;
