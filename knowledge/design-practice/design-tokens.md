# Design Token System Methodology 设计令牌系统方法论

> **Category 分类**: Design Practice / Design Tokens  
> **Study Date 学习日期**: 2026-02-18  
> **Sources 来源**: W3C DTCG (v2025.10), Style Dictionary, Tailwind CSS v4, Material Design 3, Primer/GitHub, Ant Design 5, Salesforce Lightning  
> **Author 作者**: zhi.qu  
> **Confidence 置信度**: ★★★★★ (Industry standard 行业标准)

---

## 1. Core Philosophy 核心理念

### 1.1 What are Design Tokens 什么是设计令牌

Design Tokens 是存储视觉设计属性（颜色、排版、间距、阴影等）的 **命名实体**，以平台无关的数据格式表达。
它们是设计系统的"原子"——组成所有 UI 样式的最小决策单元，连接设计工具（Figma）与代码（CSS/iOS/Android）。

**Token IS 令牌是**: 可命名、可引用、可替换的设计决策
**Token IS NOT 令牌不是**: 硬编码的色值 / 随意的 magic number / 仅存在于代码中的变量

### 1.2 Why Tokenize 为什么要令牌化

| Without Tokens 没有令牌 | With Tokens 有令牌 |
|---|---|
| 换品牌色需要全局搜索替换 200 个文件 | 修改 1 个原始令牌，全局自动生效 |
| 深色模式逐文件添加 `if dark` 判断 | 切换令牌集，一行代码完成主题切换 |
| 设计与开发色值不同步 | 单一数据源 (SSOT)，Figma ↔ Code 同步 |
| 组件样式散落在各处难以维护 | 令牌集中管理，变更可追踪 |

### 1.3 The Token Contract 令牌契约

令牌系统的核心价值是建立 **设计与开发之间的契约**：

```
设计师 → 定义令牌值 → 工程师消费令牌 → 用户看到一致的界面
```

改变令牌的值不需要改变使用令牌的代码。这就是 **解耦** 的力量。

---

## 2. Token Architecture 令牌架构

### 2.1 Three-Tier Model 三层模型

```
┌─────────────────────────────────────────────┐
│  Component Tokens  组件令牌                  │  ← 组件专属绑定
│  --button-bg, --card-border-radius          │
├─────────────────────────────────────────────┤
│  Semantic Tokens  语义令牌                   │  ← 用途驱动引用
│  --color-primary, --color-bg-surface        │
├─────────────────────────────────────────────┤
│  Primitive Tokens  原始令牌                  │  ← 原始值定义
│  --color-blue-500, --spacing-4              │
└─────────────────────────────────────────────┘
```

### 2.2 Each Tier Explained 各层详解

**Tier 1: Primitive Tokens (Global/Base) 原始令牌**

原始值定义，不包含语义含义。这是色板、间距刻度、字号刻度的"真相来源"。

```css
:root {
  /* Color Primitives 颜色原始令牌 */
  --color-blue-50:  #eff6ff;
  --color-blue-100: #dbeafe;
  --color-blue-500: #3b82f6;
  --color-blue-600: #2563eb;
  --color-blue-900: #1e3a5f;

  --color-gold-50:  #fdf8f0;
  --color-gold-100: #f5e6d0;
  --color-gold-300: #d4a574;
  --color-gold-500: #c5a55a;
  --color-gold-700: #8b6914;
  --color-gold-900: #4a3a1e;

  --color-gray-50:  #f8fafc;
  --color-gray-100: #f1f5f9;
  --color-gray-500: #64748b;
  --color-gray-900: #0f172a;

  /* Spacing Primitives 间距原始令牌 */
  --spacing-1: 4px;
  --spacing-2: 8px;
  --spacing-3: 12px;
  --spacing-4: 16px;
  --spacing-6: 24px;
  --spacing-8: 32px;

  /* Typography Primitives 排版原始令牌 */
  --font-size-xs:  0.75rem;   /* 12px */
  --font-size-sm:  0.875rem;  /* 14px */
  --font-size-base: 1rem;     /* 16px */
  --font-size-lg:  1.125rem;  /* 18px */
  --font-size-xl:  1.25rem;   /* 20px */
  --font-size-2xl: 1.5rem;    /* 24px */
  --font-size-3xl: 1.875rem;  /* 30px */

  /* Shadow Primitives 阴影原始令牌 */
  --shadow-sm:  0 1px 2px rgba(0,0,0,0.05);
  --shadow-md:  0 4px 6px rgba(0,0,0,0.07);
  --shadow-lg:  0 10px 15px rgba(0,0,0,0.1);
  --shadow-xl:  0 20px 25px rgba(0,0,0,0.1);

  /* Border Radius Primitives 圆角原始令牌 */
  --radius-sm:   4px;
  --radius-md:   8px;
  --radius-lg:   12px;
  --radius-xl:   16px;
  --radius-full: 9999px;
}
```

