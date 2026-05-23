---
name: team-migration
description: "协调多角色完成迁移准备、执行、验证与回滚的流程"
category: migration
priority: high
phase: transition
---

# 迁移团队（Team Migration）工作流

适用于数据库迁移、服务拆分、平台迁移、runtime 升级、关键 dependency 替换等高风险变更。迁移成功不只取决于脚本是否可运行，更取决于角色协同、灰度策略、验证机制和 rollback readiness。

## 1. 识别迁移类型
先判断迁移属于 database、service、platform 还是 dependency migration。不同类型关注点不同：数据库看 schema/data compatibility，服务迁移看 traffic cutover，平台迁移看 infra/runtime 差异，依赖迁移看 API behavior 与版本兼容。

## 2. 生成迁移计划
计划至少包含：
- 前置条件：备份完成、容量确认、访问权限、审批、窗口锁定。
- 数据兼容性验证：schema diff、encoding、nullability、default value、历史脏数据处理。
- 灰度策略：canary、shadow traffic、read-only 验证、分租户/分区域切换。
- 回滚触发条件：error rate、data mismatch、latency regression、job failure threshold。
- 验证检查点：启动成功、核心交易通过、监控稳定、下游无异常。

## 3. 任务分配
为开发、DBA、SRE、QA、安全、业务 owner 分配具体任务：脚本审核、备份校验、发布执行、数据核对、用户验收、通知确认。每项任务都要有 owner 和替补 owner。

## 4. Migration 窗口与通知
定义执行窗口、freeze 范围、桥接会议（war room）、通知模板和升级路径。窗口前完成 dry run，窗口中记录 timeline，窗口后确认监控观察期与关闭条件。

## 5. 结束条件
迁移完成后，不仅要验证功能，还要确认告警恢复正常、文档更新、runbook 调整、技术债和后续清理项已入 backlog。

## 输出物（Output）
- `production/migrations/migration-[name].md`
