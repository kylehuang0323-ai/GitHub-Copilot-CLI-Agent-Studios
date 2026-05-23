---
name: ci-cd-setup
description: "根据项目语言与部署目标设计完整的 CI/CD pipeline 配置"
category: devops
priority: high
phase: setup
---

# CI/CD配置

## 目标
此技能用于为项目设计并生成可落地的 CI/CD pipeline。目标不仅是“能跑通”，而是建立从 commit 到 deployment 的质量闸门，使 build、test、security scan 与 release governance 成为标准流程。

## 评估输入
先评估项目需求：语言/框架、package manager、构建产物、测试层级、部署目标、分支策略、环境数量、发布频率、合规要求。根据团队生态选择平台，如 GitHub Actions、Azure DevOps 或其他企业 CI 系统，并说明选择理由。

## Pipeline 设计
标准 pipeline 应包含：Build stage、Lint + format check、Unit tests、Integration tests、Security scan（SAST/SCA）、Build artifacts、Deploy to staging、Smoke tests、Deploy to production（manual gate）。如项目存在容器镜像、基础设施模板或移动端构建，也应扩展对应 stage。

## 配置原则
每个 stage 要定义 trigger、依赖关系、缓存策略、失败退出条件和 artifact 保留策略。部署阶段要区分环境变量、approval gate、并发控制与 rollback 入口。对于长时间运行的测试，建议采用 matrix、sharding 或按路径触发，缩短 feedback loop。

## Secrets 与环境管理
必须定义环境变量和 secrets 管理方案，避免明文写入配置文件。说明 secret 来源、轮换策略、最小权限、环境隔离和本地开发替代方案。生产部署凭据必须绑定环境级权限与审计日志。

## 输出要求
输出 `.github/workflows/ci.yml` 或对应 CI 配置，并附带简要说明文档，解释各 stage 目的、触发条件、必要 secrets、常见失败定位方式。若当前项目尚无 integration environment，也应明确哪些 stage 暂用 placeholder，哪些后续补齐。

## 完成标准
团队可以基于该配置实现自动化验证、分环境发布与受控生产上线，且每个质量门禁都有清晰责任和可观测结果。