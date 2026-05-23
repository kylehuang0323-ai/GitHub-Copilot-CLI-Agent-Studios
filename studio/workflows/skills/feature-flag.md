---
name: feature-flag
description: "建立特性开关从创建到清理的全生命周期管理规范"
category: release-management
priority: medium
phase: governance
---

# 特性开关

## 目标
此技能用于规范 feature flag management，确保 flag 被当作受治理的 release control 机制，而不是永久留在代码中的 tech debt。文档既覆盖创建规则，也覆盖测试、审计和清理流程。

## 创建规范
新建 flag 时必须定义名称、描述、owner、创建日期、过期日期、默认值、影响范围和回滚用途。命名统一使用 `ff_[feature]_[date]`，例如 `ff_checkout_v2_20260501`。默认值必须是 safe value，通常指旧路径、受控关闭或最小权限模式。

## 使用模式
代码中引用 flag 时应集中在 configuration 或 evaluation layer，避免散落在业务代码各处。需要说明 on/off 两条路径的行为差异、观测指标、日志与 telemetry 标记。若 flag 用于逐步放量，还应记录 targeting 规则与 kill switch 位置。

## 验证要求
必须确保 flag on/off 两条路径都有 tests，至少覆盖 unit test 或 integration test 中的主要分支。对于高风险发布，建议再补充 canary、smoke test 或 experiment dashboard 验证。未覆盖双路径测试的 flag，不应进入生产环境。

## 清理流程
flag 达到目标或超过有效期后，应触发清理：确认长期状态、删除死分支、移除配置、更新文档、关闭监控例外。Flag 超过 30 天未清理需告警，并由 owner 解释保留理由与新过期日期。

## 治理机制
建立定期审查 active flags 的节奏，例如每两周 review 一次。审查项包括：是否仍有业务价值、是否有 owner、是否具备退出计划、是否影响可读性。过多嵌套 flag 是设计异味，应记录为重构候选。

## 输出结构
输出到 `docs/feature-flags/[flag-name].md`，包含 Metadata、Usage Pattern、Test Plan、Rollout Plan、Cleanup Plan、Governance Notes。