**Tier 2: Semantic Tokens (Alias/Functional) 语义令牌**

用途驱动的引用，引用原始令牌。这是主题切换的关键层。

```css
/* === Light Theme 浅色主题 === */
:root,
[data-theme="light"] {
  /* Surface 表面 */
  --color-bg:              var(--color-gray-50);
  --color-bg-surface:      #ffffff;
  --color-bg-elevated:     #ffffff;

  /* Text 文本 */
  --color-text-primary:    var(--color-gray-900);
  --color-text-secondary:  var(--color-gray-500);
  --color-text-muted:      #94a3b8;

  /* Border 边框 */
  --color-border:          #e2e8f0;
  --color-border-hover:    #cbd5e1;

  /* Brand/Accent 品牌/强调 */
  --color-primary:         var(--color-gold-500);
  --color-primary-hover:   var(--color-gold-700);

  /* Feedback 反馈 */
  --color-success:         #10b981;
  --color-warning:         #f59e0b;
  --color-error:           #ef4444;
  --color-info:            #3b82f6;

  /* Shadow 阴影 */
  --shadow-card:           var(--shadow-md);
  --shadow-dropdown:       var(--shadow-lg);
}

/* === Dark Theme 深色主题 === */
[data-theme="dark"] {
  --color-bg:              #0f172a;
  --color-bg-surface:      #1e293b;
  --color-bg-elevated:     #334155;

  --color-text-primary:    #f1f5f9;
  --color-text-secondary:  #94a3b8;
  --color-text-muted:      #64748b;

  --color-border:          #334155;
  --color-border-hover:    #475569;

  --color-primary:         var(--color-gold-300);
  --color-primary-hover:   var(--color-gold-500);

  --color-success:         #34d399;
  --color-warning:         #fbbf24;
  --color-error:           #f87171;
  --color-info:            #60a5fa;

  --shadow-card:           0 4px 6px rgba(0,0,0,0.3);
  --shadow-dropdown:       0 10px 15px rgba(0,0,0,0.4);
}
```

**Tier 3: Component Tokens (Scoped) 组件令牌**

组件专属绑定，仅在需要时创建（当组件的语义令牌映射不直觉时）。

```css
/* 仅在组件样式需要覆盖或组合语义令牌时创建 */
.button {
  --button-bg:          var(--color-primary);
  --button-bg-hover:    var(--color-primary-hover);
  --button-text:        #ffffff;
  --button-radius:      var(--radius-md);
  --button-padding-x:   var(--spacing-4);
  --button-padding-y:   var(--spacing-2);
}

.card {
  --card-bg:            var(--color-bg-surface);
  --card-border:        var(--color-border);
  --card-radius:        var(--radius-lg);
  --card-shadow:        var(--shadow-card);
  --card-padding:       var(--spacing-6);
}
```

### 2.3 When to Use Each Tier 各层使用时机

| Tier 层 | Create When 创建时机 | Don't Create When 不要创建 |
|---|---|---|
| Primitive | 定义全局色板/间距/字号 | 每个具体用途 |
| Semantic | 每个有明确用途的设计决策 | 值只被一个组件使用 |
| Component | 组件需要覆盖/组合语义令牌 | 组件直接用语义令牌就够了 |

