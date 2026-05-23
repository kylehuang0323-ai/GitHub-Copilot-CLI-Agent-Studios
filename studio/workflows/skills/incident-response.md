---
name: incident-response
description: "生产事件从检测、缓解到复盘的标准响应流程"
category: production
priority: high
phase: incident-management
---

# 事件响应（Incident Response）工作流

用于处理 production incident、严重告警、服务降级、数据异常和安全相关事件。目标不是只“修好”，而是以最短时间恢复服务、保留可审计证据、形成可复用的改进闭环。全程指定 incident commander，统一信息出口，避免多人各自决策。

## Phase 1：检测与确认
收到 alert、用户反馈或 on-call 发现异常后，先确认是否为真实 incident，而非误报。建立 severity classification：`P1` 全站或核心链路不可用；`P2` 关键功能显著受损；`P3` 局部功能异常；`P4` 低风险缺陷或观察项。记录首个发现时间、检测来源、受影响服务、当前症状。

## Phase 2：响应与缓解
优先 mitigation actions，而不是立刻追求完美修复。可选动作包括 rollback、流量切换、feature flag disable、限流、扩容、隔离故障依赖、降级非核心能力。每个动作都要记录执行人、开始时间、结果和剩余风险。同步业务方当前影响与预计恢复时间（ETA）。

## Phase 3：根因分析
服务恢复后开展 5-Why analysis。明确 trigger、contributing factors、检测缺口、流程缺口与设计缺口。根因分析要基于证据：logs、metrics、traces、deploy records、config diff、DB change history，而不是个人推测。

## Phase 4：修复与验证
生成明确修复项：代码修复、配置修复、监控补强、测试补齐、runbook 更新。验证包括 reproduction 消失、关键指标恢复、下游依赖稳定、告警收敛，以及至少一个观察窗口内无复发。

## Phase 5：复盘与改进
产出 post-mortem，包含：Summary、Customer Impact、Timeline、Root Cause、What Worked、What Failed、Action Items、Owners、Due Dates。复盘关注 system improvement，不做 blame。

## 通知矩阵
- P1：on-call、工程负责人、产品负责人、业务 owner、管理层
- P2：on-call、服务 owner、相关开发/测试
- P3/P4：服务 owner 按需同步
如涉及安全、合规、客户承诺，追加 security、legal、support 通知。

## Timeline 记录要求
按分钟记录：发现、升级、缓解、恢复、验证、关闭。统一写入：`production/incidents/incident-[date]-[title].md`，确保后续 audit、复盘和知识沉淀可追踪。

## 输出物（Output）
- `production/incidents/incident-[date]-[title].md`
