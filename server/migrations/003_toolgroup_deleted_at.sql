-- 003_toolgroup_deleted_at.sql —— 刀组档案（203404）/刀组产品关系（203405）缺列修复：
-- 历史 001 曾以旧列集建过这两表（无 deleted_at）；后来源码在 001 内补了 deleted_at，
-- 但 user_version>=1 的存量库永不重跑 001，002 又只收敛 log/image 表，
-- 导致两页 listPage/detail/status/delete 全链路报 no such column: deleted_at。
-- 本迁移对存量库补列；全新库 001 已含该列，重跑会报 duplicate column，由 db.js 容忍放行。
ALTER TABLE T_GA_ToolGroup ADD COLUMN deleted_at TEXT DEFAULT NULL;
ALTER TABLE T_GA_GroupProduct ADD COLUMN deleted_at TEXT DEFAULT NULL;
