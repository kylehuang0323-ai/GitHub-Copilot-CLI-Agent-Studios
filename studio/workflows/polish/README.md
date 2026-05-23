# 打磨阶段 Polish

打磨阶段用于把“可用”提升为“可上线、可承受真实流量、可通过审查”。很多团队在 MVP 完成后急于发布，却忽略性能、安全、可访问性和技术债，最终把问题暴露给用户或运维。Polish 的职责就是系统性补齐这些非功能质量维度，并将剩余风险显性化、可管理化。

## 阶段目标
围绕 performance、security、accessibility、reliability 和 maintainability 做集中评估与改进。此阶段不应无节制地继续加功能，而应优先处理影响发布信心的关键问题。目标是形成一个通过评审、经受测试、具备运维准备度的候选版本，而不是再开启新一轮需求扩张。

## 工作流步骤
### 1. perf-profile — 性能分析
通过 profiling、tracing、benchmark 或 real workload simulation 定位 CPU、memory、I/O、database query 和 network latency 瓶颈。结果应包括基线指标、热点位置、根因假设和优化建议。优化时优先处理影响主链路与高频场景的问题，而非追求所有指标极致化。

### 2. security-audit — 安全审计
执行 OWASP 检查、依赖扫描、secret scanning、权限审查和必要的 penetration testing。重点关注身份认证、授权边界、输入校验、敏感数据保护、日志脱敏和 third-party dependency 风险。审计结果需区分严重等级，并给出处置方案和残余风险说明。

### 3. accessibility-review — 无障碍审查
依据 WCAG 进行键盘可达性、颜色对比、语义结构、屏幕阅读器兼容和状态反馈检查。若是 API 或后台系统，也应考虑错误信息可理解性和操作可恢复性。无障碍不是附加选项，而是面向更广泛用户群的基本质量要求。

### 4. tech-debt — 技术债务
识别并优先排序技术债，包括临时实现、重复代码、缺失测试、复杂依赖、可观测性盲区和难以维护的配置。并非所有技术债都要立即清零，但需要明确哪些必须在发布前处理，哪些可进入后续 roadmap。关键是让债务显性、可解释、可计划。

### 5. load-test — 压力测试
通过并发、峰值、长时运行和故障注入测试验证系统容量与稳定性。输出应包括吞吐、响应时间、错误率、资源利用率和降级行为。若结果不达标，需要回到 performance 或 architecture 层面调整，而不是简单提高基础设施规格掩盖问题。

## 产出物 Artifacts
- `docs/reviews/`：性能报告、安全审计结果、无障碍审查记录、压力测试报告。
- `production/tech-debt.md`：技术债列表、优先级、owner 与处理计划。

## 协作要求
此阶段通常需要 engineering、security、QA、design、operations 多角色协作。所有发现的问题都应被分类为 release blocker、must-fix、should-fix 或 post-release follow-up。分类清晰，才能避免在上线前陷入无穷尽修修补补。

## 退出标准 Exit Criteria
系统达到约定性能目标；安全审计通过且无未处理高危项；关键技术债已处理或有批准的延期计划；关键无障碍问题已关闭；压力测试结果可支撑上线预期。满足这些条件后，项目才具备进入正式发布准备的基础。
