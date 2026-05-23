---
name: estimate
description: "基于任务拆解、风险和假设生成工作量估算结果"
category: planning
priority: high
phase: estimation
---

# 工作量估算

本技能用于对 Epic、Feature 或 Story 进行 effort estimation，输出统一的估算结果表与假设列表。它强调“先拆解、再判断、后汇总”，避免直接凭感觉给出一个数字。估算目标不是追求绝对精确，而是建立团队对工作范围、复杂度与风险的共同认知，为 Sprint planning、capacity management 与 priority trade-off 提供依据。

## 输入
- 需求描述与范围边界
- 已知技术方案、依赖与约束
- 相关历史案例或 baseline
- 团队能力、环境成熟度、可复用资产

## 执行步骤
1. **分解任务为子任务**：按 analysis、design、development、test、integration、deployment、documentation 等维度拆解。每个子任务应可独立说明目标与交付物。
2. **评估复杂度**：使用“简单 / 中等 / 复杂 / 极复杂”四级判断。考虑代码改动面、跨系统影响、规则分支数量、数据迁移需求、回归影响范围。
3. **考虑风险系数**：至少检查 technical risk、dependency risk、knowledge risk。对高风险项单独标注，并说明其可能导致的估算上浮原因。
4. **给出 T-shirt size**：建议映射为 XS=0.5-1天，S=1-3天，M=3-5天，L=5-10天，XL=10天以上。若团队已有本地标准，应优先沿用。
5. **标注不确定性与假设**：例如“接口已稳定”“测试环境可用”“不含 production data migration”。所有假设都应可被验证。

## 输出格式
输出需包含两部分：
1. **估算结果表**：子任务、复杂度、风险系数、建议 T-shirt、时间范围、备注。
2. **假设列表**：按已确认假设、待确认假设、可能影响估算的未知项分类。

## 使用规则
- 若范围尚未稳定，优先输出 estimate range，而不是单点承诺。
- 若多个高风险依赖未清，必须提高 uncertainty level。
- 若任务可拆分为独立增量，建议分别估算并识别 MVP。

## 结果解读
最终估算应同时回答三个问题：做什么、为什么是这个量级、在什么条件下会变化。这样估算结果才能真正服务决策，而不是成为事后追责数字。