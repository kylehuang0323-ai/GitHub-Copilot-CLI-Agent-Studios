# 发布阶段 Release

发布阶段的目标是把候选版本安全、可控地推向真实环境。它不是简单执行 deployment script，而是一次跨职能的运营活动：确认变更范围、校验发布条件、准备回滚、制定沟通方案，并在上线窗口内稳定推进。发布阶段做得好，可以降低事故概率；做得差，则会把前面所有阶段的成果暴露在最后一步的失误中。

## 阶段目标
建立清晰的 release governance，包括 pre-release validation、change visibility、deployment strategy、rollback readiness 和 final launch approval。目标是让团队在“知道自己将发布什么、如何发布、失败时怎么办”的前提下上线，而不是依赖口头经验或临场决策。

## 工作流步骤
### 1. release-checklist — 发布清单
汇总产品、工程、测试、安全、运维等角色的预发布检查项，确认版本冻结范围、关键测试结果、监控配置、告警策略、数据迁移准备和外部依赖状态。Checklist 应可重复使用，并支持勾选、签字或状态记录，避免每次发布都从头询问。

### 2. changelog — 变更日志
基于 git 历史、PR、issue 或 conventional commit 自动生成 CHANGELOG，按 feature、fix、breaking change、known issue 分类。变更日志既服务外部沟通，也帮助内部确认本次版本真正包含哪些变化。对于有风险的变更，应附上影响范围或使用提示。

### 3. deployment-plan — 部署方案
明确采用 blue-green、canary 或 rolling deployment 策略，并说明适用原因、流量切换方式、监控观察窗口、负责人和依赖资源。若涉及数据库 schema 变更、缓存预热或 feature flag，也必须写入计划。部署方案的核心是降低不可逆风险并提高可观测性。

### 4. rollback-plan — 回滚方案
针对部署失败、关键指标恶化、数据异常、外部依赖故障等场景定义回退策略。说明触发条件、回滚步骤、数据恢复方法、决策人和沟通路径。没有经过演练或至少经过桌面推演的 rollback plan，通常不能视为真正可用。

### 5. launch-checklist — 上线清单
在正式切流前做最后确认，包括 release owner 在位、监控 dashboard 就绪、support channel 打开、stakeholder 通知完成、feature flag 状态正确、回滚入口可用。上线清单应简短但关键，帮助团队在高压力时刻保持一致动作。

## 产出物 Artifacts
- `production/releases/`：发布计划、检查清单、上线记录、回滚记录。
- `CHANGELOG.md`：版本变更日志。

## 发布治理要求
发布应有明确 owner、时间窗口和 communication plan。重要版本建议保留 go/no-go checkpoint，并在发布后进行 post-release monitoring。若发生 incident，应把结论回流到 architecture、production 或 polish 阶段，而不是只在发布日临时修补。

## 退出标准 Exit Criteria
所有清单通过；部署方案已确认并可执行；回滚方案就位且团队知晓触发条件；CHANGELOG 完整；发布后监控稳定且无阻塞问题。只有当团队既能顺利上线，也能在异常时安全回退，发布阶段才算真正完成。
