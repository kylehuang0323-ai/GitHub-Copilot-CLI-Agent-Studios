---
name: help
description: "显示 workflow 全景、当前阶段与推荐下一步动作"
category: 导航
priority: high
phase: all-phases
---

# Help 帮助导航

## 目的
该 skill 用于把 `studio/workflows/` 中的 workflow definition 与项目实际落地状态连接起来，快速回答“现在在哪一阶段、已经完成了什么、接下来该做什么”。适用于项目启动、阶段切换、handoff、review 前自检，以及用户不知道该调用哪个 workflow 时的导航场景。它不是简单列目录，而是基于 artifact existence、phase gate 和阶段依赖生成一个可执行的 progress snapshot。

## 执行步骤
1. 首先读取 `studio/workflows/workflow-catalog.yaml`，解析 phases、steps、required_artifacts、progression_rules，并建立 phase order。若 catalog 中存在 glob 路径，应保留原始模式，供后续 artifact matching 使用。
2. 读取 `production/stage.txt` 作为 declared current stage；如果文件不存在或内容无效，标记为 unknown，并提示用户执行 `project-stage-detect`。
3. 针对每个 phase 的 `required_artifacts` 做 existence check。对目录路径判断是否存在且非空；对 glob 路径统计 match 数量；对单文件路径验证是否可读取。必要时补充检查 `production/active.md`、`docs/adr/`、`production/sprints/` 等辅助线索。
4. 根据 catalog 顺序生成可视化进度条：满足 required artifacts 且已越过的阶段标记 `✅`，与 `stage.txt` 一致或正在补齐的阶段标记 `🔄`，未开始或缺少关键 artifact 的阶段标记 `⬜`。输出中应列明每个阶段的 missing artifacts，而不仅是状态图标。
5. 结合 progression rules 与当前缺口生成 next best action。优先推荐能最小成本推动阶段前进的一步，例如创建缺失文档、补齐 ADR、初始化 sprint backlog，而不是给出笼统建议。
6. 若发现 `stage.txt` 与 artifact reality 不一致，应在报告中单独给出 mismatch warning，说明“声明阶段”和“推断阶段”的差异，避免团队误判成熟度。

## 输入
- `studio/workflows/workflow-catalog.yaml`
- `production/stage.txt`
- 项目根目录下与各 phase 相关的 artifacts，例如 `design/docs/`、`docs/adr/`、`production/epics/`、`src/`、`tests/`
- 可选上下文：`production/active.md`、近期变更说明、用户当前目标

## 输出
输出为格式化进度报告，至少包含：phase status timeline、每阶段 artifact completeness、当前 declared stage、推断风险、推荐下一步操作。核心交付不是原始扫描结果，而是用户可直接据此继续工作的导航结论。

## 示例
例如一个项目已经有 `design/docs/project-concept.md`、`design/docs/scope-definition.md`、少量 `docs/adr/`，但没有 `production/sprints/`。该 skill 会显示 `concept ✅`、`design ✅`、`architecture 🔄`、后续阶段 `⬜`，并推荐“补齐至少 3 个基础 ADR 与 dependency map，完成后再进入 pre-production”。若 `stage.txt` 误写为 `production`，报告会显式提示阶段声明过早。