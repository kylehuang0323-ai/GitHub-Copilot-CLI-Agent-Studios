---
name: monitoring-setup
description: "建立日志、指标、追踪与告警一体化的可观测性配置"
category: observability
priority: high
phase: readiness
---

# 监控配置（Monitoring Setup）工作流

可观测性（Observability）设计应在上线前完成，而不是事故后补救。目标是让团队能快速回答三件事：系统现在是否健康、问题发生在哪、为什么发生。建议把日志、metrics、tracing、alerting 和 dashboard 作为同一套交付物管理。

## 1. 日志标准化
统一结构化 JSON logging，最少包含 timestamp、level、service、environment、version、request ID、correlation ID、user/tenant scope、error code。禁止只打印自由文本，避免检索困难。异常日志需包含 stack trace、dependency name、retry count 等上下文。

## 2. 指标定义
采用 RED 方法：Rate、Error、Duration。对 API、job、queue consumer、数据库访问分别定义请求量、错误率、P95/P99 延迟、超时次数、重试次数。补充资源类指标：CPU、Memory、GC、connections、queue backlog。

## 3. 追踪配置
启用 distributed tracing，确保跨 service、message bus、database call 可串联。传播 trace ID/span ID，关键 span 要标注 operation name、dependency、status、duration、error tag。对异步任务特别注意 context propagation。

## 4. 告警规则
基于 SLI/SLO 设计 alert，而非只看机器资源。高优先级告警应直接对应用户影响，例如 success rate 下降、latency 持续超阈、error burst、消费积压。定义触发窗口、去抖（debounce）、抑制（suppression）和升级路径。

## 5. Dashboard 设计
围绕 golden signals：Latency、Traffic、Errors、Saturation。首页放服务总览，二级面板放依赖、发布版本、地区、租户、后台任务。Dashboard 要支持 incident 时 5 分钟内定位问题，而不是展示过多低价值图表。

## 6. 告警路由
明确谁接收什么级别告警：P1 到 on-call phone/Teams，P2 到值班群，P3 到 backlog。将告警按服务 owner、业务域、环境路由，避免全员被噪音打扰。

## 输出物（Output）
- 监控配置文档
- 示例配置文件：logging schema、metric catalog、alert rules、dashboard layout
