# GitHub Copilot CLI Studio for General Projects

![Agents](https://img.shields.io/badge/agents-3%20tiers-blue)
![Workflows](https://img.shields.io/badge/workflows-7-green)
![Rules](https://img.shields.io/badge/rules-4-orange)
![Templates](https://img.shields.io/badge/templates-0-lightgrey)

一个面向通用软件项目的 GitHub Copilot CLI Studio。它把 **agent coordination、design-first、workflow discipline、context management** 组合成可复用骨架。

## Why This Exists（为什么存在）

很多项目并不缺“能生成代码的 AI”，而是缺少稳定的协作框架：谁决策、谁执行、何时升级、何时并行、上下文放在哪里。这个 Studio 把 AI 定位为 **collaborative system**，不是 autonomous manager：用户掌握目标与关键判断，Agent 负责分析、起草、实现与验证。

## What's Included（包含内容）

| 模块 | 作用 | 说明 |
| --- | --- | --- |
| `studio/docs/` | 规则与方法 | coordination rules、collaboration protocol、quick start、context management |
| `studio/hooks/` | Git 质量闸门 | PowerShell hooks，用于 commit / push 前检查 |
| `studio/roles/` | 角色分层 | Tier 1、Tier 2、Tier 3 的职责结构 |
| `studio/workflows/` | 阶段化流程 | 从 concept 到 release 的工作流目录 |
| `design/` | 设计依据 | architecture、decision、constraints、trade-offs 的 source of truth |
| `production/` | 运行态上下文 | 当前阶段与 handoff 信息 |
| `src/` | 源码区 | 业务实现 |
| `tests/` | 验证区 | unit、integration、e2e 或 smoke tests |
| `tools/` | 工具脚本 | 辅助自动化与项目维护 |

## Studio Hierarchy（层级图）

```text
Tier 1 Directors
└── Tier 2 Leads
    └── Tier 3 Specialists

Decision Flow:
User -> Tier 1 -> Tier 2 -> Tier 3

Escalation Flow:
Specialist -> Lead -> Director -> User
```

关键原则只有三条：
1. **Never skip tiers**：垂直委派不能跨层。  
2. **Consult, don’t bind**：同层可以协商，但不能彼此直接绑定指令。  
3. **Escalate to shared parent**：冲突由共享上级裁决，而不是在下游互相覆盖。  

## Getting Started（快速开始）

### Prerequisites（前置条件）
- Git
- GitHub Copilot CLI
- PowerShell 7+（建议，用于 hooks）
- 你的项目运行时（Node.js / Python / .NET / Go 等）

### 启动步骤
1. 克隆仓库或把本目录作为模板复制到新项目。  
2. 先阅读 `studio/docs/quick-start.md` 与 `studio/docs/collaboration-protocol.md`。  
3. 在 `production/stage.txt` 写入当前 phase。  
4. 在 `production/active.md` 记录当前 session 状态。  
5. 运行 `studio/hooks/install-hooks.ps1` 安装 Git hooks。  
6. 先读 `design/`，再进入实现。  

## Project Structure（项目结构）

```text
.
├─ .github/
├─ design/
├─ docs/
├─ production/
│  ├─ active.md
│  └─ stage.txt
├─ prototypes/
├─ src/
├─ tests/
├─ tools/
└─ studio/
   ├─ docs/
   │  ├─ collaboration-protocol.md
   │  ├─ context-management.md
   │  ├─ coordination-rules.md
   │  └─ quick-start.md
   ├─ hooks/
   │  ├─ install-hooks.ps1
   │  ├─ pre-commit.ps1
   │  └─ pre-push.ps1
   ├─ roles/
   │  ├─ tier1-directors/
   │  ├─ tier2-leads/
   │  └─ tier3-specialists/
   ├─ rules/
   ├─ templates/
   └─ workflows/
      ├─ architecture/
      ├─ concept/
      ├─ design/
      ├─ polish/
      ├─ pre-production/
      ├─ production/
      └─ release/
```

## How It Works（它如何运作）

### 1. Agent coordination
Tier 1 管方向，Tier 2 管拆解，Tier 3 管交付。每个任务都有 owner、升级路径与跨域协调者。

### 2. Collaborative, not autonomous
默认遵循 **Question → Options → Decision → Draft → Approval**。AI 负责支持决策，不替代关键决策。

### 3. Workflow phases first
先判断当前处于 concept、design、production 还是 release，再决定动作，避免在错误阶段高强度实现。

### 4. Context as asset
`production/stage.txt` 与 `production/active.md` 是 handoff 和 session 恢复的核心文件。

## Design Philosophy（设计哲学）

### Domain-Driven Design（DDD）
优先理解 domain language、核心流程、边界上下文（bounded context），避免在业务概念尚未稳定时过早绑定实现结构。

### Clean Architecture
把 domain rules 与 framework details 解耦。接口、应用服务、基础设施各自清楚，让项目在技术栈变化时仍可演进。

### 12-Factor App
对配置、环境、日志、发布、进程模型保持清晰边界，减少“只能在某台机器上跑”的隐式耦合。

### Test-Driven Development（TDD）
不是教条式先写测试，而是强调 **可验证交付（verifiable delivery）**。每一轮工作最好都能留下测试、断言、检查脚本或验收标准，而不是只留下“看起来差不多可以”。

## Customization Guide（如何定制）

1. **替换角色目录**：按团队规模定义 Tier 与职责。  
2. **裁剪 workflow**：可减少 phase，但不要删除 stage 概念。  
3. **更新 hooks**：按语言栈调整测试命令、文件模式、质量规则。  
4. **补充 templates**：把 ADR、design brief、test plan、release checklist 放入 `studio/templates/`。  
5. **绑定 CI/CD**：把本地规则迁移到 GitHub Actions 或其他 CI。  

## License

MIT。可作为内部模板继续扩展；若用于严格生产环境，建议补充安全、合规与审计 policy。