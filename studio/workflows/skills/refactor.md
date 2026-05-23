---
name: refactor
description: "按阶段引导低风险、可验证的结构化重构工作流"
category: engineering-excellence
priority: high
phase: execution
---

# 重构引导

## 目标
此技能提供 structured refactoring workflow，用于在不改变外部行为的前提下改善代码结构。核心要求是：先保护行为，再小步修改，再持续验证。任何以“顺手改功能”为由混入的额外变更，都应被视为范围失控。

## Phase 1: 识别
检测 code smells：长方法、过大类、重复代码、feature envy、高耦合、低内聚、隐式共享状态、命名失真。记录症状、位置、影响范围和重构收益，避免把个人风格偏好当成客观问题。

## Phase 2: 计划
根据症状选择策略：Extract Method、Extract Class、Move Function、Rename、Introduce Interface、Split Module、Parameter Object。每项策略要说明预期收益、前置条件、依赖风险与建议顺序。

## Phase 3: 准备
重构前必须确认 tests protecting the behavior 已存在。若测试缺失，先补 characterization tests、snapshot tests 或 contract tests，确保当前行为被固定下来。没有保护网，不进入执行阶段。

## Phase 4: 执行
采用小步重构，每一步都应能独立 review 和验证。优先做语义保持的机械变更，再做结构移动。禁止在同一 commit 中混合重构和功能变更；命名调整、提取方法、模块拆分应拆成清晰的 commit 序列。

## Phase 5: 验证
每步完成后运行相关 tests，确保行为不变；在阶段末做更高层验证，如 integration test、smoke test、性能基线对比。若出现行为差异，优先回滚最近一步，而不是继续叠加修复。

## 输出要求
输出 refactor plan 文档 + 分步 commit 指南，包含目标、范围、风险、测试保护、步骤序列、回滚点和 review checklist。大重构需补 design doc，说明边界、迁移策略和团队协作方式。

## 完成标准
形成可执行、可验证、可回滚的重构路线，且任一阶段都不牺牲测试绿色状态与代码可审查性。