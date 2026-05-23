---
name: smoke-check
description: "在交付后快速验证核心用户路径并输出冒烟测试结果"
category: testing
priority: medium
phase: validation
---

# 冒烟测试

本技能用于在功能交付、合并或部署后执行快速 smoke validation，确认系统核心用户路径仍然可用。它不是完整 regression，而是高价值、短时间、可重复的最小验证集合。适用场景包括 PR 合并后、Sprint demo 前、测试环境部署后或 release candidate 验收前。

## 输入
- 本次交付涉及的功能范围
- 核心用户角色与关键路径
- 可用测试命令、CI pipeline 或手工验证入口
- 环境地址、测试账号与必要数据

## 执行步骤
1. **列出核心用户路径**：选择 3-5 条最能代表业务价值的 happy path，例如登录、创建、查询、提交、审批、导出等。
2. **为每条路径定义验证点**：包括入口是否可达、关键操作是否成功、结果是否正确、错误提示是否合理、数据是否落库或可回读。
3. **执行测试命令**：若 CI 或现有 automated tests 可用，应优先复用；否则执行轻量 manual check，并记录证据。
4. **报告通过/失败**：按路径输出结果、失败位置、影响范围、初步判断与建议动作。

## 输出格式
- Smoke Scope
- Core Paths and Checkpoints
- Command / Method Used
- Pass / Fail Summary
- Blocking Issues
- Recommendation: 可继续 / 需修复后重测

## 使用原则
Smoke test 必须短平快，重点验证“系统是否基本可用”，而不是试图覆盖所有细节。若关键路径失败，应立即升级为 blocker；若非关键项失败但不影响主要演示或验证，可记录为 follow-up issue。

## 成功标准
当所有核心路径通过，且无明显 blocker 时，可认为本次交付通过 smoke check。若路径通过但存在已知风险，应在报告中显式记录，避免团队误以为“全部健康”。