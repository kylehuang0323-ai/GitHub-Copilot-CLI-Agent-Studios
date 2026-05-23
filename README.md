<p align="center">
  <h1 align="center">GitHub Copilot CLI Agent Studios</h1>
  <p align="center">
    Turn a single GitHub Copilot CLI session into a full project development studio.<br/>
    将单个 GitHub Copilot CLI 会话转变为完整的虚拟项目开发工作室。
    <br /><br />
    <strong>25 Roles · 65 Skills · 8 Rules · 8 Templates · 7 Phases</strong>
  </p>
</p>

<p align="center">
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-MIT-blue.svg" alt="MIT License"></a>
  <a href="studio/roles"><img src="https://img.shields.io/badge/roles-25-blueviolet" alt="25 Roles"></a>
  <a href="studio/workflows"><img src="https://img.shields.io/badge/skills-65-green" alt="65 Skills"></a>
  <a href="studio/rules"><img src="https://img.shields.io/badge/rules-8-orange" alt="8 Rules"></a>
  <a href="studio/templates"><img src="https://img.shields.io/badge/templates-8-red" alt="8 Templates"></a>
  <img src="https://img.shields.io/badge/built%20for-GitHub%20Copilot%20CLI-000?logo=github" alt="Built for GitHub Copilot CLI">
</p>

---

## Why This Exists | 为什么存在

**English:**

Building software solo with AI is powerful — but a single chat session has no structure. No one stops you from skipping design docs, hardcoding secrets, or writing spaghetti code. There's no architecture review, no scope check, no one asking "does this actually fit the product vision?"

**GitHub Copilot CLI Agent Studios** solves this by giving your AI session the structure of a real engineering team. Instead of one general-purpose assistant, you get 25 specialized roles organized into a studio hierarchy — directors who guard the vision, leads who own their domains, and specialists who do the hands-on work. Each role has defined responsibilities, escalation paths, and quality gates.

The result: you still make every decision, but now you have a team that asks the right questions, catches mistakes early, and keeps your project organized from first brainstorm to production launch.

**中文：**

用 AI 独立开发软件很强大——但单个聊天会话没有结构。没人阻止你跳过设计文档、硬编码密钥、或写出意大利面代码。没有架构评审、没有范围检查、没人问"这真的符合产品愿景吗？"

**GitHub Copilot CLI Agent Studios** 通过给你的 AI 会话赋予真实工程团队的结构来解决这个问题。你不是和一个通用助手对话，而是拥有 25 个专业角色组成的工作室——总监把控方向、主管负责各自领域、专家执行具体工作。每个角色都有明确的职责、升级路径和质量门禁。

结果：你仍然做所有决策，但现在有一个团队会问正确的问题、尽早发现错误、并让项目从头脑风暴到上线都保持有序。

---

## Table of Contents | 目录