**关键原则**: 不要在第一天就构建三层。从 **Primitive + Semantic** 开始，当模式出现时再添加 Component 层。

---

## 3. Color Token Strategy 颜色令牌策略

### 3.1 Brand Color Injection 品牌色注入

品牌色应该通过原始令牌注入，然后通过语义令牌分发到整个系统。

```
品牌色 (Brand Color)
    ↓
原始令牌 --color-brand-500: #C5A55A
    ↓
语义令牌 --color-primary: var(--color-brand-500)
    ↓
组件令牌 --button-bg: var(--color-primary)
```

**更换品牌时**: 只需修改 `--color-brand-xxx` 系列的值，整个系统自动更新。

### 3.2 Neutral Color Gradient 中性色梯度

中性色（灰色系）通常需要 10-12 个色阶：

```
50  → 背景 (bg)
100 → 卡片背景 (surface)
200 → 悬停背景 (hover)
300 → 边框 (border)
400 → 禁用文本 (disabled)
500 → 占位文本 (placeholder)
600 → 次要文本 (secondary text)
700 → 主要文本 (primary text, light mode)
800 → 标题文本 (heading, light mode)
900 → 最强文本 (strongest text)
```

### 3.3 Semantic Color Mapping 语义色映射

| Semantic Name 语义名 | Purpose 用途 | Light Value | Dark Value |
|---|---|---|---|
| `--color-bg` | 页面背景 | #f8fafc | #0f172a |
| `--color-bg-surface` | 卡片/容器背景 | #ffffff | #1e293b |
| `--color-bg-elevated` | 浮层/弹窗背景 | #ffffff | #334155 |
| `--color-text-primary` | 主要文本 | #0f172a | #f1f5f9 |
| `--color-text-secondary` | 次要文本 | #64748b | #94a3b8 |
| `--color-primary` | 品牌主色/强调色 | brand-500 | brand-300 |
| `--color-border` | 默认边框 | #e2e8f0 | #334155 |
| `--color-success` | 成功状态 | #10b981 | #34d399 |
| `--color-error` | 错误状态 | #ef4444 | #f87171 |

### 3.4 Theme-Cohesive Color Strategy 主题一致性色彩策略

**从 ChargeOps 项目学到的教训**: 当使用统一色系主题（如金色系），所有语义色（成功/失败/警告）
也应属于该色系的不同色阶，通过 **明度和饱和度差异** 区分，而非引入不同色相（绿/红）。

```css
/* 金色系统一配色示例 */
[data-theme="dark"] {
  --color-success:  #D4A574;  /* 明亮金——正向 */
  --color-warning:  #B8860B;  /* 深金——警告 */
  --color-error:    #8B6914;  /* 暗铜——错误 */
  --color-info:     #9CA3AF;  /* 暖灰——信息 */
}
```

---

## 4. Theme Switching Implementation 主题切换实现

### 4.1 Three Approaches Compared 三种方案对比

| Approach 方案 | Mechanism 机制 | Pros 优点 | Cons 缺点 |
|---|---|---|---|
| **`data-theme` 属性** | `[data-theme="dark"]` 选择器 | 显式、可查询、不冲突 | 需 JS 设置属性 |
| **class 切换** | `.dark` 类名 | Tailwind 原生支持 | 可能与其他 class 冲突 |
| **`prefers-color-scheme`** | 系统偏好媒体查询 | 零 JS、自动跟随系统 | 无法手动覆盖 |

**推荐方案**: `data-theme` 属性 + `prefers-color-scheme` 作为回退。

### 4.2 Recommended Implementation 推荐实现

**HTML (防 FOUC)**:
```html
<html data-theme="light" lang="zh">
<head>
  <meta name="color-scheme" content="light dark" />
  <script>
    // 在 CSS 加载前立即应用主题，防止闪烁
    const saved = localStorage.getItem('theme');
    const preferred = window.matchMedia('(prefers-color-scheme: dark)').matches
      ? 'dark' : 'light';
    document.documentElement.setAttribute('data-theme', saved || preferred);
  </script>
</head>
```

