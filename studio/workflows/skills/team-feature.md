---
name: team-feature
description: "协调多角色团队并行交付复杂功能的执行流程"
category: collaboration
priority: medium
phase: delivery
---

# 功能团队协调（Team Feature Coordination）工作流

当一个 feature 同时涉及 frontend、backend、data、QA、security、design、operations 或 compliance 时，必须先做 coordination，再进入编码。目标是降低等待、减少接口返工、提前识别依赖，确保多人并行但方向一致。

## 1. 识别参与角色
先列出功能范围、用户旅程、系统边界和非功能需求，再确认参与角色。典型角色包括：前端负责 UI/interaction，后端负责 API/domain logic，数据负责 schema/reporting，测试负责 test strategy，安全负责 threat review，运维负责 release/monitoring。

## 2. 生成协调计划
将工作拆为三类：
- 并行工作项：可同时推进，如 UI prototype、API contract、测试方案、监控预案。
- 串行依赖：必须按序完成，如 schema 设计先于 ETL、接口定义先于联调。
- 集成点：需要多方对齐的节点，如 API contract freeze、event schema sign-off、UAT entry criteria。

## 3. 角色任务清单
为每个角色生成 deliverables、输入依赖、完成定义（Definition of Done）、风险与预计时间。任务描述应可执行，例如“输出 OpenAPI draft”“完成 permission matrix”“补充 regression cases”，而不是宽泛的“支持开发”。

## 4. Sync Point 设计
至少设置需求对齐、方案冻结、接口联调、测试准入、发布前检查五类 sync point。每个检查点要定义 required attendees、review artifact、exit criteria 和 blocker 处理方式。

## 5. 进度跟踪
建立统一状态板：Not Started、In Progress、Blocked、Ready for Integration、Done。对跨团队 blocker 标注 owner、依赖方、目标日期和升级路径。每次 sync 只看风险、变更和决策，不重复口头汇报已完成事项。

## 输出物（Output）
- `production/coordination/team-[feature-name].md`
