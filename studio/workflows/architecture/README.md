# 架构阶段 Architecture

架构阶段关注系统级蓝图，而不是单个模块的局部最优。它负责确认应用如何部署、模块如何协作、边界如何演进，以及哪些关键技术决策需要长期保留。设计阶段解决“模块怎么做”，架构阶段解决“整个系统如何稳定地做大、做安全、做可运维”。所有重要判断都应形成可追溯记录，而不是依赖个人记忆。

## 阶段目标
建立 system architecture blueprint、Architecture Decision Records、dependency map 与 review baseline。输出既要服务当前 MVP，也要为后续扩展、性能优化、安全审计和运维接入提供依据。架构不是追求复杂，而是确保当前方案在成本、复杂度、可维护性之间达到合理平衡。

## 工作流步骤
### 1. create-architecture — 架构文档
编写系统整体架构文档，说明 runtime topology、主要组件、数据边界、调用链、部署方式、环境划分、可观测性和安全控制点。推荐包含 context diagram、container diagram、deployment view 和 trust boundary。若系统包含外部依赖，还应说明 SLA、故障隔离和 fallback 策略。

### 2. architecture-decision — ADR记录
关键技术决策必须以 ADR 形式记录，例如架构风格、数据库选择、消息机制、身份认证、缓存策略、部署模型。每个 ADR 至少包含 context、decision、alternatives、consequences 与 status。ADR 的价值不在于“证明现在最正确”，而在于解释当时为何这样选，以及未来何时需要 revisit。

### 3. dependency-map — 依赖图
绘制模块、服务、外部系统和基础设施之间的 dependency map。标明同步/异步关系、关键共享资源、单点依赖和跨团队接口。该图帮助识别 coupling、变更影响范围和潜在瓶颈，也能为 release planning、incident analysis 和 test strategy 提供输入。

### 4. architecture-review — 架构评审
从完整性、scalability、security、resilience、operability 五个角度评审。检查是否存在单点故障、数据越权、不可观测链路、无法水平扩展的状态设计，或不合理的 third-party coupling。评审应形成明确结论：接受、接受但附条件、或需返工。

## 产出物 Artifacts
- `docs/architecture/*.md`：系统蓝图、部署视图、依赖图、评审记录。
- `docs/adr/*.md`：按编号管理的 ADR 文档。
推荐建立统一命名，例如 `ADR-001-authentication-strategy.md`，方便检索和引用。

## 协作与治理方式
architect 或 tech lead 应主导架构文档，平台、安全、运维和核心模块 owner 共同参与。架构阶段要特别关注“未来会变的地方”，用扩展点、抽象层或约束规则管理变化，而不是对所有场景过度设计。文档应与 design 输出双向链接，形成 traceability chain。

## 退出标准 Exit Criteria
进入下一阶段前，必须满足：架构文档完整可读；至少有 3 个基础 ADR 已记录并批准；dependency map 已覆盖核心模块和外部依赖；architecture review 通过且无阻塞性高风险问题。完成后，团队应能基于架构边界开展 Epic、Story、CI/CD 与 prototype 验证。
