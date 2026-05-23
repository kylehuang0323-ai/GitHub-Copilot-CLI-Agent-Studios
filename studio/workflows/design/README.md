# 设计阶段 Design

设计阶段负责把概念阶段的方向转化为可实现、可评审、可交接的详细设计。它既包含 software design，也包含 API contract、data model 与 UX flow。目标不是把所有实现细节一次写完，而是为核心模块建立稳定边界，使工程团队可以并行工作，并减少后期返工。设计产出应优先覆盖 MVP 的关键路径，而不是平均用力。

## 阶段目标
通过结构化设计文档明确系统组成、模块职责、接口契约、数据结构和关键用户旅程。每个核心模块都应回答：负责什么、不负责什么、如何与其他模块交互、失败时如何处理、如何被测试。设计文档不仅服务工程实现，也服务未来的 code review、test planning 和 onboarding。

## 工作流步骤
### 1. design-system — 系统设计
为每个核心模块编写 detailed design document。内容建议包含 context、responsibilities、public interface、state management、error handling、dependencies 与 observability。对于复杂模块，可补充 sequence diagram、component diagram 或 state diagram。设计时要刻意识别边界，避免模块“什么都管”。

### 2. api-design — API设计
对外或跨模块接口必须先定义 contract。REST 使用 OpenAPI specs，GraphQL 使用 schema，异步系统需定义 event contracts。每个接口至少说明 request/response、validation rule、error code、authentication、versioning 和 backward compatibility 策略。若 contract 未冻结，开发应避免直接并行编码。

### 3. data-model — 数据模型
定义 ERD、schema definitions 与 data flow diagrams。需要明确主键、关系、索引策略、生命周期、审计字段、缓存边界和隐私数据处理方式。除了静态结构，也要说明数据如何流动：谁写入、谁读取、谁订阅、谁归档。这样可提前发现一致性、扩展性和合规问题。

### 4. ux-flow — 用户流程
针对关键用户旅程设计 interaction flow，至少覆盖 onboarding、主任务路径、异常路径和反馈机制。设计应描述用户在每一步看到什么、能做什么、系统如何响应，以及失败或超时如何告知。UX flow 不必是高保真 mockup，但必须足够清晰，能让产品、设计、开发对体验有一致理解。

### 5. design-review — 设计评审
对所有模块做 cross-module consistency 检查，关注命名一致性、接口风格、数据边界、异常处理、权限模型和可测试性。评审不应只看单个文档质量，更要验证模块组合后是否形成完整系统。所有 open issue 应记录 owner 与 resolution date。

## 产出物 Artifacts
- `design/docs/*.md`：模块设计、API 说明、UX flow、数据设计说明。
- `design/architecture/`：图表、contract 文件、schema、ERD 和 supporting assets。
所有设计文件应可单独阅读，并通过链接形成 traceability，避免信息散落在会议纪要中。

## 协作与质量要求
该阶段通常由 tech lead、architect、designer、backend/frontend owner 联合完成。文档必须支持 review comment 和迭代更新。优先解决核心链路与高风险模块，再扩展到次要模块。若设计无法被开发团队据此拆分任务，说明粒度仍然不足。

## 退出标准 Exit Criteria
所有核心模块设计完成，API 与数据模型具备可执行 contract，关键用户流程清晰可追踪，并通过 design review。评审结论中不得存在阻塞实现的高优先级问题。完成后，团队应能够以设计文档为依据开始 architecture 固化与 pre-production 拆分。
