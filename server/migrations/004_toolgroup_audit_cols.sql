-- 004_toolgroup_audit_cols.sql —— 刀组档案（203404）/刀组产品关系（203405）审核列补齐：
-- auditableColOf 对这两页返回 FBillState，updateBillStatusCol 还会写 FApproverID/FApproverDate，
-- 但历史建表只有 FStatus 列（口径不一致），审核/反审核报 no such column: FBillState。
-- 对齐全库口径（参考 T_GA_ChkSched）：补 FBillState + FApproverID + FApproverDate。
-- 全新库若 001 已含这些列，duplicate column 由 db.js 容忍放行。
ALTER TABLE T_GA_ToolGroup ADD COLUMN FBillState INTEGER NOT NULL DEFAULT 0;
ALTER TABLE T_GA_ToolGroup ADD COLUMN FApproverID TEXT NOT NULL DEFAULT '';
ALTER TABLE T_GA_ToolGroup ADD COLUMN FApproverDate TEXT NOT NULL DEFAULT '';
ALTER TABLE T_GA_GroupProduct ADD COLUMN FBillState INTEGER NOT NULL DEFAULT 0;
ALTER TABLE T_GA_GroupProduct ADD COLUMN FApproverID TEXT NOT NULL DEFAULT '';
ALTER TABLE T_GA_GroupProduct ADD COLUMN FApproverDate TEXT NOT NULL DEFAULT '';
