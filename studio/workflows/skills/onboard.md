---
name: onboard
description: "为新成员自动生成可执行的项目入门与首次贡献指南"
category: onboarding
priority: high
phase: discovery
---

# 新人引导

## 目标
此技能用于生成 onboarding guide，让新成员在最短时间内完成 environment setup、理解项目结构，并完成 first contribution。内容应兼顾 day-1 可执行性与 day-7 的架构理解，不只罗列命令，还要解释每一步的目的。

## 输入
扫描项目根目录、README、package manager 文件、build scripts、CI 配置、issue 标签、贡献规范和现有 docs。若仓库包含多个 service，应先说明推荐起步模块与不建议初学者先碰的高风险区域。

## 工作流
1. 扫描项目结构，识别主要应用、shared libraries、infra、tests、scripts、docs 目录。
2. 生成开发环境搭建指南：依赖安装、语言版本、secret 获取方式、本地启动命令、常见故障排查。
3. 汇总关键架构文档和设计文档，按“必读 / 建议读 / 深入读”分层。
4. 生成“首次贡献”路径：环境搭建 → 运行测试 → 理解架构 → 选择 good-first-issue → 提交 PR。
5. 列出关键联系人/角色，例如 tech lead、service owner、release manager、test owner。
6. 生成 FAQ，覆盖常见命令、分支策略、code review 习惯、提交规范、CI 失败定位。

## 输出结构
输出到 `docs/onboarding/getting-started.md`。建议章节：项目概览、环境准备、第一次运行、代码地图、首次贡献路线、角色与联系人、FAQ、附录。命令示例要可复制，路径与文件名要真实可定位。

## 写作要求
用中文说明流程，保留 English technical terms，如 local setup、build、test、lint、PR、good-first-issue。每一步都要说明“成功标志”，例如服务启动成功、测试通过、页面可访问、日志出现指定字样。

## 完成标准
新成员阅读文档后，无需口头辅导即可完成 setup、跑通最小验证、知道从哪里理解架构，并能选择一个低风险任务发起第一条 PR。