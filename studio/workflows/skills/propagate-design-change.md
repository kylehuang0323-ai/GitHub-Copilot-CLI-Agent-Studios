---
name: propagate-design-change
description: "在核心设计变更后级联更新受影响文档并记录传播过程"
category: 治理
priority: high
phase: design
---

# Propagate Design Change 设计变更传播

## 目的
该 skill 用于处理“设计改了一处，但其他文档还停留在旧版本”的典型问题。当核心 design doc、architecture blueprint、接口契约或关键业务规则发生变化时，它负责做 impact propagation，找出所有受影响文档并提出更新建议，避免需求、实现、测试和发布说明之间出现语义漂移。适用于重命名核心实体、修改模块边界、调整 API contract、更新数据流、改变非功能约束等场景。

## 执行步骤
1. 识别变更来源，明确是哪一个设计文档发生了什么变化。需要提取 change summary：新增、删除、重命名、语义变化、接口变化、约束变化，并确定变更是否属于 breaking change。
2. 扫描所有可能引用该设计的文档集合，包括其他设计文档中的 cross-reference、`docs/adr/` 中的相关决策、`production/epics/` 与 `production/sprints/` 中的实现描述、API 文档中的 endpoint/schema 定义，以及 review 或 release 文档中的依赖说明。
3. 对每个候选文档建立 impact map，标记引用类型：直接引用、间接依赖、术语共享、接口依赖、流程依赖。只有建立依赖类型，后续建议才不会流于“全部都改”。
4. 为每个受影响文档生成 change proposal，说明建议修改的位置、修改原因、预期新表述以及不修改的风险。例如“ADR-002 中仍假设单体部署，而新设计已拆分 worker service”。
5. 逐个确认是否应用变更。对于高风险或跨团队 owner 的文档，应支持 selective apply，而不是默认全量写入。这样既能保持变更一致，也能尊重不同 owner 的审批边界。
6. 将已应用、待确认、拒绝应用的结果记录到 `production/change-log.md`，形成可追踪的 propagation log。日志至少包括变更来源、影响文档、处理状态、时间戳和备注。
7. 完成后输出一个 summary，说明哪些文档已同步、哪些仍存在 drift、哪些后续需要人工 review，确保用户看到的是“传播结果”，而不是一堆扫描痕迹。

## 输入
- 发生变更的设计文档及其 change summary
- 项目中的设计文档、ADR、Epic/Story、API 文档、相关 review 文档
- 可选输入：owner 信息、审批边界、是否允许自动写入

## 输出
输出包括更新后的文档集与 `production/change-log.md` 中的传播日志。若存在未应用项，应在结果中明确列出 residual inconsistency，便于后续补齐。

## 示例
例如用户把订单系统中的 `OrderStatus` 设计从同步状态推进改为 event-driven state transition。该 skill 会检查 ADR 中的消息模型、Epic 中的实现描述、API 文档里的状态字段说明，以及测试设计中的状态流假设，并生成逐项更新建议，最终在 change log 中记录哪些文档已同步到新设计。