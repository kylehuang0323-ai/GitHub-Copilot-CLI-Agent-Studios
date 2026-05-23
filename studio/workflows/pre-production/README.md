# 预生产阶段 Pre-Production

预生产阶段的目标是把“设计正确”转化为“可以执行”。这一步连接 architecture 与 production，是项目从文档驱动走向交付驱动的关键桥梁。团队需要将设计和架构产出拆解成 Epic、Story、Sprint，并同时搭建测试与持续集成基础设施，确保后续开发不是无序冲刺，而是按优先级、风险和节奏推进。

## 阶段目标
建立可执行的 delivery plan：工作项可跟踪、验收标准可验证、CI pipeline 可运行、风险点有 prototype 支撑。预生产阶段不追求功能完整，而追求执行准备度。一个准备充分的团队，在进入 production 后应能稳定地从 backlog 中选择 ready Story 并持续交付。

## 工作流步骤
### 1. create-epics — 创建Epic
根据设计与架构文档，将 MVP 目标组织为若干 Epic。每个 Epic 应围绕业务能力而不是技术层划分，例如 user onboarding、content publishing、payment integration。Epic 需要说明 business value、范围边界、依赖关系、关键风险和 Done Definition，为后续 Story 拆分建立骨架。

### 2. create-stories — 拆分Story
把 Epic 细化为可实现、可测试、可验收的用户故事。每个 Story 建议包含 persona、user intent、acceptance criteria、technical note、dependency 和 estimate。Story 粒度应适合单个 Sprint 执行，避免出现“实现整个后台”这种不可管理条目。若 Story 无法独立验收，通常仍拆分不足。

### 3. test-setup — 测试框架
建立测试基础设施和 CI pipeline，包括 unit test、integration test、lint、build verification、test data strategy 和 quality gate。若项目涉及 API 或 UI，还应明确 contract test、end-to-end test 或 snapshot test 的位置。该步骤的重点是建立可重复、自动化、最小可行的质量保障机制。

### 4. sprint-plan — Sprint规划
规划第一个 Sprint，确定 Sprint goal、容量、优先级、依赖处理顺序和风险缓冲。Sprint 规划应优先选择 architecture runway、核心链路和高不确定性项，而不是只挑容易做的任务。输出中应包含 ready backlog、owner、预计完成标准及 daily sync 节奏。

### 5. prototype — 原型验证
针对关键技术风险做快速验证，例如复杂集成、性能瓶颈、认证方案、AI 能力接入或部署限制。prototype 的目标是降低不确定性，而不是产出可直接上线的代码。需要记录验证问题、实验方法、结果、结论及是否影响技术路线。

## 产出物 Artifacts
- `production/epics/`：Epic 文档、Story 列表、优先级说明。
- `production/sprints/`：Sprint 计划、ready backlog、capacity 与风险清单。
相关测试配置、CI pipeline 定义和 prototype 结果可链接到同阶段文档中，确保执行信息可追踪。

## 协作要求
product owner、engineering manager、tech lead、QA 与 DevOps 需要共同参与。该阶段强调“Definition of Ready”，即没有清晰验收标准、没有依赖说明、没有测试路径的 Story 不应进入 Sprint。准备不足会在 production 中放大为返工、延期和质量问题。

## 退出标准 Exit Criteria
至少 1 个 Epic 已完成 Story 拆分；测试框架与 CI pipeline 已就位；第一个 Sprint 已完成规划并存在 ready backlog；关键技术风险已有 prototype 结论。满足这些条件后，团队才算具备进入稳定开发节奏的基础。