**CSS (Token 定义)**:
```css
:root {
  color-scheme: light dark;
}

[data-theme="light"] {
  --color-bg: #ffffff;
  --color-surface: #f8fafc;
  --color-text-primary: #0f172a;
  --color-border: #e2e8f0;
  --color-primary: #3b82f6;
}

[data-theme="dark"] {
  --color-bg: #0f172a;
  --color-surface: #1e293b;
  --color-text-primary: #f1f5f9;
  --color-border: #334155;
  --color-primary: #60a5fa;
}

body {
  background-color: var(--color-bg);
  color: var(--color-text-primary);
  transition: background-color 200ms ease, color 200ms ease;
}
```

**JavaScript (Theme Context)**:
```typescript
'use client';

import { createContext, useContext, useEffect, useState } from 'react';

type Theme = 'light' | 'dark';

const ThemeContext = createContext<{
  theme: Theme;
  toggleTheme: () => void;
}>({ theme: 'light', toggleTheme: () => {} });

export function ThemeProvider({ children }: { children: React.ReactNode }) {
  const [theme, setTheme] = useState<Theme>('light');

  useEffect(() => {
    const saved = localStorage.getItem('theme') as Theme;
    const preferred = window.matchMedia('(prefers-color-scheme: dark)').matches
      ? 'dark' : 'light';
    setTheme(saved || preferred);
  }, []);

  useEffect(() => {
    document.documentElement.setAttribute('data-theme', theme);
    document.documentElement.style.colorScheme = theme;
    localStorage.setItem('theme', theme);
  }, [theme]);

  const toggleTheme = () => setTheme(t => t === 'light' ? 'dark' : 'light');

  return (
    <ThemeContext.Provider value={{ theme, toggleTheme }}>
      {children}
    </ThemeContext.Provider>
  );
}

export const useTheme = () => useContext(ThemeContext);
```

### 4.3 The `color-scheme` CSS Property `color-scheme` 属性

```css
:root {
  color-scheme: light dark;
}
```

这行 CSS 告诉浏览器该页面支持浅色和深色模式，使得：
- 表单控件（input, select, scrollbar）自动适配主题
- 系统 UI 元素（对话框、日期选择器）匹配当前主题
- **必须设置**，否则深色模式下表单控件仍是白色

### 4.4 Preventing FOUC 防止主题闪烁

**FOUC (Flash of Unstyled Content)** 发生在主题 JS 在 CSS 之后执行时。

**解决方案**:
1. 在 `<head>` 中放置 **阻塞式 `<script>`**（不加 `async`/`defer`）
2. 脚本在 CSS 加载前立即设置 `data-theme` 属性
3. 或使用 Next.js 的 `next-themes` 库自动处理

### 4.5 Listening to System Preference Changes 监听系统偏好变化

```typescript
window.matchMedia('(prefers-color-scheme: dark)')
  .addEventListener('change', (e) => {
    if (!localStorage.getItem('theme')) {
      setTheme(e.matches ? 'dark' : 'light');
    }
  });
```

仅在用户未手动选择主题时跟随系统偏好变化。

---

## 5. Tailwind CSS v4 Integration Tailwind CSS v4 集成

### 5.1 CSS-First Configuration CSS 优先配置

Tailwind v4 使用 `@theme` 指令替代 `tailwind.config.js`，所有令牌在 CSS 中定义。

```css
@import "tailwindcss";

@theme {
  /* 自定义颜色——自动生成 bg-primary-500, text-primary-500 等工具类 */
  --color-primary-50:  oklch(0.97 0.01 80);
  --color-primary-100: oklch(0.93 0.03 80);
  --color-primary-500: oklch(0.72 0.12 75);
  --color-primary-900: oklch(0.30 0.08 75);

  /* 自定义间距 */
  --spacing-18: 4.5rem;

  /* 自定义字体 */
  --font-display: "Inter", "Noto Sans SC", sans-serif;

  /* 自定义断点 */
  --breakpoint-3xl: 120rem;
}
```

