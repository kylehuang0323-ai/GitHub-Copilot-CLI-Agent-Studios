---
name: adopt
description: "审计已有项目并生成渐进式框架适配与迁移计划"
category: 迁移
priority: high
phase: concept
---

# Adopt 项目适配

## 目的
该 skill 面向已有 repository、历史系统或外部团队移交项目，用来评估当前资产与 Studio framework 的差距，并生成一份可执行、可分阶段落地的 adoption plan。它不强制“一次性重构到位”，而是强调 gradual adoption：先把最关键的 governance、design traceability 和 delivery structure 补齐，再逐步迁移文档、目录和流程，使项目能在不打断现有开发节奏的前提下接入本框架。

## 执行步骤
1. 扫描项目结构，识别已有顶层目录、关键文档、source layout、test layout、build/config 文件，以及现存的 roadmap、architecture notes、release notes、issue templates 等资产。重点是理解“已经有什么”，而不是先假设它缺什么。
2. 将已有文件映射到框架预期位置。例如：根目录 `README` 可映射为项目入口说明，现有 `docs/` 中的设计文档可映射到 `design/docs/` 或 `docs/architecture/`，现有 `tests/` 可直接归入测试基线，`scripts/ci` 与 pipeline 配置可映射到 pre-production readiness。
3. 识别缺失的关键文档与管理构件，尤其是 design docs、ADR、Epic/Story 分解、sprint records、change log、tech debt、release checklist。对于“已有但质量不足”的文档也要单列，避免误判为已满足阶段 gate。
4. 生成迁移计划，至少覆盖三类动作：需要移动或重组的文件、需要新建的文档、需要补充的流程或配置。每项都要说明 rationale、目标位置、依赖前置条件与潜在风险，避免只给文件清单。
5. 按优先级排序迁移步骤。通常先处理不会影响运行时的结构化文档与索引，再处理 backlog、ADR 与 architecture traceability，最后再考虑更深层的目录重构或 CI/CD 对齐。
6. 提供渐进式适配方案，分为 minimum adoption、recommended adoption、full alignment 三档，让团队可以按时间和风险承受能力推进，而不是因为标准太高而完全不开始。
7. 将结果写入 `production/adoption-plan.md`，并确保其中包含 current state、target state、gap matrix、priority actions、phase suggestion 与 owner 建议。

## 输入
- 项目当前目录结构与已有文档
- 现有 build/test/deploy 配置
- `studio/workflows/workflow-catalog.yaml` 作为目标框架参考
- 可选输入：团队时间窗口、不可移动路径、已有治理约束

## 输出
主要输出为 `production/adoption-plan.md`。文档应包含资产审计结果、文件映射表、缺失项列表、迁移优先级、风险说明和建议的 adoption roadmap，可直接作为后续整理工作的执行清单。

## 示例
例如一个老项目已经有 `src/`、`tests/`、一些零散 `docs/*.md` 和发布脚本，但没有统一 design/ADR/epic 结构。该 skill 会建议先保留现有代码布局不动，只新增 `design/docs/`、`docs/adr/`、`production/epics/` 等目录，并把已有文档分类归档，再在第二阶段补 sprint planning 与 release checklist，从而以最小扰动完成框架接入。