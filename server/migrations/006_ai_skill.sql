-- 006_ai_skill.sql —— 个人版刀具：Skill 技能驱动表与内置默认技能

CREATE TABLE IF NOT EXISTS T_GA_AiSkill (
  FID INTEGER PRIMARY KEY AUTOINCREMENT,
  name TEXT NOT NULL,
  trigger_keywords TEXT NOT NULL DEFAULT '',
  description TEXT NOT NULL DEFAULT '',
  prompt_template TEXT NOT NULL,
  use_kb INTEGER NOT NULL DEFAULT 1,
  use_memory INTEGER NOT NULL DEFAULT 1,
  enabled INTEGER NOT NULL DEFAULT 1,
  is_builtin INTEGER NOT NULL DEFAULT 0,
  hit_count INTEGER NOT NULL DEFAULT 0,
  FCreateDate TEXT NOT NULL DEFAULT (datetime('now','localtime')),
  FModifyTime TEXT NOT NULL DEFAULT (datetime('now','localtime'))
);

INSERT INTO T_GA_AiSkill (name, trigger_keywords, description, prompt_template, use_kb, use_memory, enabled, is_builtin)
SELECT '刀具选型与切削参数顾问', '选型,推荐,用什么刀,立铣刀,球头刀,参数,转速,进给', '根据加工材质与工艺要求，结合知识库参数规范与用户习惯记忆推荐刀具型号及切削参数。',
'请严格按「刀具选型顾问」SOP 输出：
1. 明确推荐刀具类型、刃数、涂层与材质；
2. 给出参考切削参数（线速度 Vc、转速、每齿进给 fz、切深/切宽）；
3. 核对当前本地库存中是否有可用/在库刀具；
4. 标注引用的知识库文档与用户偏好记忆。', 1, 1, 1, 1
WHERE NOT EXISTS (SELECT 1 FROM T_GA_AiSkill WHERE name = '刀具选型与切削参数顾问');

INSERT INTO T_GA_AiSkill (name, trigger_keywords, description, prompt_template, use_kb, use_memory, enabled, is_builtin)
SELECT '异常断刀与磨损诊断', '断刀,崩刃,磨损,振纹,粘刀,积屑瘤,异常,报修', '结合维修手册与加工经验，结构化排查断刀/崩刃根因并给出整改措施。',
'请严格按「异常断刀诊断」SOP 输出：
1. 列出最可能的 3 个根因（按概率排序：夹持/跳动、切削参数、冷却排屑）；
2. 给出可落地的现场排查步骤；
3. 如涉及具体刀具编号，提示是否需要发起故障报修或报废登记。', 1, 1, 1, 1
WHERE NOT EXISTS (SELECT 1 FROM T_GA_AiSkill WHERE name = '异常断刀与磨损诊断');

INSERT INTO T_GA_AiSkill (name, trigger_keywords, description, prompt_template, use_kb, use_memory, enabled, is_builtin)
SELECT '保养与寿命预警巡检', '预警,保养,到期,寿命,巡检,健康度,备刀', '基于本地刀具台账实时统计，识别保养到期与低寿命风险刀具并生成行动清单。',
'请严格按「保养与寿命预警巡检」SOP 输出：
1. 汇总当前台账总数、在库/生产占用与预警数量；
2. 逐条列出保养到期或剩余寿命低于阈值的重点刀具编号；
3. 结合用户规则给出下一步优先处理建议（保养登记 / 申购备刀）。', 1, 1, 1, 1
WHERE NOT EXISTS (SELECT 1 FROM T_GA_AiSkill WHERE name = '保养与寿命预警巡检');

INSERT INTO T_GA_AiSkill (name, trigger_keywords, description, prompt_template, use_kb, use_memory, enabled, is_builtin)
SELECT '切削工艺知识问答', '规范,指南,标准,流程,怎么处理,注意事项,点检', '优先检索本地知识库工艺规范与操作指南，给出带出处引用的标准答案。',
'请严格按「工艺知识问答」SOP 输出：
1. 优先依据本地知识库检索到的片段回答，不得编造未提及的参数；
2. 用分点清单清晰呈现操作步骤或标准要求；
3. 在末尾标明引用的知识库文档名称。', 1, 1, 1, 1
WHERE NOT EXISTS (SELECT 1 FROM T_GA_AiSkill WHERE name = '切削工艺知识问答');