- [What's Included | 包含内容](#whats-included--包含内容)
- [Studio Hierarchy | 工作室层级](#studio-hierarchy--工作室层级)
- [Skills & Workflows | 技能与工作流](#skills--workflows--技能与工作流)
- [Getting Started | 快速开始](#getting-started--快速开始)
- [Project Structure | 项目结构](#project-structure--项目结构)
- [How It Works | 工作原理](#how-it-works--工作原理)
- [Design Philosophy | 设计哲学](#design-philosophy--设计哲学)
- [Customization | 定制指南](#customization--定制指南)
- [Comparison with CCGS | 与 CCGS 对比](#comparison-with-ccgs--与-ccgs-对比)
- [License](#license)

---

## What's Included | 包含内容

| Category 类别 | Count 数量 | Description 说明 |
|---------------|-----------|------------------|
| **Roles** 角色 | 25 | 3 directors + 7 leads + 15 specialists across all domains |
| **Skills** 技能 | 65 | 34 workflow steps + 31 standalone skills covering full lifecycle |
| **Rules** 规则 | 8 | Path-scoped coding standards auto-applied by file location |
| **Templates** 模板 | 8 | Document templates for concepts, designs, ADRs, epics, stories, sprints, bugs, retros |
| **Hooks** 钩子 | 3 | PowerShell git hooks for pre-commit, pre-push validation |
| **Phases** 阶段 | 7 | Concept → Design → Architecture → Pre-Production → Production → Polish → Release |

---

## Studio Hierarchy | 工作室层级

Roles are organized into three tiers, matching how real engineering teams operate:  
角色按三层组织，模拟真实工程团队的运作方式：

```
Tier 1 — Directors 总监层 (Strategic decisions 战略决策)
  product-director     technical-director     project-manager

Tier 2 — Leads 主管层 (Domain ownership 领域负责)
  frontend-lead    backend-lead     data-lead      devops-lead
  qa-lead          design-lead      security-lead

Tier 3 — Specialists 专家层 (Execution 执行)
  ui-developer          ux-engineer           accessibility-specialist
  api-developer         database-engineer     integration-specialist
  data-engineer         ml-engineer           platform-engineer
  sre-engineer          test-engineer         performance-tester
  security-engineer     technical-writer      release-engineer
```

### Key Principles | 核心原则

| Principle 原则 | English | 中文 |
|----------------|---------|------|
| **Vertical Delegation** | Directors → Leads → Specialists. Never skip tiers. | 垂直委派不跨层 |
| **Horizontal Consultation** | Same-tier roles consult but don't bind each other. | 同层协商不绑定 |
| **Conflict Resolution** | Disagreements escalate to shared parent. | 冲突升级到共同上级 |
| **Change Propagation** | Cross-domain changes coordinated by project-manager. | 跨域变更由项目经理协调 |
| **User-Driven** | AI proposes, user decides. Always. | AI 提议，用户决策 |

---

## Skills & Workflows | 技能与工作流

### Workflow Phases | 工作流阶段

| Phase 阶段 | Steps 步骤 | Key Artifacts 关键产出 |
|------------|-----------|----------------------|
| **Concept** 概念 | start, brainstorm, define-scope, tech-selection | project-concept.md, scope-definition.md |
| **Design** 设计 | design-system, api-design, data-model, ux-flow, design-review | design docs, API specs |
| **Architecture** 架构 | create-architecture, architecture-decision, dependency-map, architecture-review | architecture.md, ADRs |
| **Pre-Production** 预生产 | create-epics, create-stories, test-setup, sprint-plan, prototype | epics/, sprints/ |
| **Production** 生产 | dev-story, code-review, story-done, sprint-status, bug-report, retrospective | src/, tests/ |
| **Polish** 打磨 | perf-profile, security-audit, accessibility-review, tech-debt, load-test | review reports |
| **Release** 发布 | release-checklist, changelog, deployment-plan, rollback-plan, launch-checklist | CHANGELOG.md, releases/ |

### Standalone Skills | 独立技能 (31)

**Navigation & Onboarding 导航入门**  
`help` · `project-stage-detect` · `adopt`

**Design & Change 设计变更**  
`quick-design` · `propagate-design-change` · `consistency-check`

**Sprint Management Sprint管理**  
`story-readiness` · `estimate` · `scope-check` · `bug-triage`

**Quality Gates 质量门禁**  
`gate-check` · `qa-plan` · `smoke-check` · `regression-suite` · `test-helpers`

**Operations & Emergency 运维应急**  
`hotfix` · `incident-response` · `runbook` · `monitoring-setup`

**Team Collaboration 团队协作**  
`team-feature` · `team-review` · `team-migration`

**Documentation 文档知识**  
`reverse-document` · `onboard` · `api-changelog`

**Maintenance & Evolution 维护演进**  
`dependency-update` · `refactor` · `feature-flag` · `migration-plan` · `api-review` · `ci-cd-setup`

---

## Getting Started | 快速开始

### Prerequisites | 前置条件

- [Git](https://git-scm.com/)
- [GitHub Copilot CLI](https://docs.github.com/en/copilot/github-copilot-in-the-cli)
- PowerShell 7+ (recommended, for hooks)
- Your project runtime (Node.js / Python / .NET / Go / Rust / Java...)

### Setup | 安装步骤

```bash
# 1. Clone or use as template | 克隆或用作模板
git clone https://github.com/kylehuang0323-ai/GitHub-Copilot-CLI-Agent-Studios.git my-project
cd my-project

# 2. Install git hooks | 安装 Git 钩子
powershell -File studio/hooks/install-hooks.ps1

# 3. Open Copilot CLI | 打开 Copilot CLI
# The .github/copilot-instructions.md is auto-loaded
# .github/copilot-instructions.md 会被自动加载

# 4. Start with the guided onboarding | 用引导式入门开始
# Tell Copilot: "Run the start workflow to begin"
# 告诉 Copilot："按照 start workflow 开始"
```

### Your First 30 Minutes | 前 30 分钟

1. **Copilot reads** `.github/copilot-instructions.md` → understands the studio structure  
   Copilot 读取指令文件 → 理解工作室结构
2. **Run** `project-stage-detect` → identifies where your project is  
   运行阶段检测 → 识别项目当前状态
3. **Follow** the recommended workflow path  
   按推荐的工作流路径前进
4. **Every decision** goes through Ask → Options → Decision → Draft → Approval  
   每个决策都经过 询问 → 选项 → 决策 → 草稿 → 批准

---

## Project Structure | 项目结构

```
.
├── .github/
│   └── copilot-instructions.md    # Master configuration 主配置文件
├── studio/                         # Framework core 框架核心
│   ├── roles/                      # 25 role definitions 角色定义
│   │   ├── tier1-directors/        #   3 directors (product/technical/project)
│   │   ├── tier2-leads/            #   7 domain leads
│   │   └── tier3-specialists/      #   15 specialists
│   ├── workflows/                  # Workflow definitions 工作流定义
│   │   ├── concept/                #   Phase 1: Concept
│   │   ├── design/                 #   Phase 2: Design
│   │   ├── architecture/           #   Phase 3: Architecture
│   │   ├── pre-production/         #   Phase 4: Pre-Production
│   │   ├── production/             #   Phase 5: Production
│   │   ├── polish/                 #   Phase 6: Polish
│   │   ├── release/                #   Phase 7: Release
│   │   ├── skills/                 #   31 standalone skills
│   │   └── workflow-catalog.yaml   #   Master workflow definition
│   ├── rules/                      # 8 path-scoped coding standards
│   ├── templates/                  # 8 document templates
│   ├── hooks/                      # 3 PowerShell git hooks
│   └── docs/                       # Framework documentation
├── design/                         # Design documents 设计文档
│   ├── docs/                       #   System designs, concepts
│   └── architecture/               #   Architecture diagrams
├── docs/                           # Technical documentation 技术文档
│   ├── architecture/               #   Architecture docs
│   └── adr/                        #   Architecture Decision Records
├── production/                     # Production tracking 生产跟踪
│   ├── epics/                      #   Epic definitions
│   ├── sprints/                    #   Sprint plans
│   └── milestones/                 #   Milestone tracking
├── src/                            # Source code 源代码
├── tests/                          # Test suites 测试套件
├── prototypes/                     # Throwaway prototypes 实验性原型
└── tools/                          # Build & pipeline tools 构建工具
```

---

## How It Works | 工作原理

### 1. Collaborative, Not Autonomous | 协作式，非自治

This is **not** an auto-pilot system. The collaboration protocol follows:  
这**不是**自动驾驶系统。协作协议遵循：

```
Ask → Options → Decision → Draft → Approval
询问 → 选项 → 决策 → 草稿 → 批准
```

- AI asks questions before proposing solutions | AI 先提问再提方案
- AI presents 2-4 options with pros/cons | AI 展示 2-4 个带利弊的选项
- User always makes the final call | 用户始终做最终决策
- AI shows drafts before writing | AI 写入前展示草稿
- Nothing gets committed without explicit approval | 未经批准不提交

### 2. Phase-Driven Development | 阶段驱动开发

Every project progresses through 7 defined phases. Each phase has:  
每个项目经过 7 个定义明确的阶段，每个阶段包含：

- **Entry criteria** — what must be true to start this phase | 开始条件
- **Required artifacts** — what must be produced | 必须产出
- **Exit criteria** — what must be satisfied to advance | 推进条件
- **Quality gates** — validation before moving on | 质量验证

### 3. Path-Scoped Standards | 路径作用域标准

Coding rules are automatically applied based on file location:  
编码规则根据文件位置自动适用：

| Path 路径 | Standards 标准 |
|-----------|---------------|
| `src/frontend/**` | Component reusability, accessibility, performance budgets |
| `src/backend/**` | No hardcoding, structured logging, input validation |
| `src/data/**` | Schema versioning, idempotent pipelines, data lineage |
| `tests/**` | Naming conventions, no external dependencies, 80% coverage |
| `docs/**` | Required sections, Mermaid diagrams, examples |
| `prototypes/**` | Relaxed standards, but README required |

### 4. Context Management | 上下文管理

- `production/stage.txt` — current project phase | 当前阶段
- `production/active.md` — session state for handoff | 会话状态
- Design docs are read before implementing | 先读设计再实现
- ADRs are checked before structural changes | 结构变更前查ADR

---

## Design Philosophy | 设计哲学

This framework is grounded in professional software engineering practices:  
本框架基于专业软件工程实践：

| Practice 实践 | Application 应用 |
|--------------|-----------------|
| **Domain-Driven Design** | Understand domain language before binding implementation |
| **Clean Architecture** | Separate domain rules from framework details |
| **12-Factor App** | Clear boundaries for config, env, logs, releases |
| **Verifiable Delivery (TDD)** | Every work increment leaves tests or acceptance criteria |
| **Documentation-First** | Design docs and decisions precede implementation |
| **Shift-Left Quality** | Security, accessibility, performance considered from design phase |

---

## Customization | 定制指南

This is a **template**, not a locked framework. Everything is meant to be customized:  
这是**模板**，不是锁定的框架。一切都可以定制：

| What 项目 | How 方法 |
|-----------|---------|
| **Add/remove roles** | Delete unneeded role files, add new ones for your domains |
| **Modify workflows** | Adjust phases, add/remove steps to match your process |
| **Tune rules** | Edit path-scoped rules for your project's directory structure |
| **Add templates** | Create new templates in `studio/templates/` |
| **Adjust hooks** | Modify PowerShell hooks for your language/framework |
| **Pick your stack** | Update `.github/copilot-instructions.md` technology section |

---

## Comparison with CCGS | 与 CCGS 对比

This project is inspired by [Claude Code Game Studios](https://github.com/Donchitos/Claude-Code-Game-Studios), adapted for general-purpose software development with GitHub Copilot CLI.

| Dimension 维度 | CCGS (Games 游戏) | This Project (General 通用) |
|---------------|-------------------|---------------------------|
| Target 定位 | Game development | Any software project |
| Platform 平台 | Claude Code (.claude/) | GitHub Copilot CLI (.github/) |
| Roles 角色 | 49 (game-specific) | 25 (full-stack general) |
| Skills 技能 | 73 | 65 |
| Rules 规则 | 11 (gameplay/shader/narrative) | 8 (frontend/backend/data/infra) |
| Language 语言 | English | Bilingual 中英双语 |
| Engine Support | Godot/Unity/Unreal | Any framework/stack |

---

## Contributing | 贡献

Contributions are welcome! Feel free to:  
欢迎贡献！你可以：

- Open issues for bugs or feature requests | 提 Issue 报告问题或建议功能
- Submit PRs to improve roles, skills, or templates | 提交 PR 改进角色、技能或模板
- Share your customizations in Discussions | 在 Discussions 分享你的定制方案

---

## License

MIT License. See [LICENSE](LICENSE) for details.  
MIT 许可证。详见 [LICENSE](LICENSE)。

---

<p align="center">
  <em>Built for GitHub Copilot CLI. Inspired by CCGS. Designed for any software project.</em><br/>
  <em>为 GitHub Copilot CLI 构建。受 CCGS 启发。面向任何软件项目。</em>
</p>