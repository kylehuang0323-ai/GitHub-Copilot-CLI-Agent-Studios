---
paths:
  - docs/api/**
  - src/api/**
---
# API 设计规范

API 设计应保持一致、可演进、便于客户端正确使用。接口必须遵循 RESTful 风格，优先使用标准 HTTP 方法表达资源语义，并返回准确的状态码。版本控制统一采用 URL path versioning，例如 `/v1/`、`/v2/`，避免在 header 或参数中混用多套规则。分页策略需要在同一产品域内保持一致，只能明确选择 cursor-based 或 offset-based 方案之一，并定义默认大小、最大大小和排序规则。错误响应必须统一为 `{ code, message, details }` 格式，便于前端和第三方集成稳定处理。每个端点都必须维护对应的 OpenAPI spec，包含参数、鉴权、响应和错误示例，文档与实现要同步演进。

```http
GET /v1/users?cursor=abc123&limit=20 HTTP/1.1
Accept: application/json
```

```json
{
  "code": "user_not_found",
  "message": "User does not exist",
  "details": { "userId": "u_123" }
}
```

```yaml
paths:
  /v1/users:
    get:
      summary: List users
```
