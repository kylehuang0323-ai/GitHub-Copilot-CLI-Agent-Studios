---
paths:
  - prototypes/**
---
# 原型代码规范

原型代码的目标是快速验证价值，而不是直接成为生产资产，因此允许在限定范围内采用更宽松的工程标准，例如硬编码、简化架构和一次性脚本。但宽松不等于无约束：每个 prototype 必须附带 README，说明问题假设、验证目标、输入输出、已知限制和预期结论，确保团队成员理解它为何存在。原型目录中的实现禁止直接复制到 `src/` 进入正式代码库，进入产品化阶段时必须基于结论重新设计和重写。原型中如需接入外部服务，应优先使用测试账号、伪数据或沙箱环境，并清楚标注哪些行为仅用于演示。原型生命周期不得超过 2 周，到期后应明确升级、归档或删除，避免临时方案长期占用维护成本并被误用为正式系统。若验证结束仍需继续投入，应同步补齐设计文档与迁移计划。

```md
# README
- Hypothesis: users prefer voice onboarding
- Goal: validate completion rate in 5 interviews
- Limitation: hard-coded prompts and local storage only
```

```ts
const DEMO_API_KEY = "demo-only"; // allowed in prototype scope
```
