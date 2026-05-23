# Context Management（上下文管理）

Studio 的上下文管理目标是：让 Agent、开发者、Reviewer 在不同时间进入项目时，都能快速恢复到“当前正确状态”，避免重复探索、误判阶段或跳过设计依据。

## 1. 核心文件（Core Files）

### `production/active.md` —— 当前会话状态

该文件用于保存 **current session state**，建议包含：

- 当前目标（current objective）
- 正在进行的任务（in-progress tasks）
- 已完成事项（done）
- 阻塞项（blockers）
- 当前假设（assumptions）
- 下一个动作（next step）

### 更新时机

- 开始一个新会话时
- 完成一个重要里程碑后
- 改变方案或优先级时
- 交接给其他 Agent / 开发者前

## 2. `production/stage.txt` —— 项目当前阶段

该文件只保存一个高信号状态：**项目当前处于哪个 phase**。

推荐阶段示例：
- concept
- design
- pre-production
- production
- polish
- release

### 使用原则

- 任何较大动作开始前，先确认 stage
- stage 改变时，要同步更新相关计划与任务
- 不要在 `design` 阶段按 `production` 节奏盲目扩展代码

## 3. 设计文档优先级（Design-First Priority）

Studio 采用 **design-first** 原则：

> **先读设计，再写代码（Read design before writing code）**

### 优先读取顺序

1. `design/` 中的架构与需求文档
2. `docs/` 中的说明与约束
3. `production/active.md` 当前执行状态
4. 源代码与测试

### 为什么这样做

- 先理解意图（intent），再理解实现（implementation）
- 避免在错误前提上做大量编码
- 减少重复重构与跨团队返工

## 4. Session 恢复策略（Session Recovery Strategy）

当一个会话中断、切换操作者、或跨天继续时，按以下顺序恢复：

### Step 1：读取阶段
先看 `production/stage.txt`，确认项目目前在哪个 phase。

### Step 2：读取当前状态
打开 `production/active.md`，理解：
- 上次做到哪里
- 哪些决定已经做出
- 哪些问题仍待解决

### Step 3：读取设计依据
查看 `design/` 中与当前任务最相关的文档，确认约束与成功标准。

### Step 4：检查工作区
核对最近变更、未完成文件、测试状态、待 review 项。

### Step 5：重建执行计划
用一句话回答下面三个问题：
- 我现在在解决什么？
- 为什么这件事现在优先？
- 我完成后谁会受影响？

## 5. 推荐记录模板（Suggested State Shape）

建议在 `production/active.md` 中维持稳定结构：

```md
## Current Objective
## Current Stage
## Decisions Made
## In Progress
## Blockers
## Next Step
## Handoff Notes
```

统一结构有助于不同 Agent 和成员快速接力。

## 6. 上下文压缩原则（Context Compression Rules）

当上下文过长时，不要机械复制所有细节，而应压缩为：

- 决策（decisions）
- 约束（constraints）
- 风险（risks）
- 待办（next actions）
- 证据位置（source of truth）

换句话说，要保留 **可执行信息**，而不是保留所有历史噪音。

## 7. 交接原则（Handoff Rules）

在交接给其他角色或下一次会话前，至少写清：

- 当前任务边界
- 已验证结果
- 未验证风险
- 哪些文件是 source of truth
- 下一步建议动作

## 8. 结论（Bottom Line）

如果把协作看成接力赛，那么：
- `production/stage.txt` 告诉所有人“我们跑到哪一棒”
- `production/active.md` 告诉所有人“当前这棒正在发生什么”
- `design/` 告诉所有人“为什么要这样跑”

只要持续维护这三类信息，Session 就可以被可靠恢复，团队也能保持稳定节奏。