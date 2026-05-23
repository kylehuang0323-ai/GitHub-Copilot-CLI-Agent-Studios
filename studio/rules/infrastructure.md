---
paths:
  - infra/**
  - deploy/**
  - .github/workflows/**
---
# 基础设施与交付规范

基础设施变更必须具备可审计、可复制和可回滚能力。所有环境资源都应通过 Infrastructure as Code 管理，禁止在控制台中进行无法追踪的手工配置。Secrets 必须存储在 vault、密钥管理服务或受控机密系统中，严禁以明文写入仓库、脚本或流水线变量。环境差异需要通过代码和配置显式表达，确保任何改动都能通过 git diff 追溯。CI/CD pipeline 至少包含 lint、test 与 security scan，且失败时必须阻断发布。部署流程必须支持回滚，并验证数据库迁移、配置切换与应用版本之间的兼容性，避免只能前进不能撤回的风险。

```yaml
jobs:
  ci:
    steps:
      - run: npm run lint
      - run: npm test
      - run: npm audit --production
```

```hcl
resource "azurerm_key_vault_secret" "db_password" {
  name  = "db-password"
  value = var.db_password
}
```

```yaml
strategy:
  rolling:
    maxUnavailable: 1
```
