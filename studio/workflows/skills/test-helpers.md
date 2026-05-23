---
name: test-helpers
description: "为被测模块生成可复用的测试辅助代码与数据构造工具"
category: tooling
priority: medium
phase: test-infra
---

# 测试工具

本技能用于为测试代码生成和维护通用 test helpers，降低测试编写成本并提升可读性、稳定性与复用率。它适合在单元测试、集成测试与契约测试中创建 mock、stub、fake、fixture、factory function、builder 以及 common utilities。输出是实际可复用的测试工具代码文件，而不是仅给建议。

## 输入
- 被测代码模块与依赖关系
- 外部服务、数据库、消息、时间、随机值等副作用点
- 现有测试框架与目录结构
- 常见测试数据模式与重复 setup 逻辑

## 生成步骤
1. **分析依赖**：识别哪些依赖适合 mock，哪些更适合 stub 或 fake。对有状态组件、网络调用、文件系统、clock、UUID 等重点处理。
2. **生成 mock / stub / fake 实现**：mock 用于断言交互，stub 用于固定返回，fake 用于提供轻量可运行替代物。选择必须与测试目标一致。
3. **创建 fixtures 和 factory functions**：为常见实体、请求、响应、事件、用户角色生成默认数据模板，并支持按需 override。
4. **生成测试数据 builder**：通过 builder pattern 处理字段较多、变化频繁的对象，减少测试中的样板代码。
5. **创建 common test utilities**：包括 setup helper、assert helper、time control、reset function、temporary state cleanup 等。

## 设计原则
- 默认值要合理，覆盖最常见 happy path。
- 支持局部覆盖，避免每个测试复制整份对象。
- 命名清晰，与业务语义一致。
- 不把过多业务逻辑塞进 helper，避免 helper 成为隐藏实现。

## 输出要求
结果应以可维护代码文件形式落地，放入约定测试目录，便于未来持续扩展。最终目标是让测试更快编写、更少脆弱、更容易聚焦真正行为验证。