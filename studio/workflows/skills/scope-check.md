---
name: scope-check
description: "对比原始Sprint计划与当前工作项，识别范围蔓延并生成差异报告"
category: governance
priority: high
phase: sprint-control
---

# 范围蔓延检查

本技能用于检测 Sprint 执行过程中的 scope creep，帮助团队识别“看起来只是小调整、实际上已改变交付承诺”的情况。它不仅检查 story 数量变化，更关注验收标准被悄悄扩大、非计划工作被默认为必须交付、以及总估算上浮但没有显式重新协商的问题。

## 输入
- 原始 Sprint plan：承诺 stories、初始估算、目标说明
- 当前 Sprint backlog：最新 stories、状态、估算
- story 历史变更记录、验收标准版本、补充说明

## 检查步骤
1. **对比 story 清单**：识别新增、删除、替换与拆分后的 work items，并区分是正式 replanning 还是无记录变更。
2. **检查总估算变化**：比较初始 total estimate 与当前 total estimate，计算 delta，并说明变化来自新增工作、复杂度上升还是返工。
3. **检查隐性范围**：重点查看 Acceptance Criteria 是否从“满足基础能力”扩展成“包含更多 edge cases、兼容性、报表、权限或运维要求”，但 story ID 没变。
4. **识别影响路径**：判断范围变化是否影响 Sprint goal、关键依赖、测试范围、发布节奏与 team capacity。
5. **生成 scope delta 报告**：按显性变化与隐性变化分别输出，避免遗漏。

## 推荐应对策略
- **接受 Accept**：变化必要且容量可承受，对目标正向。
- **拒绝 Reject**：变化不属于当前目标，应回到 backlog。
- **协商 Negotiate**：可接受部分范围，但需调整 date、capacity 或优先级。
- **拆分 Split**：将新增部分拆成新 story，保护当前承诺。

## 输出格式
- Scope Delta Summary
- Added / Removed / Expanded Items
- Estimate Change
- Risk to Sprint Goal
- Recommendation: 接受 / 拒绝 / 协商 / 拆分

## 使用原则
任何 scope change 都不应只停留在口头确认。若新增范围无法在报告中清晰描述，就意味着团队尚未真正理解变化。该技能的价值在于让“变化可见、影响可量化、决策可追溯”。