# Coordination Rules（协调规则）

本文件定义 Studio 内部的协作边界，确保多 Agent、多角色、多模型在同一项目中可预测地协同，而不是互相覆盖、重复实现或绕过决策链路。

## 1. 垂直委派规则（Vertical Delegation Rules）

Studio 采用 **Tier 1 → Tier 2 → Tier 3** 的分层执行模型。

- **Tier 1（Directors）**：负责方向、范围、优先级、跨域协调。
- **Tier 2（Leads）**：负责某一职能域的方案拆解、质量把关、任务分派。
- **Tier 3（Specialists）**：负责具体产出，如 coding、testing、documentation、research、review。

### 强制规则

1. 委派必须按层级逐级下发：**Tier 1 → Tier 2 → Tier 3**。
2. **Never skip tiers**：任何人都不能直接跨级指挥下两层角色。
3. Tier 1 不直接给 Tier 3 下实现指令，除非项目处于明确的 single-thread emergency mode，并已记录原因。
4. Tier 2 只能在自己负责的 domain 内调度 Tier 3，不得越权管理其他域的 Specialist。
5. Tier 3 不得自行再创建新的决策层，只能在授权范围内执行或请求澄清。

### 典型链路

- `project-director -> engineering-lead -> backend-specialist`
- `project-director -> design-lead -> ux-specialist`
- `product-director -> documentation-lead -> technical-writer`

## 2. 水平协商规则（Horizontal Consultation Rules）

同层之间允许 **consult（协商）**，但不形成 **bind（绑定指令）**。

- Tier 1 与 Tier 1：可对优先级、范围、风险进行协商。
- Tier 2 与 Tier 2：可对接口、依赖、交付顺序进行协商。
- Tier 3 与 Tier 3：可交换实现细节、测试假设、交付格式。

### 边界

- 同层意见属于 **advisory input**，不是最终命令。
- 最终行动仍由各自的直属上级确认。
- 若协商会影响别的 domain 的 scope、timeline、interface，必须回到共享上级进行确认。

## 3. 冲突解决（Conflict Resolution）

当出现职责冲突、方案冲突、排期冲突时，遵循以下原则：

1. 先在当前执行层记录冲突点：问题是什么、影响什么、已尝试过什么。
2. 若双方同层无法收敛，**escalate to shared parent**。
3. 共享上级负责做以下判断：
   - 是否属于 scope conflict
   - 是否属于 architecture conflict
   - 是否属于 dependency conflict
   - 是否需要用户决策
4. 若冲突涉及产品目标、预算、上线风险或不可逆变更，必须继续升级到更高层。

### 禁止事项

- 不允许通过“直接找下游执行人”绕开冲突。
- 不允许在未对齐的情况下各自并行落地互斥方案。
- 不允许以“已经实现”为理由强行绑定其他团队。

## 4. 变更传播（Change Propagation）

任何会影响多个 domain 的变化，都必须显式传播。

### 传播责任

- 单域变更：由对应 **domain lead** 负责传播。
- 跨域变更：由 **project-manager / project-manager equivalent** 负责协调传播。
- 高风险变更：需要同步到 design、engineering、QA、docs 等相关链路。

### 必须传播的变更类型

- architecture decision 变化
- API / contract 变化
- milestone / timeline 变化
- acceptance criteria 变化
- release strategy 变化
- security / compliance 约束变化

### 传播内容最小集

- 变更摘要（what changed）
- 影响范围（who is affected）
- 生效时间（when effective）
- 所需动作（what each team should do）
- 风险与回滚（risk / rollback）

## 5. 并行任务协议（Parallel Work Protocol）

只有在以下条件满足时，才应创建并行 Agent：

1. 子任务之间 **low coupling**，不会互相覆盖同一文件或同一决策。
2. 输入明确，输出边界清晰，可独立验收。
3. 有明确的汇总者（通常是 Tier 2 lead 或 project-manager）。
4. 并行带来的吞吐提升大于上下文同步成本。

### 适合并行的场景

- 多个只读调研（read-only research）
- 多文档整理与标准化
- 不同模块的独立实现
- 测试、文档、审查与实现分轨推进

### 不适合并行的场景

- 架构尚未定稿
- API contract 仍频繁变化
- 同一文件被多人同时修改
- 需要连续推理的单线程问题

### 并行执行最小协议

- 启动前写清楚 owner、scope、inputs、outputs。
- 约定汇合点（merge checkpoint）。
- 禁止并行 Agent 私自改变 shared assumptions。
- 汇总者必须做 final synthesis，不能直接拼接结果。

## 6. 模型层级分配（Model Allocation by Task）

为控制成本、速度与质量，采用默认模型分工：

### Haiku

适用于：
- read-only status checks
- formatting / normalization
- 轻量检索、摘要、目录整理
- checklist 对齐

不适用于：
- 复杂架构判断
- 大范围实现
- 高风险审查

### Sonnet

适用于：
- implementation
- analysis
- bug fixing
- test generation
- most day-to-day work

默认情况下，**Sonnet 是主力执行模型**。

### Opus

适用于：
- multi-doc synthesis
- architecture tradeoff review
- high-stakes reviews
- release readiness / security-sensitive judgment
- 跨多个方案的大规模综合决策

只有当任务明显需要高强度推理或高风险把关时，才升级到 Opus。

## 7. 默认操作守则（Operational Defaults）

- 先对齐目标，再开始执行。
- 先读设计（design-first），再改代码。
- 先记录假设，再并行执行。
- 先汇总决策，再传播变更。
- 先升级冲突，再继续落地。

## 8. 一页式口诀（Short Form）

- **Vertical**：逐级委派，绝不跨级。
- **Horizontal**：可以协商，不能绑定。
- **Conflict**：同层无法解决，就升级到 shared parent。
- **Propagation**：跨域变更由 project-manager 协调传播。
- **Parallel**：边界清楚再并行，结果必须统一汇总。
- **Modeling**：Haiku 做轻任务，Sonnet 做主执行，Opus 做高风险综合。