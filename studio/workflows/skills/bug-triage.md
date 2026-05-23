---
name: bug-triage
description: "收集并排序开放缺陷，生成面向交付的修复优先级建议"
category: quality
priority: high
phase: triage
---

# Bug优先排序

本技能用于对 open bugs 执行结构化 triage，而不是仅按提交时间或个人直觉排队。核心目标是建立“业务影响 × 发生频率 × 阻塞关系 × 修复成本”的综合优先级模型，帮助团队先修真正影响交付、客户体验和 Sprint 目标的缺陷。

## 输入
- 当前所有 open bugs 列表
- 严重度 Severity、发生频率 Frequency、影响用户范围
- 关联 story、Epic、release 或 customer escalation 信息
- 已知 root cause、复现条件、临时 workaround

## 执行步骤
1. **收集并清洗 bug 数据**：去重、合并重复报告、补齐 owner、模块、环境与复现状态。
2. **按严重度×频率矩阵排序**：Severity 可分为 Critical / High / Medium / Low；Frequency 可分为 Always / Often / Rare。高严重且高频问题优先级最高。
3. **标注阻塞关系**：明确“bug A 阻塞 story B”或“bug 导致 release gate 无法通过”。若为 blocker，必须在报告中单独突出。
4. **推荐修复顺序**：综合 customer impact、系统稳定性、回归风险与修复窗口给出序列，而非只给分数。
5. **估算修复成本**：标注 quick fix、normal fix、deep fix，帮助判断是立即处理、延期还是通过 workaround 过渡。

## 输出格式
- Prioritized Bug List
- 每项字段：Bug ID、Severity、Frequency、Blocked Story、Recommended Order、Fix Cost、Owner、Notes
- Hot List：必须本轮处理的问题
- Deferred List：可接受延期的问题及原因

## 判定建议
优先级并不等于严重度。一个低频但致命的 security bug 可能高于常见 UI defect；一个高频但可规避的问题，若不阻塞关键路径，可能次于 release blocker。输出必须体现这种 trade-off 逻辑。

## 使用价值
通过该技能，团队可以把 bug triage 从“谁声音大先修谁”转变为基于 impact 的决策流程，并为 Sprint 计划、发布门禁与回归策略提供清晰输入。