### 5.2 OKLCH Color Space OKLCH 色彩空间

Tailwind v4 默认使用 **OKLCH** 色彩空间，它是 **感知均匀的**——相同的数值变化产生相同的感知变化。

```
oklch(L C H)
  L = Lightness  明度 (0-1)
  C = Chroma     彩度 (0-0.4)
  H = Hue        色相 (0-360)
```

**优势**: 用 OKLCH 生成色板时，等间距的 L 值产生 **感知等距** 的色阶（hex 做不到）。

### 5.3 Dynamic Theme with @theme 动态主题

```css
@import "tailwindcss";
@custom-variant dark (&:where(.dark, .dark *));

:root {
  --color-surface: oklch(0.98 0 0);
  --color-on-surface: oklch(0.15 0 0);
  --color-primary: oklch(0.72 0.12 75);
}

.dark {
  --color-surface: oklch(0.12 0 0);
  --color-on-surface: oklch(0.95 0 0);
  --color-primary: oklch(0.82 0.10 75);
}

@theme {
  --color-surface: var(--color-surface);
  --color-on-surface: var(--color-on-surface);
  --color-primary: var(--color-primary);
}
```

### 5.4 Key @theme Namespaces 关键命名空间

| Namespace 命名空间 | Generates 生成 | Example 示例 |
|---|---|---|
| `--color-*` | `bg-*`, `text-*`, `border-*` | `--color-gold-500` → `bg-gold-500` |
| `--spacing-*` | `p-*`, `m-*`, `gap-*` | `--spacing-18` → `p-18` |
| `--font-*` | `font-*` | `--font-display` → `font-display` |
| `--breakpoint-*` | `sm:`, `md:`, `lg:` | `--breakpoint-3xl` → `3xl:` |
| `--ease-*` | `ease-*` | `--ease-spring` → `ease-spring` |
| `--shadow-*` | `shadow-*` | `--shadow-card` → `shadow-card` |

---

## 6. Multi-Brand Strategy 多品牌策略

### 6.1 Architecture 架构

```
┌──────────────────────────────────────────────┐
│  Shared Semantic Layer  共享语义层            │
│  --brand-primary: var(--primitive-primary)    │
│  --brand-surface: var(--primitive-surface)    │
├──────────────────┬───────────────────────────┤
│  Brand A         │  Brand B                  │
│  data-brand="a"  │  data-brand="b"           │
│  金色系           │  蓝色系                   │
├──────────────────┴───────────────────────────┤
│  Components 组件                              │
│  btn-bg: var(--brand-primary)                │
└──────────────────────────────────────────────┘
```

### 6.2 Implementation 实现

```css
/* 共享语义层 */
:root {
  --brand-primary:    var(--primitive-primary);
  --brand-secondary:  var(--primitive-secondary);
  --brand-surface:    var(--primitive-surface);
  --brand-on-surface: var(--primitive-on-surface);
  --brand-radius:     var(--primitive-radius);
  --brand-font:       var(--primitive-font);
}

/* Brand A: 金色商务 */
[data-brand="gold"] {
  --primitive-primary:    #C5A55A;
  --primitive-secondary:  #D4A574;
  --primitive-surface:    #fdf8f0;
  --primitive-on-surface: #2C2416;
  --primitive-radius:     8px;
  --primitive-font:       "Inter", sans-serif;
}

/* Brand B: 科技蓝 */
[data-brand="tech"] {
  --primitive-primary:    #3b82f6;
  --primitive-secondary:  #60a5fa;
  --primitive-surface:    #f8fafc;
  --primitive-on-surface: #0f172a;
  --primitive-radius:     12px;
  --primitive-font:       "Space Grotesk", sans-serif;
}

/* 品牌 + 主题组合 */
[data-brand="gold"][data-theme="dark"] {
  --primitive-primary:    #D4A574;
  --primitive-surface:    #1a1510;
  --primitive-on-surface: #f5e6d0;
}

/* 组件只引用语义令牌 */
.btn-primary {
  background: var(--brand-primary);
  color: white;
  border-radius: var(--brand-radius);
  font-family: var(--brand-font);
}
```

