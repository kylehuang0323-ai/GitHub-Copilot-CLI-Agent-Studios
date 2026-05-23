---
name: reverse-document
description: "从既有未文档化代码中逆向生成结构化技术文档草稿"
category: documentation
priority: high
phase: analysis
---

# 逆向文档

## 目标
当项目缺少 architecture doc、module guide 或 API说明时，此技能从现有代码出发进行 reverse engineering，帮助团队快速形成可审阅的文档初稿。重点不是“猜对一切”，而是把可观察事实、合理推断和待确认问题分层呈现。

## 输入
提供目标目录、关键入口文件、运行框架信息，以及可用的 tests、README、OpenAPI、配置文件。若范围较大，优先指定 bounded context，避免一次扫描整个 monorepo 导致结论过于宽泛。

## 工作流
1. 扫描指定目录/文件，识别 package、module、class、function、interface、routing、job、event handler 等结构。
2. 建立依赖视图：内部模块引用、外部 dependency、配置注入、数据库或消息系统连接点。
3. 推断设计意图和架构决策，例如为何分层、哪些模块承担 orchestration、哪些模块更接近 domain logic。
4. 生成文档草稿，至少包含：模块职责说明、Mermaid dependency graph、关键流程说明、API接口文档。
5. 对无法从代码直接确认的部分，统一标注“推断 / 需人工确认”，不得伪造结论。

## 输出结构
输出到 `docs/reverse/[module-name].md`。建议包含：Overview、Key Components、Dependencies、Runtime Flow、Public API、Open Questions 六个部分。Mermaid 图需可直接渲染，API 文档应说明输入、输出、错误处理与 side effects。

## 质量要求
文档必须区分 observed facts 与 inferred assumptions；流程描述要引用具体代码入口；模块职责要避免空泛表述，如“处理业务逻辑”这类无信息密度句子。若发现循环依赖、god module、隐式 contract，也应单独列出作为风险提醒。

## 完成标准
读者在未阅读全部源码的前提下，可以理解模块边界、主要调用链、外部依赖和待确认问题，并据此进入后续 review、重构或 onboarding。