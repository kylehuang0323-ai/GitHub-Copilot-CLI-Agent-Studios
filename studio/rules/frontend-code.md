---
paths:
  - src/frontend/**
  - src/ui/**
  - src/components/**
---
# 前端代码规范

前端代码应以可复用、可组合、易测试为第一原则。组件必须职责单一，避免把页面级逻辑、数据请求和展示细节全部耦合在一个文件中。所有 props 需要显式定义类型、可选项和默认行为，禁止依赖隐式结构或 `any`。状态管理遵循单向数据流，数据来源、更新入口与副作用边界必须清晰，避免多处可变状态导致调试困难。样式必须使用 CSS Modules 或 CSS-in-JS，禁止引入无命名空间保护的全局样式，防止样式泄漏到其他页面。性能上需持续监控关键指标，目标是 LCP 小于 2.5 秒，并对 bundle size 建立告警或趋势跟踪。所有交互元素必须提供可访问名称，如 `aria-label`、可见文本或语义标签，确保键盘与读屏用户可用。

```tsx
type SaveButtonProps = {
  onSave: () => void;
  disabled?: boolean;
};

export function SaveButton({ onSave, disabled = false }: SaveButtonProps) {
  return (
    <button aria-label="Save changes" disabled={disabled} onClick={onSave}>
      Save
    </button>
  );
}
```

```tsx
const [state, dispatch] = useReducer(reducer, initialState);
dispatch({ type: "profile/loaded", payload: profile });
```