### 6.3 Runtime Brand Switching 运行时品牌切换

```typescript
function setBrand(brand: string) {
  document.documentElement.setAttribute('data-brand', brand);
  localStorage.setItem('brand', brand);
}
```

---

## 7. Spacing / Typography / Shadow Tokens 间距 / 排版 / 阴影令牌

### 7.1 Spacing Token System 间距令牌系统

基于 **4px** 或 **8px** 基准单位，建立线性或指数刻度。

```
Spacing Scale (4px base):
  1  =  4px    → 组件内部微间距
  2  =  8px    → 紧凑元素间距
  3  = 12px    → 默认元素间距
  4  = 16px    → 标准内边距
  6  = 24px    → 区块间距
  8  = 32px    → 章节间距
  12 = 48px    → 大区域间距
  16 = 64px    → 页面级间距
```

**关键规则**:
- 所有间距使用令牌，**禁止 magic number**（如 p-[13px]）
- 组件内部用小值 (1-3)，组件之间用中值 (4-8)，区域之间用大值 (8-16)
- 间距令牌也控制 gap, margin, padding

### 7.2 Typography Token System 排版令牌系统

```css
:root {
  /* Font Family */
  --font-sans:    "Inter", "Noto Sans SC", system-ui, sans-serif;
  --font-mono:    "JetBrains Mono", "Fira Code", monospace;
  --font-display: "Inter", sans-serif;

  /* Font Size + Line Height 组合 */
  --text-xs:     0.75rem / 1rem;      /* 12/16 */
  --text-sm:     0.875rem / 1.25rem;  /* 14/20 */
  --text-base:   1rem / 1.5rem;       /* 16/24 */
  --text-lg:     1.125rem / 1.75rem;  /* 18/28 */
  --text-xl:     1.25rem / 1.75rem;   /* 20/28 */
  --text-2xl:    1.5rem / 2rem;       /* 24/32 */
  --text-3xl:    1.875rem / 2.25rem;  /* 30/36 */

  /* Font Weight */
  --font-weight-normal:   400;
  --font-weight-medium:   500;
  --font-weight-semibold: 600;
  --font-weight-bold:     700;

  /* Letter Spacing */
  --tracking-tight:  -0.025em;
  --tracking-normal:  0;
  --tracking-wide:    0.025em;
}
```

### 7.3 Shadow Token System 阴影令牌系统

```css
:root {
  --shadow-xs:   0 1px 2px rgba(0,0,0,0.05);
  --shadow-sm:   0 1px 3px rgba(0,0,0,0.1), 0 1px 2px rgba(0,0,0,0.06);
  --shadow-md:   0 4px 6px rgba(0,0,0,0.07), 0 2px 4px rgba(0,0,0,0.06);
  --shadow-lg:   0 10px 15px rgba(0,0,0,0.1), 0 4px 6px rgba(0,0,0,0.05);
  --shadow-xl:   0 20px 25px rgba(0,0,0,0.1), 0 8px 10px rgba(0,0,0,0.04);
  --shadow-2xl:  0 25px 50px rgba(0,0,0,0.25);
  --shadow-inner: inset 0 2px 4px rgba(0,0,0,0.06);
}

/* 深色模式阴影更强 */
[data-theme="dark"] {
  --shadow-md:   0 4px 6px rgba(0,0,0,0.3), 0 2px 4px rgba(0,0,0,0.2);
  --shadow-lg:   0 10px 15px rgba(0,0,0,0.4), 0 4px 6px rgba(0,0,0,0.2);
}
```

**阴影层级对应 UI 层级**:

