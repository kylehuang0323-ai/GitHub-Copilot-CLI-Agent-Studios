---
name: qa-plan
description: "基于Epic或Sprint内容生成结构化测试计划文档"
category: testing
priority: high
phase: qa-planning
---

# 测试计划

本技能用于从 Epic 或 Sprint backlog 自动生成 QA Plan，输出标准化测试计划文档 `tests/plans/qa-plan-[epic-or-sprint].md`。目标是让测试活动前置，而不是在开发接近完成时才临时补测试。计划既服务 QA，也帮助开发、PM 与 release owner 对齐测试范围、优先级与数据准备需求。

## 输入
- Epic / Sprint 中的 stories 列表
- 每个 story 的业务目标、验收标准、依赖与风险
- 当前测试环境、自动化能力、已存在 test suite

## 生成步骤
1. **读取 stories**：逐个识别核心流程、异常路径和边界条件。
2. **为每个 story 生成测试场景**：至少覆盖 happy path、validation、error handling、permission、data consistency 等角度。
3. **分类测试类型**：标记为 unit、integration、e2e、manual。能在低层验证的尽量不推到 e2e，以控制成本。
4. **定义 test data 需求**：说明需要的用户角色、样本数据、mock service、环境配置、前置状态。
5. **标注自动化优先级**：对高频执行、高风险回归、关键业务路径标为 High；探索性或低复用场景可为 Medium/Low。
6. **输出测试计划文档**：按 story 汇总测试目标、场景、类型、数据、owner 与执行时机。

## 输出结构建议
- Scope
- Story-by-Story Test Scenarios
- Test Type Matrix
- Test Data Requirements
- Automation Priority
- Entry / Exit Criteria
- Risks and Dependencies

## 使用原则
测试计划不应只是 case 列表，还要说明为什么测、何时测、由谁测。若某个 story 缺少可验证的 acceptance criteria，应在计划中标记 clarification needed。若环境或数据尚未准备，也应作为显式风险写入文档。

## 价值
该技能让 QA Plan 成为跨角色协作工件：开发可以据此补 unit tests，QA 可以安排执行策略，PM 可以看到交付风险，团队可以在 Sprint 内更早暴露质量问题。