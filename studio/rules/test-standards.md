---
paths:
  - tests/**
---
# 测试规范

测试代码应清晰表达意图，并在失败时快速定位根因。命名统一采用 `describe_when_then` 或 `should_verb_condition` 风格，使测试名称直接说明上下文、动作和预期结果。单元测试不得依赖真实外部服务，必须通过 mock、stub 或 fake 隔离网络、数据库、消息队列和时间系统。集成测试应使用 testcontainers 或等效方案创建接近真实的依赖环境，避免因共享测试环境导致结果不稳定。核心业务逻辑的测试覆盖率应不低于 80%，但禁止为了追数字而编写无断言价值的测试。Flaky tests 一旦识别，必须在 3 天内修复、隔离或移除，否则会持续侵蚀团队对测试结果的信任。

```ts
describe("create_order_when_stock_is_available_then_returns_success", () => {
  it("should_create_order_with_reserved_inventory", async () => {
    const inventory = { reserve: vi.fn().mockResolvedValue(true) };
  });
});
```

```ts
const redisClient = { get: vi.fn(), set: vi.fn() };
```

```ts
const postgres = await new PostgreSqlContainer().start();
```