| Shadow 阴影 | Elevation 高度 | Use Case 使用场景 |
|---|---|---|
| `--shadow-xs` | 紧贴 | Input, 分割线 |
| `--shadow-sm` | 微浮 | Button, Badge |
| `--shadow-md` | 卡片 | Card, Panel |
| `--shadow-lg` | 浮层 | Dropdown, Popover |
| `--shadow-xl` | 弹窗 | Modal, Dialog |
| `--shadow-2xl` | 最高 | Toast, Notification |

---

## 8. Token Naming Convention 令牌命名规范

### 8.1 Naming Rules 命名规则

| Rule 规则 | Good ✓ | Bad ✗ |
|---|---|---|
| 按用途命名，非外观 | `--color-primary` | `--color-blue` |
| 包含上下文 | `--color-text-primary` | `--color-dark` |
| 统一分隔符 | CSS: `kebab-case` | 混用 camelCase 和 kebab |
| 包含状态 | `--button-bg-hover` | `--button-bg-2` |
| 足够具体 | `--color-feedback-error` | `--color-red` |
| 足够通用 | `--control-border-radius` | `--login-btn-corner` |

### 8.2 CTI Convention CTI 命名法

Style Dictionary 创立的 **Category-Type-Item** 模式：

```
category-type-item-subitem-state

示例:
  color-brand-primary           → 品牌主色
  color-text-primary             → 主要文本色
  color-bg-surface               → 表面背景色
  spacing-component-padding      → 组件内边距
  shadow-card-default            → 卡片默认阴影
  border-radius-md               → 中等圆角
```

### 8.3 Primer/GitHub Pattern Primer/GitHub 模式

```
prefix-namespace-pattern-variant-property-scale

示例:
  control-danger-borderColor-rest
  │        │       │           └── scale/state
  │        │       └── property
  │        └── variant
  └── pattern
```

### 8.4 Naming Anti-Patterns 命名反模式

| Anti-Pattern 反模式 | Problem 问题 |
|---|---|
| `--blue`, `--big-spacing` | 品牌变更即失效 |
| `--color-1`, `--color-2` | 无语义无法维护 |
| `--ios-blue` | 违背跨平台目的 |
| `--the-blue-on-homepage` | 无法复用 |
| 混用命名风格 | 认知负荷增加 |
| 无状态后缀 | rest/hover/active 混淆 |

---

## 9. Migration Guide 迁移指南

### 9.1 From Hardcoded Values to Tokens 从硬编码到令牌

**Step 1: 审计与盘点 Audit**

```bash
# 扫描所有硬编码颜色值
rg '#[0-9a-fA-F]{3,8}\b' --type css --type tsx -c
rg 'rgb\(|rgba\(|hsl\(' --type css -c
```

盘点所有颜色值，按使用频率排序。

**Step 2: 合并与去重 Consolidate**

- 使用 Delta E 色彩距离算法分组相似颜色
- 将聚类映射到精简色板
- 决定哪些成为原始令牌，哪些是一次性值

**Step 3: 定义令牌结构 Define Tokens**

按照三层模型定义 Primitive → Semantic → Component。

**Step 4: 逐步替换 Replace Incrementally**

```css
/* BEFORE */
.card { background: #F8FAFC; color: #0F172A; }

/* AFTER */
.card { background: var(--color-bg-surface); color: var(--color-text-primary); }
```

**Step 5: 添加 Lint 规则 Enforce**

```javascript
// stylelint 配置
{
  "rules": {
    "color-no-hex": true,
    "declaration-property-value-disallowed-list": {
      "color": ["/^#/", "/^rgb/", "/^hsl/"],
      "background-color": ["/^#/", "/^rgb/", "/^hsl/"]
    }
  }
}
```

**Step 6: 添加主题切换 Set Up Theming**

令牌到位后，通过覆盖语义层添加深色模式或品牌变体。

### 9.2 Migration Anti-Patterns 迁移反模式

