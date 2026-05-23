---
name: api-changelog
description: "对比版本间 API 变化并生成 breaking change 与迁移说明"
category: api-governance
priority: high
phase: review
---

# API变更日志

## 目标
此技能用于跟踪 API contract 的版本差异，识别 breaking changes 与 non-breaking changes，并输出对 consumer 友好的 changelog 与 migration guide。重点是从接口兼容性角度评估影响，而不是只做文本 diff。

## 输入
提供当前 API 定义与上一版本基线，可来自 OpenAPI、GraphQL schema、proto、controller 声明或 SDK model。若存在版本标签、release note 或 deprecation policy，也应一并纳入分析。

## 工作流
1. 对比当前 API 定义与上一版本，按 endpoint、method、request schema、response schema、error model 分类。
2. 识别 breaking changes：字段删除、重命名、required 变更、类型变更、枚举缩减、语义变化、端点移除。
3. 识别 non-breaking changes：新增字段、可选参数、新端点、向后兼容的 response 扩展。
4. 为 consumer 生成 migration guide，说明谁会受影响、需要修改什么、是否需要 data backfill 或 client SDK 升级。
5. 标注 deprecation timeline，包括公告时间、兼容窗口、移除版本、推荐替代方案。

## 输出结构
输出到 `docs/api/changelog-v[X].md`。建议包含：Summary、Breaking Changes、Non-breaking Changes、Consumer Migration Guide、Deprecation Timeline、Risk Notes。每条变更都要附带影响范围、示例请求/响应和推荐动作。

## 判定原则
优先按 contract compatibility 判断，而不是实现细节。新增 optional field 一般属于 non-breaking，但若 consumer 使用严格 schema validation，则应补充风险注释。字段重命名即使有 alias，也应标为潜在 breaking，直到兼容策略被确认。

## 完成标准
读者能快速知道本版本是否可直接升级、哪些 client 需要改动、迁移步骤为何，以及哪些接口已进入 deprecation 生命周期。