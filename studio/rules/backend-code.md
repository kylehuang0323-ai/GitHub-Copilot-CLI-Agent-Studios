---
paths:
  - src/backend/**
  - src/api/**
  - src/services/**
---
# 后端代码规范

后端服务必须以可配置、可观测、可恢复为基本要求。所有配置值只能来自环境变量或受版本控制的配置文件，禁止在代码中硬编码数据库地址、密钥、开关或超时。错误处理应采用统一的 Error 类型层次结构，让业务错误、依赖错误和系统错误可被识别、映射并稳定返回。日志必须为结构化 JSON，至少包含时间、级别、事件名与 correlation ID，便于跨服务追踪。数据库操作应优先考虑事务边界与批量查询，避免在循环中逐条访问造成 N+1 查询。输入验证必须在 controller 层完成，在业务服务前就拒绝非法参数，避免污染核心逻辑。

```ts
const config = {
  port: Number(process.env.PORT ?? 3000),
  dbUrl: process.env.DB_URL ?? "",
};
```

```ts
class AppError extends Error {
  constructor(public code: string, message: string, public status = 500) {
    super(message);
  }
}
logger.info({ event: "order.created", correlationId, orderId });
```

```ts
await db.transaction(async (tx) => {
  await tx.orders.insert(order);
  await tx.auditLogs.insert(auditRecord);
});
```