| Anti-Pattern 反模式 | Problem 问题 |
|---|---|
| 一次性全量迁移 | 引入大量回归风险 |
| 迁移后无 Lint 规则 | 硬编码值重新悄悄引入 |
| 1:1 映射 `#3B82F6` → `--color-3B82F6` | 保留了问题本身 |
| 忽略 opacity 变体 | `rgba()` 透明度值未令牌化 |
| 未更新设计文件 | Figma/Sketch 与代码不同步 |

---

## 10. W3C DTCG Standard Reference W3C DTCG 标准参考

### 10.1 JSON Format JSON 格式

```json
{
  "color": {
    "$type": "color",
    "brand": {
      "primary": {
        "$value": "#C5A55A",
        "$description": "Primary brand gold"
      }
    },
    "semantic": {
      "primary": {
        "$value": "{color.brand.primary}",
        "$description": "Primary action color"
      }
    }
  },
  "spacing": {
    "$type": "dimension",
    "4": { "$value": "16px" }
  }
}
```

### 10.2 Supported Token Types 支持的令牌类型

**Singular 单一类型**: `color`, `dimension`, `duration`, `fontFamily`, `fontWeight`, `number`, `cubicBezier`

**Composite 复合类型**: `border`, `gradient`, `shadow`, `strokeStyle`, `transition`, `typography`

### 10.3 Style Dictionary Pipeline Style Dictionary 流水线

```
Token JSON 源文件
    ↓ transforms (px→rem, hex→rgba)
    ↓ formats
    ├── CSS Variables  (--color-primary: ...)
    ├── SCSS Maps       ($color-primary: ...)
    ├── iOS Swift       (enum Colors { ... })
    └── Android XML     (<color name="primary">...)
```

**关键配置**:
- `outputReferences: true` — 保持别名链（输出 `var(--color-primary)` 而非解析后的 `#3B82F6`）
- 按类别/领域组织源文件，而非单一扁平文件

---

## 11. Practical Checklist 实用检查清单

### Token Architecture 令牌架构

- [ ] 原始令牌定义了完整的色板刻度 (50-900)
- [ ] 语义令牌覆盖了所有用途 (bg/text/border/primary/feedback)
- [ ] 组件令牌仅在必要时创建（不过度工程）
- [ ] 三层之间通过 `var()` 引用连接

### Theme Switching 主题切换

- [ ] 浅色/深色模式都有完整的语义令牌集
- [ ] 使用 `data-theme` 属性控制主题
- [ ] `<head>` 中有阻塞式脚本防止 FOUC
- [ ] 设置了 `color-scheme` CSS 属性
- [ ] 监听了 `prefers-color-scheme` 系统偏好变化
- [ ] 主题偏好持久化到 localStorage

### Color Tokens 颜色令牌

- [ ] 品牌色通过原始令牌注入
- [ ] 语义色不直接使用硬编码值
- [ ] 统一色系主题中的所有语义色属于同一色系
- [ ] 深色模式颜色已降饱和 + 提亮
- [ ] 满足 WCAG AA 对比度要求

### Naming 命名

- [ ] 按用途命名，非外观
- [ ] 使用统一的分隔符和命名风格
- [ ] 包含状态后缀 (rest/hover/active/disabled)
- [ ] 无数字编号令牌 (--color-1, --color-2)
- [ ] 无平台专属命名

---

## 12. Cross-References 交叉引用

| Topic 主题 | Reference 参考 |
|---|---|
| 色彩系统基础 | → [color-system.md](color-system.md) §1-§6 |
| 视觉氛围与深度模型 | → [visual-craft.md](visual-craft.md) §2-§4 |
| 间距与动效细节 | → [detail-refinement.md](detail-refinement.md) §1-§2 |
| 数据可视化配色 | → [data-visualization.md](data-visualization.md) §4 |
| Tailwind 组件库集成 | → knowledge/component-libs/ |
| 设计决策链 Step 4 | → skills/design-decision-chain/ |

---

*File: knowledge/design-practice/design-tokens.md*  
*Lines: ~800*  
*Author: zhi.qu*  
*Date: 2026-02-18*
