---
name: dependency-update
description: "扫描依赖现状并生成按风险分批的升级计划"
category: maintenance
priority: medium
phase: planning
---

# 依赖升级

## 目标
此技能用于制定 dependency upgrade plan，兼顾安全性、兼容性与交付节奏。它不是简单执行一键升级，而是先识别风险，再决定批次、验证方式和回滚边界，避免把 routine maintenance 变成 release incident。

## 输入
扫描 `package.json`、`package-lock.json`、`pnpm-lock.yaml`、`requirements.txt`、`poetry.lock`、`go.mod`、`pom.xml` 等依赖文件，并结合 `npm outdated`、`pip-audit`、`go list -m -u`、安全公告或 advisories 结果进行分析。

## 工作流
1. 建立依赖清单，区分 production、dev、build-time、transitive dependency。
2. 检查 outdated dependencies，并收集当前版本、目标版本、release note、security advisory。
3. 按风险评级：Major version 为 high risk，Minor 为 medium risk，Patch 为 low risk，Security advisories 为 urgent。
4. 生成分批升级计划：先安全修复，再 minor，最后 major；必要时按 subsystem 拆分批次，减少 blast radius。
5. 为每批定义测试策略，例如 smoke test、unit test、integration test、build verification、performance baseline。

## 输出结构
输出到 `production/dependency-update-plan.md`。建议章节：Inventory、Urgent Security Fixes、Planned Minor Upgrades、Major Upgrade Candidates、Test Strategy、Rollback Notes。每项依赖需注明 owner、影响模块、升级理由与阻塞因素。

## 决策原则
安全漏洞优先于功能升级；transitive dependency 若有高危漏洞，也应显式记录。Major 升级必须阅读 migration guide 或 changelog，不得仅凭版本号判断风险。若关键框架升级涉及 runtime 或 build chain，需先做 spike 或试验分支验证。

## 完成标准
计划文档能支持团队按批执行升级，清楚知道先做什么、怎么测、哪里风险最高，以及哪些升级必须安排额外验证窗口。