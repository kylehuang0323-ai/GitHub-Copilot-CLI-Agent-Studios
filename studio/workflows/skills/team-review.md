---
name: team-review
description: "组织多视角并行评审并汇总统一结论的流程"
category: governance
priority: medium
phase: validation
---

# 集体评审（Team Review）工作流

适用于架构评审、security review、performance review、usability review 或重大变更前的 cross-functional review。核心思想是把不同角色的专业判断并行收集，再用统一标准汇总 severity、owner 和 action item，避免只做“人人都看了一遍但没人负责”。

## 1. 确定评审类型
先明确评审主题和目标：架构关注边界、扩展性、依赖耦合；安全关注身份、授权、数据暴露、secret handling；性能关注 latency、throughput、capacity；可用性关注错误路径、恢复能力、可操作性。必要时允许多类型组合。

## 2. 为角色生成 Checklist
- Architect：模块边界、接口契约、failure mode、backward compatibility
- Security reviewer：authN/authZ、input validation、audit trail、least privilege
- Performance reviewer：baseline、load pattern、hot path、cache/database pressure
- QA/Usability reviewer：testability、error message、fallback、operational clarity
Checklist 要求可验证，避免“代码看起来不错”这类主观表述。

## 3. 并行执行评审
各角色基于相同 artifact 工作：设计文档、PR、API spec、运行截图、测试结果、监控方案。并行评审期间集中收集问题，避免评审会现场首次阅读材料。

## 4. 汇总发现
统一按 severity 排列：Critical、High、Medium、Low。每条发现包含问题描述、证据、影响、建议、owner、截止时间。重复问题合并，不同视角的补充证据保留在同一项下。

## 5. 统一报告与行动项
输出结论：Approve、Approve with Conditions、Needs Rework、Reject。对 action items 指定 owner、due date、验证方式和关闭标准。

## 输出物（Output）
- `docs/reviews/team-review-[subject]-[date].md`
