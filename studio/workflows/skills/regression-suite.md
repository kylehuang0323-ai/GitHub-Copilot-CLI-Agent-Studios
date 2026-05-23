---
name: regression-suite
description: "维护回归测试资产并在关键节点生成回归测试报告"
category: testing
priority: medium
phase: regression
---

# 回归测试

本技能用于管理 regression suite 的生命周期，确保关键历史缺陷、核心业务路径与高风险改动不会在后续迭代中反复回归。它强调测试资产持续维护，而不是等到发布前临时拼凑一轮 full regression。适用于 Sprint 收尾、版本发布、重大 refactor 或高影响 bug fix 后的质量保护活动。

## 核心职责
1. **维护回归测试清单**：建立可追踪的 regression inventory，覆盖关键流程、历史高频问题、跨模块集成场景与关键非功能验证点。
2. **新 bug 修复后自动添加回归 case**：每个被修复的 defect 都应评估是否需要新增 regression case，防止同类问题再次出现。
3. **Sprint 结束前执行 full regression**：对约定范围执行完整回归，并与基线结果对比。
4. **标注 flaky tests**：对不稳定、偶发失败、环境敏感的 case 单独标记，避免污染真实质量结论。
5. **生成回归测试报告**：输出 `tests/regression/regression-report-[date].md`，记录范围、执行结果、失败项、flaky 项与风险结论。

## 输出结构
- Regression Scope
- Suite Inventory Summary
- Newly Added Cases from Bug Fixes
- Execution Result
- Flaky Tests
- Blockers / Known Issues
- Release Recommendation

## 使用原则
回归测试不应无限膨胀。需要定期淘汰重复价值低、维护成本高的 case，同时保留最能反映系统稳定性的测试。对于 flaky tests，不能简单忽略，应追踪 root cause，必要时隔离执行。

## 价值
通过该技能，团队可以把 regression 从“发布前大扫除”变成“持续质量记忆”，让历史问题真正沉淀为可重复验证的保护网。