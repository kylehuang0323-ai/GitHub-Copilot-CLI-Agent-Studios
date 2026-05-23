---
name: story-readiness
description: "检查Story是否已达到可进入开发的就绪状态"
category: planning
priority: high
phase: readiness
---

# Story就绪检查

本技能用于在开发启动前执行 Story Readiness Review，避免团队在需求不清、依赖未解或方案未定的情况下直接进入 implementation。目标不是机械打勾，而是给出可执行的 readiness verdict，帮助 Product Owner、Tech Lead 与 Delivery Owner 快速判断该 story 应继续开发、暂停等待，还是补充澄清。

## 输入
- story 描述、business goal、scope
- 验收标准 Acceptance Criteria
- 上下游 dependency 列表
- 技术方案、设计说明、接口约束
- 估算结果与 owner 信息

## 检查步骤
1. **验收标准明确**：优先检查是否采用 Given / When / Then 格式；若未采用，也要确认 trigger、行为与 expected result 清楚，不能只写“支持”“优化”“完善”等模糊词。至少能让 QA 根据文字直接设计 test case。
2. **依赖已完成或无阻塞**：确认前置 story、API、schema、environment、权限、第三方系统是否 ready。若存在 open dependency，需判断其是否真正 block 当前 story。
3. **技术方案已确认**：检查 architecture approach、接口边界、异常处理、非功能需求是否已被关键干系人确认，不能把重大设计决策留到编码中途再临时拍板。
4. **相关设计文档已就绪**：包括 PRD、UI/UX、API contract、data model、sequence 或流程说明。文档不必冗长，但必须足以支撑开发和测试对齐理解。
5. **估算已完成**：确认已有 sizing、假设与风险说明，避免“先做再说”。

## 判定规则
- **READY**：关键信息完整，无实质性 blocker，团队可进入开发。
- **BLOCKED**：存在明确阻塞，如依赖未完成、设计缺失、方案未定。
- **NEEDS_CLARIFICATION**：可以理解大方向，但验收标准、边界或假设仍不够清晰。

## 输出格式
- Verdict: READY / BLOCKED / NEEDS_CLARIFICATION
- Findings: 按“已满足 / 缺失 / 风险”分组
- Blocking Items: 列出 owner 与 next action
- Recommendation: 继续开发、补充文档、召开 clarification session 或拆分 story

## 使用原则
如果某项信息缺失但不影响首个开发增量，可标记为 conditional note；若会影响开发方向、测试定义或交付承诺，则必须升格为 blocker。最终输出应帮助团队形成一致预期，而不是只生成形式化清单。