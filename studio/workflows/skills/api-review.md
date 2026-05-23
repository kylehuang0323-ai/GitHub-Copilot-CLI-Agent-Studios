---
name: api-review
description: "按统一规范对 API 设计进行合规性与一致性评审"
category: architecture-review
priority: high
phase: review
---

# API评审

## 目标
此技能用于执行 API design compliance review，帮助团队在设计阶段发现 RESTful、版本化、安全性与一致性问题。评审重点是 contract quality、consumer experience 与长期演进成本，而不是只检查字段命名是否好看。

## 评审维度
1. RESTful 规范检查：HTTP methods 是否语义正确，resource naming 是否稳定清晰，status codes 是否匹配成功与错误场景。
2. 版本策略检查：URI versioning、header versioning 或 media type versioning 是否一致，breaking change 是否遵循既定策略。
3. 错误格式一致性：错误码、message、details、trace id、validation error 结构是否统一。
4. 分页方案一致性：page/size、cursor、next token 的约定是否在同类接口中保持一致。
5. 认证/授权模式检查：authN、authZ、scope、tenant boundary、least privilege 是否明确。
6. 幂等性检查：POST/PUT/PATCH 的 retry 行为、idempotency key、重复提交处理是否清晰。
7. Rate limiting 策略：限流粒度、返回头、超限响应、客户端退避建议是否定义。
8. OpenAPI spec 完整性：schema、example、enum、error response、security scheme、deprecation 标记是否齐全。

## 输出要求
输出 API review 报告，按 Must fix、Should fix、Nice to have 分级。每项问题需包含证据、影响、建议修正方向和可能的 consumer 风险，不做纯主观评论。

## 评审原则
优先保证一致性、可预测性与可演进性。若某接口因历史兼容需要偏离规范，应在报告中记录 rationale，而不是简单判定错误。对外部 public API 要比内部 service API 采用更严格标准。

## 完成标准
报告能直接用于 design review 或 API governance 会议，帮助团队形成明确整改清单与后续跟踪项。