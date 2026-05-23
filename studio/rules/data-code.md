---
paths:
  - src/data/**
  - src/pipelines/**
  - src/ml/**
---
# 数据与机器学习代码规范

数据相关代码必须优先保证可追溯、可重复和可审计。所有数据 schema 都要明确版本号，并记录字段变更原因、兼容策略与迁移方式，避免下游任务在静默变化中失效。Pipeline 必须设计为幂等，同一批输入重复执行不能产生重复写入或不一致结果。每个数据转换步骤都应有单元测试覆盖，至少验证字段映射、边界值、空值和异常格式处理。ML 实验必须记录超参数、训练数据版本、随机种子和关键指标，确保结果可复现。涉及个人、业务或受监管数据时，必须先脱敏再用于分析、训练或导出，禁止在日志和样例中暴露敏感值。

```python
SCHEMA_VERSION = "v2"
record = {"schema_version": SCHEMA_VERSION, "user_id": user_id}
```

```python
def run_pipeline(batch_id: str) -> None:
    if output_exists(batch_id):
        return
    transform_and_write(batch_id)
```

```python
mlflow.log_params({"lr": 0.001, "epochs": 20})
mlflow.log_metrics({"f1": 0.91})
masked_email = "u***@example.com"
```
