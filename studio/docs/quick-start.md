# Quick Start（快速开始）

本指南帮助你在最短时间内把 Studio 用起来：建立项目骨架、启动 workflow、配置技术栈，并在统一规则下开始协作。

## 1. 克隆 / 使用模板（Clone or Use Template）

你可以用两种方式开始：

### 方式 A：克隆现有仓库

```powershell
git clone <your-repo-url>
cd <your-repo>
```

### 方式 B：以本 Studio 目录作为模板

- 复制当前目录结构到新项目
- 保留 `studio/`、`design/`、`production/`、`tests/`、`tools/`
- 根据项目类型补充 `src/` 与 CI 配置

## 2. 运行 start workflow

Studio 推荐先进入 `start workflow`，而不是直接写代码。

建议动作：
1. 确认目标（goal）与交付边界（scope）
2. 设定当前阶段到 `production/stage.txt`
3. 在 `production/active.md` 记录当前会话上下文
4. 先阅读 `design/` 中的设计文档
5. 再决定进入 architecture / implementation / testing

如果你的流程引擎支持 workflow 入口，可将 `studio/workflows/pre-production` 视为默认起点。

## 3. 配置技术栈（Configure Tech Stack）

根据项目实际情况补齐以下内容：

- runtime：Node.js / Python / .NET / Go / Java
- package manager：npm / pnpm / pip / uv / dotnet / go
- test runner：Jest / Vitest / Pytest / xUnit / Go test
- formatter / linter：Prettier / ESLint / Ruff / Black / dotnet format
- app shape：CLI / API / Web App / Service / Library

### 推荐最小对齐项

- 入口命令（run command）
- 测试命令（test command）
- 构建命令（build command）
- 环境变量说明（env contract）
- 发布方式（release path）

## 4. 开始工作（Start Working）

开始执行前，先确认以下节奏：

1. **Read design first**：先读设计，再写代码。
2. **Pick current phase**：明确当前是 concept、design、production 还是 release。
3. **Assign the right tier**：由合适层级角色接管任务。
4. **Use collaboration protocol**：遵循 Question → Options → Decision → Draft → Approval。
5. **Capture session state**：把当前状态写入 `production/active.md`。

---

## Your First 30 Minutes（前 30 分钟演练）

### 0-5 分钟：确认目标
- 明确这个仓库要解决什么问题
- 记录目标用户、核心用例、交付时间
- 判断这是新建项目还是已有项目接管

### 5-10 分钟：读关键文档
- 阅读 `studio/docs/coordination-rules.md`
- 阅读 `studio/docs/collaboration-protocol.md`
- 阅读 `studio/docs/context-management.md`
- 浏览 `design/` 中已有设计与约束

### 10-15 分钟：建立执行上下文
- 在 `production/stage.txt` 写当前阶段
- 在 `production/active.md` 写当前任务、假设、阻塞项
- 确认谁负责决策，谁负责执行，谁负责 review

### 15-20 分钟：配置基础命令
- 设定项目启动命令
- 设定测试命令
- 安装并启用 Git hooks
- 确认 README 与项目结构已可被新成员理解

### 20-30 分钟：做第一轮小交付
建议完成一个最小动作：
- 建立项目骨架
- 跑通 hello world / health check
- 写第一个测试
- 补一页设计说明
- 创建第一条可验证的任务

## 快速检查清单（Quick Checklist）

- [ ] 已明确项目目标与范围
- [ ] 已进入 start workflow
- [ ] 已读取设计文档
- [ ] 已记录 session context
- [ ] 已配置技术栈与测试命令
- [ ] 已安装 hooks
- [ ] 已完成第一个最小可验证交付

当以上项目完成后，Studio 就进入可持续推进状态。