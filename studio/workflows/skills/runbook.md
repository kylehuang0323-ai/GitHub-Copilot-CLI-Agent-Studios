---
name: runbook
description: "为服务生成可执行、可值班交接的运维手册"
category: operations
priority: medium
phase: readiness
---

# 运维手册（Runbook）工作流

runbook 的目标是让 on-call、SRE、开发和轮值同学在高压场景下也能按步骤执行，而不是依赖“熟悉系统的人”。内容应强调 actionability：命令、入口、阈值、判断标准、升级条件必须清晰，避免只写背景介绍。

## 1. 系统启动与停止
明确 startup/shutdown pre-check：依赖服务状态、配置文件、secret、网络连通性、数据库连接池。给出标准启动顺序、健康等待时间、失败回退动作，以及停止时的 drain、队列清空、连接释放步骤。若涉及多组件，写出顺序依赖。

## 2. 健康检查方法
定义 health check endpoint、readiness/liveness probe、关键查询、后台任务状态、消息堆积阈值。说明“绿灯”判定标准，例如 HTTP 200、error rate < 1%、队列 backlog 在阈值内、CPU/Memory 在安全区间。

## 3. 常见故障排除
以 decision tree 格式组织：如果服务不可访问，先看 DNS/ingress，再看 pod/process，再看 upstream dependency；如果延迟升高，先看 CPU、GC、DB 慢查询，再看外部 API。每个节点提供观察信号、排查命令和下一步动作。

## 4. 日志与模式
列出日志位置、日志平台、关键字段和常见错误模式，如 timeout、connection reset、deadlock、out of memory、auth failed。建议统一 correlation ID，方便跨服务串联日志。

## 5. 监控与告警
说明核心指标、告警阈值、告警静默规则和误报识别方式。建议最少覆盖 availability、latency、throughput、resource saturation、job failure rate。

## 6. 紧急联系信息
维护 primary owner、secondary owner、值班群、升级路径和外部供应商联系方式。联系人信息要定期校验，避免 runbook 可读但不可执行。

## 7. 定期维护
包括数据库备份验证、日志轮转、证书续期、容量检查、索引维护、过期任务清理。每项维护写清频率、窗口、风险和验收标准。

## 输出物（Output）
- `docs/runbooks/[service-name]-runbook.md`
