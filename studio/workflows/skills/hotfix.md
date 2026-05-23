---
name: hotfix
description: "生产环境紧急问题的最小化修复与快速发布流程"
category: production
priority: high
phase: response
---

# 热修复（Hotfix）工作流

当 production 出现高影响缺陷、关键交易失败、核心 API 不可用或安全暴露时，立即启动 hotfix workflow。第一步不是直接改代码，而是先确认问题严重度、影响范围、受影响用户、是否存在 workaround，以及是否需要冻结其他发布。建议用 issue、incident channel 和 deployment record 同步信息，避免多人并行修改导致二次风险。

## 1. 严重度确认
- 评估业务影响：收入、合规、可用性、数据完整性。
- 确认范围：单服务、跨服务、单区域、全量用户。
- 判定是否必须立刻修复，还是可通过 feature flag、rollback、流量切换缓解。

## 2. 分支策略
始终从 `main` 或 `production` 当前已部署 commit 创建 `hotfix/<date>-<topic>` 分支，禁止从 feature branch 派生。先记录基线 commit hash，确保后续 cherry-pick、rollback、audit 都可追溯。

## 3. 最小化变更原则
只改“必须改的”代码路径：不顺手重构、不升级 dependency、不改无关命名、不补大范围优化。优先选择低 blast radius 的 fix，例如参数修正、null guard、配置回退、开关调整、单点逻辑补丁。变更前写清假设，变更后保留 diff summary。

## 4. 快速验证
仅运行 targeted tests：受影响模块单元测试、关键集成测试、最小 smoke test。若没有现成测试，至少执行 reproduction case、日志验证、接口探活与关键业务路径检查。验证必须覆盖“问题已修复”和“未引入更大回归”两类结论。

## 5. 紧急部署检查清单
- 配置、环境变量、migration 是否变更。
- 是否需要审批、变更窗口、值班确认。
- 监控面板、日志查询、alert mute 策略是否就绪。
- 发布后 15~30 分钟观察指标：error rate、latency、success rate、queue backlog。

## 6. 回滚方案
部署前必须确认 rollback plan：回退到哪个 build、谁执行、多久内可完成、是否有数据兼容性风险、回滚后需要恢复哪些配置。若修复涉及 schema、cache format 或 message contract，必须额外确认 backward compatibility。

## 7. 事后补充
紧急发布完成后补齐正式测试、RCA、文档、监控规则和预防性改进项。必要时把 hotfix 合并回主干并补 release note，防止后续版本覆盖修复。

## 输出物（Output）
- `hotfix/<date>-<topic>` branch
- 部署清单：变更摘要、验证结果、观察指标、rollback owner、补充事项
