---
name: gate-check
description: "按阶段退出标准检查交付物完整性并输出门禁结论"
category: governance
priority: high
phase: gate
---

# 阶段门禁

本技能用于在 workflow 的关键阶段执行 gate validation，确认当前阶段是否满足 exit criteria。它适用于 discovery、design、development、test、release 等阶段，重点不是“有没有文件”，而是“artifact 是否存在且内容完整，是否足以支持进入下一阶段”。输出应可直接用于 review meeting 或 release decision。

## 输入
- 当前阶段名称与定义
- 对应 exit_criteria 清单
- 相关 artifacts：需求文档、设计说明、代码、测试结果、发布记录等
- 风险登记、例外说明与 owner 信息

## 检查步骤
1. **读取 exit_criteria**：逐项列出门禁要求，不允许只凭经验判断。
2. **验证 artifact 存在性**：确认文件、记录、链接、结果是否真实可访问。
3. **验证内容完整性**：例如测试报告不仅要存在，还要包含范围、结果、失败项与结论；设计文档不仅要有标题，还需覆盖关键架构决策。
4. **标注未通过项及原因**：说明是缺失、内容不完整、结果不达标，还是需要额外批准。
5. **输出 verdict**：PASS、CONDITIONAL_PASS 或 FAIL。若为 CONDITIONAL_PASS，必须列出需用户确认接受的风险。

## Verdict 定义
- **PASS**：全部关键 criteria 满足，无显著未决风险。
- **CONDITIONAL_PASS**：主体满足，但存在可接受风险、例外项或待补动作，需要显式接受。
- **FAIL**：关键 criteria 未满足，不应进入下一阶段。

## 输出格式
- Gate Check Summary
- Criteria by Criteria Result
- Missing / Incomplete Items
- Risk Acceptance List
- Final Verdict

## 使用原则
任何 PASS 都应可追溯到证据；任何 FAIL 都应指出可执行补救动作；任何 CONDITIONAL_PASS 都必须明确风险 owner、处理时间与接受人。这样门禁检查才能成为质量控制机制，而不是流程形式。