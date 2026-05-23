---
name: consistency-check
description: "跨设计、ADR 与 API 文档识别命名、接口与职责不一致"
category: 审查
priority: high
phase: architecture
---

# Consistency Check 一致性检查

## 目的
该 skill 用于在 design、architecture、ADR、API spec、story 文档逐渐增多后，系统性验证它们是否仍在描述同一个系统。很多项目的问题不是缺文档，而是文档之间互相矛盾：同一实体多个名字、接口输入输出对不上、模块职责重复、数据流在上游与下游之间断裂。该 skill 的任务就是把这些 inconsistency 显性化，并按严重度排序，供团队在进入 implementation、integration 或 release 前集中修复。

## 执行步骤
1. 收集所有相关文档，至少包括 `design/docs/`、`docs/architecture/`、`docs/adr/`、API 定义、关键 Epic/Story，以及必要时的测试设计文档。若文档很多，应先按主题或模块分组，避免比较维度过于分散。
2. 从文档中提取关键定义：实体/模型命名、API endpoint 与 HTTP method、request/response 字段、数据类型、模块职责、事件名称、边界条件与 ownership。提取时应保留来源位置，便于后续回溯。
3. 建立交叉对比矩阵。对于同一概念，比较命名是否统一；对于接口，比较调用方与被调方是否描述一致；对于数据流，比较上游输出是否能被下游消费；对于职责，比较是否存在 overlapping ownership 或空白责任区。
4. 识别不一致并分类：命名冲突、接口不匹配、数据流断裂、职责重叠、版本漂移、约束冲突。每类问题都要给出 evidence，而不是只说“可能不一致”。
5. 按严重度排序。会导致实现错误、集成失败或错误测试的列为 high；主要影响理解与可维护性的列为 medium；纯表述差异但语义接近的列为 low。排序后应先给用户看最值得修的前几项。
6. 生成一致性报告，写入 `docs/reviews/consistency-report-[date].md`。报告应包含 summary、scope、findings、severity、evidence、recommended fix 和 follow-up owner suggestion。
7. 若可能，附带 remediation guidance，例如建议统一术语字典、指定 source of truth、补充 ADR 或回写 API spec，帮助团队把检查结果转化为行动。

## 输入
- 设计文档、ADR、API 定义、Epic/Story、相关测试设计
- 可选输入：术语表、模块 owner、已知争议点、目标发布日期

## 输出
输出为 `docs/reviews/consistency-report-[date].md`。该报告是一个结构化 review artifact，可用于设计评审、架构评审、pre-release quality gate 或跨团队对齐会议。

## 示例
例如 design doc 中使用 `WorkspaceMember`，API 文档写成 `ProjectUser`，而 ADR 又把同一角色称为 `Collaborator`，同时字段定义还不一致。该 skill 会把它识别为高优先级命名与接口漂移问题，列出来源位置、冲突内容和统一建议，帮助团队在编码继续扩散前完成修正。