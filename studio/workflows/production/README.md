# 生产阶段 Production

生产阶段是将规划转化为可运行软件的核心执行期。这里的重点不是“尽快写完代码”，而是以 Story 为最小交付单位，持续完成开发、测试、评审、集成和验收。团队应维持稳定节奏：选择 ready Story、实现、验证、合并、跟踪缺陷，再用 Sprint 节奏对齐范围与进度。所有活动都要围绕 MVP 完成度和质量门禁展开。

## 阶段目标
在受控流程中完成所有 MVP Story，实现可部署、可测试、可维护的产品增量。阶段内需要保证架构合规、代码质量、测试覆盖和缺陷管理同步推进，而不是把质量工作拖到最后。生产阶段的成功标准不是提交数量，而是高质量地关闭用户价值条目。

## 工作流步骤
### 1. dev-story — 开发Story
从 ready backlog 中选取下一个 Story，先确认 acceptance criteria、依赖和测试策略，再进入编码实现。开发过程中应遵循既定 architecture、coding standard 和 observability 要求。若发现 Story 范围超出预估，应及时拆分或回退到 backlog refinement，而不是静默扩张。

### 2. code-review — 代码评审
评审聚焦 architecture compliance、correctness、security、testability 和 maintainability。Review 不只是找语法问题，更要确认实现没有绕开设计边界、没有引入隐性耦合、没有漏掉异常路径和监控埋点。必要时要求补充 test case 或文档更新。

### 3. story-done — Story完成
在关闭 Story 前验证所有 acceptance criteria，包括功能行为、测试结果、回归影响、文档同步和 demo 准备。Done Definition 应至少包括代码合并、关键测试通过、相关文档更新、未解决问题已记录。没有完成验证的代码不能仅因“已写完”而算 done。

### 4. sprint-status — Sprint状态
定期生成快速进度快照，检查 burn-down、blocked items、scope change、质量趋势和依赖风险。Sprint status 不是形式化汇报，而是帮助团队判断：是否需要调整优先级、削减范围、补充资源或升级风险。保持透明可降低后期 surprise。

### 5. bug-report — Bug报告
对发现的问题进行记录、分类和优先级排序。至少区分 blocker、critical、major、minor，并说明复现步骤、影响范围、预期行为和实际行为。Bug 管理要与 Story 验收联动，避免“功能完成但缺陷无人认领”。

### 6. retrospective — 回顾会
在 Sprint 结束后复盘流程、质量、协作和工具问题。输出应包含 keep、problem、action item 与 owner。回顾会的价值在于推动下一轮改进，例如缩短 review cycle、优化 test data、减少 flaky test，而不是停留在泛泛讨论。

## 产出物 Artifacts
- `src/`：实现代码。
- `tests/`：单元、集成、端到端或 contract tests。
- `production/sprints/`：Sprint 状态、缺陷追踪、回顾记录。

## 执行原则
生产阶段建议坚持 small batch、continuous integration 和 fast feedback。每次合并都应尽量保持可发布状态。若高优先级 Bug 持续堆积，说明节奏已失衡，需要暂停新增功能，优先恢复质量基线。

## 退出标准 Exit Criteria
所有 MVP Story 完成且符合 Done Definition；相关测试通过；不存在阻塞发布的 blocker Bug；Sprint 记录完整可追踪。达到这些条件后，项目可以进入 polish 阶段，系统性处理性能、安全、无障碍和技术债问题。
