# 概念阶段 Concept

概念阶段的任务不是急着写代码，而是把“为什么做、为谁做、先做什么”讲清楚。这个阶段适用于刚启动的新项目，也适用于方向模糊、需求经常变化、团队对目标理解不一致的项目。交付重点是形成共享认知：明确目标用户、核心问题、产品价值、MVP边界，以及支撑这些判断的技术方向。所有讨论都应沉淀为可追踪文档，而不是停留在 chat 或 whiteboard 上。

## 阶段目标
本阶段以 product vision、problem statement 和 initial technical direction 为核心。团队需要从用户场景出发，用 user persona、value proposition canvas、competitive analysis 等方法验证项目值得做、适合做、现在做。完成后，产品、设计、工程三方应能用一致语言描述：目标用户是谁、关键痛点是什么、MVP 包含什么、不包含什么、首选技术栈为何。

## 工作流步骤
### 1. start — 引导式入门
先检测项目状态：是否已有 repo、需求文档、原型、PoC 或历史版本；再询问用户当前处于 idea、validation、MVP planning 还是 redesign 阶段。输出应包含当前假设、已知限制、关键未知项和建议的下一步。若发现项目信息缺失，应建立 assumption list，避免后续讨论失焦。

### 2. brainstorm — 头脑风暴
使用用户画像、价值主张画布和竞品分析探索方向。至少覆盖 primary persona、使用场景、替代方案、差异化优势、关键成功指标。建议把想法拆成 problem、solution、benefit、risk 四类，并用 impact vs effort 做初步优先级排序，避免把“功能愿望清单”误当成战略方向。

### 3. define-scope — 范围定义
将 brainstorm 结果收敛成 MVP scope。明确 must-have、should-have、nice-to-have；写清核心功能、非功能需求、约束条件和 out of scope。非功能需求至少覆盖 performance、security、availability、compliance、maintainability。此步骤的输出必须能支持后续 story breakdown，而不是抽象口号。

### 4. tech-selection — 技术选型
基于需求和团队能力推荐技术栈。评估维度包括 delivery speed、人才匹配、hosting model、integration complexity、scalability、cost 和 observability。技术选型不追求“最新”，而追求对 MVP 最合适。需要同时记录 trade-off，例如为何选择 monolith 而不是 microservices，或为何优先 Web app 而不是 native app。

## 产出物 Artifacts
- `design/docs/project-concept.md`：沉淀问题定义、用户画像、价值主张、竞品观察、产品愿景。
- `design/docs/scope-definition.md`：沉淀 MVP 范围、优先级、非功能需求、技术假设、风险与边界。
产出物应具备版本信息、作者、更新时间和关键假设，便于后续 design 与 architecture 阶段引用。

## 协作与评估方式
建议由 product owner 主导，engineering lead 与 designer 共同参与。评审时重点看三件事：是否真正围绕用户问题、范围是否足够聚焦、技术路线是否能支撑快速验证。若团队无法用一句话描述产品价值，或无法列出前三个成功指标，说明概念仍不成熟，应继续回到 brainstorm。

## 退出标准 Exit Criteria
满足以下条件方可进入下一阶段：一，存在明确的产品愿景与目标用户描述；二，MVP 范围及 out of scope 已确认；三，技术栈已经选定，并记录主要 trade-off；四，关键风险和未知项已形成可追踪列表。最终结果应让团队可以无歧义地回答“做什么、先做什么、为什么这样做”。
