-- 002_tooling_log_image_cols.sql —— 检具复制残留列名/表名修复：
-- 001_init.sql 建的 usage_log / maintenance_log / gauge_image 用的是检具口径列名 gauge_id 与表名 gauge_image，
-- 而 adapter.js 审核反写与封面图读写用的是刀具口径 tooling_id 与 tooling_image，
-- 导致 203449 使用汇报单审核（usage_log 无列 tooling_id）与封面图保存（no such table: tooling_image）双双失败。
-- 历史迁移不可变：001 保持原样，本迁移对已存在的旧库与全新库统一收敛到 tooling 口径。
ALTER TABLE usage_log RENAME COLUMN gauge_id TO tooling_id;
ALTER TABLE maintenance_log RENAME COLUMN gauge_id TO tooling_id;
ALTER TABLE gauge_image RENAME COLUMN gauge_id TO tooling_id;
ALTER TABLE gauge_image RENAME TO tooling_image;
