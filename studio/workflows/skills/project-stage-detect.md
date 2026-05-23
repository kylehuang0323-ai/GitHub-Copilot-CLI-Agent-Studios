---
name: project-stage-detect
description: "基于项目结构与关键 artifact 自动推断当前所处阶段"
category: 诊断
priority: high
phase: concept
---

# Project Stage Detect 阶段检测

## 目的
该 skill 用于在没有清晰项目记录、`production/stage.txt` 缺失或团队认知不一致时，自动推断项目处于 concept、design、architecture、pre-production、production、polish、release 的哪一阶段。它通过 repository evidence 而不是主观描述判断成熟度，适合接手旧项目、导入外部仓库、快速 onboarding，或在阶段切换前做客观校验。

## 执行步骤
1. 读取 `studio/workflows/workflow-catalog.yaml`，提取每个 phase 的 `required_artifacts`，建立 artifact-to-phase mapping，后续所有检测都围绕这些 gate 进行。
2. 对 catalog 中的 required_artifacts 执行 glob 扫描。文件模式要统计 match count，目录模式要统计目录是否存在、是否非空，并记录最能代表成熟度的 evidence，例如 `docs/adr/*.md` 数量、`production/sprints/` 下是否存在 sprint 文档。
3. 检查 `package.json`、`requirements.txt`、`pyproject.toml`、`go.mod`、`pom.xml`、`Cargo.toml` 等文件，识别技术栈、build/test ecosystem 与项目是否已经进入 implementation-ready 状态。若只有 design 文档而无任何 runtime manifest，应偏向早期阶段。
4. 检查 `src/` 目录深度、文件数量与模块分布。仅有空目录或脚手架说明项目尚未进入稳定 production；存在明确模块、入口文件和内部分层，则说明实现已启动。
5. 检查 `tests/` 目录中是否有 unit test、integration test、e2e test 或 contract test。若实现代码较多但测试缺失，需要在 gap analysis 中标为 pre-production/production 风险，而不是直接给出高成熟度结论。
6. 检查 `production/` 下是否存在 `epics/`、`sprints/`、`active.md`、release 相关记录，以判断项目是否完成 backlog planning 与 execution governance。
7. 检查 `docs/adr/` 是否存在 ADR 文件、数量是否达到基础门槛，并综合 `docs/architecture/`、`design/docs/` 的完备度来推断是否已过 architecture gate。
8. 依据“最晚满足的完整阶段 + 下一阶段缺口”做综合判定，将结果写入 `production/stage.txt`。写入时应使用标准 phase id，并在分析结果中说明为什么没有判到更后阶段。

## 输入
- `studio/workflows/workflow-catalog.yaml`
- 项目根目录下所有结构性证据：manifest、`src/`、`tests/`、`design/`、`docs/`、`production/`
- 可选输入：已有 `production/stage.txt`、用户对项目现状的补充说明

## 输出
输出包括阶段判定、关键证据、gap analysis、推荐下一步，并写入或更新 `production/stage.txt`。若 evidence 冲突，应同时给出 declared stage 与 inferred stage，提醒用户进行人工确认。

## 示例
例如仓库已有 `design/docs/*.md`、`docs/architecture/overview.md`、2 个 ADR、`src/` 与 `tests/` 初始结构，但没有 `production/epics/` 与 `production/sprints/`。该 skill 会判断项目大概率处于 `architecture` 或 `pre-production` 入口，并指出主要 gap 是 backlog planning、test framework readiness 与 sprint planning，而不是盲目认定已进入 production。