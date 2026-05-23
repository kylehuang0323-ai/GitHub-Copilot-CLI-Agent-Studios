---
name: migration-plan
description: "为数据库或系统迁移生成兼容性、执行与回滚方案"
category: migration
priority: high
phase: planning
---

# 数据迁移

## 目标
此技能用于生成 database/system migration plan，适用于 schema change、data migration、platform migration 等场景。重点是兼容性分析、切换策略、验证方式与 rollback 设计，避免只写“执行脚本后上线”这种不可操作方案。

## 评估范围
首先判断迁移类型：是 schema 结构变化、数据重排、存储引擎替换、平台迁移，还是多者组合。随后识别依赖面：读路径、写路径、离线任务、报表、缓存、下游 consumer、监控与权限配置。

## 兼容性分析
必须做向前兼容性分析：新代码能否读取旧数据、缺失字段如何处理、fallback 是否存在。还要做向后兼容性分析：旧代码能否读取新数据、新字段是否可忽略、双版本并存时是否会破坏 contract。兼容性不明时，不能直接选择 Big bang。

## 迁移策略选择
根据风险选择策略：Big bang 适合小规模且可停机窗口明确的迁移；Dual-write 适合逐步切换写路径；Shadow 适合先旁路验证新系统结果；Expand-Contract 适合 schema 演进与多版本兼容。每种策略都要说明前提、成本和失败模式。

## 执行与验证
生成迁移脚本需求，定义数据抽取、转换、幂等性、重试、审计日志和运行窗口。设计数据验证方法，如 row count、checksum、sampling、业务指标对比、读写一致性检查。关键指标必须在切换前后可观测。

## 回滚方案
回滚要明确触发条件、时间窗口、数据恢复路径、是否需要反向脚本，以及 rollback 后如何处理已经写入的新格式数据。还应说明谁有权触发回滚、回滚期间的只读或限流策略，以及对上下游系统的通知方式。没有可靠回滚时，必须定义 stop-the-line 决策机制。

## 输出结构
输出到 `docs/migrations/migration-[name].md`，包含背景、兼容性分析、策略选择、脚本需求、验证方案、回滚方案、风险清单与里程碑。