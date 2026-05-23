---
name: quick-design
description: "为小功能或局部改动快速产出轻量级设计文档"
category: 设计
priority: medium
phase: design
---

# Quick Design 快速设计

## 目的
该 skill 用于在不需要完整 RFC 或大篇幅 architecture proposal 的情况下，为 small feature、single-point improvement、bug fix with design impact 生成一份 lightweight design note。它特别适合需求明确、影响面有限、需要先把思路讲清楚再动手实施的场景。目标不是替代正式设计流程，而是在速度与可追溯性之间取得平衡，让团队在小改动上也保留 design intent、impact scope 和 test strategy。

## 执行步骤
1. 先收集功能概述，用一句话描述“要改什么、为谁改、带来什么结果”。这一步要求问题定义足够具体，避免写成泛化目标，例如“优化体验”而没有对象和指标。
2. 确认影响范围，识别涉及的模块、文件、接口、配置项和潜在调用链。若影响超出单模块，需提示该变更可能不适合 quick design，应升级为标准 design workflow。
3. 生成简化版设计文档骨架，固定包含：变更目的、方案描述、影响文件列表、测试策略、风险项。方案描述建议控制在 500 字以内，但要明确 current behavior、target behavior、核心机制和边界条件。
4. 对影响文件列表进行分层说明：直接修改文件、间接受影响文件、需要同步检查的测试与文档。这样可以避免用户只关注代码改动而忽略 contract 或说明文档。
5. 设计测试策略，至少覆盖 happy path、error path、回归范围与验证方式。若改动涉及 API、schema 或 config，还要明确 compatibility check。
6. 若存在风险项，如 backward compatibility、performance regression、security implication、data migration 等，要在文档中列出触发条件与缓解方式；没有明显风险时也应写明“未识别关键新增风险”。
7. 用户确认后，将内容写入 `design/docs/quick/[feature-name].md`。`feature-name` 应采用 kebab-case，便于索引、review 与后续引用。

## 输入
- 一句话功能概述
- 受影响模块或文件路径
- 相关约束：兼容性、性能目标、上线窗口、测试要求
- 可选输入：已有 issue、story、bug report、原始设计文档链接

## 输出
输出为一份简化设计文档，保存到 `design/docs/quick/[feature-name].md`。文档可直接作为实现前的 decision draft，也可在后续升级为更正式的 design artifact。

## 示例
例如需要“在登录失败时增加统一错误码并记录 audit log”，影响范围仅限 auth service、error mapping 与相关 tests。该 skill 会产出一份 quick design，说明错误码策略、日志字段、影响文件、测试点和兼容性风险，使开发、review 与 QA 都能基于同一设计意图开展工作。