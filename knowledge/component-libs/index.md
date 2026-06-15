# Component Libraries Knowledge Index (组件库知识索引)

> **Author**: zhi.qu
> **Created**: 2026-02-18

---

## Classification Strategy (分类策略)

Component libraries are classified into two categories based on their depth, ecosystem size, and usage pattern:

### Persistent Learning (持久学习) — Deep Knowledge Files

Libraries with comprehensive design systems, deep APIs, and theming systems worth systematic learning.
Each has a 500-800 line knowledge file covering architecture, design tokens, components, and best practices.

| Library | File | Stars | NPM Downloads | Focus |
|---------|------|-------|---------------|-------|
| **shadcn/ui** | `shadcn-ui.md` | 106K+ | ~140K/week | Modern React base, registry system, massive ecosystem |
| **Radix Themes** | `radix-themes.md` | ~8K | ~459K/week | Accessible primitives, 12-step color scales, vanilla CSS |
| **NextUI / HeroUI** | `nextui.md` | 28K+ | ~67K/week | Full design system, React Aria, semantic tokens |
| **Tremor** | `tremor.md` | ~16K | 300K+/month | Dashboard specialist, charts, data visualization |
| **DaisyUI** | `daisyui.md` | ~40K | ~530K/week | Tailwind plugin, 65 semantic components, 35 themes, pure CSS |

### Real-time Lookup (实时查阅) — Search When Needed

Copy-paste component collections used for specific effects or patterns. Search docs in real-time.

| Library | URL | Components | Focus |
|---------|-----|-----------|-------|
| **Aceternity UI** | ui.aceternity.com | 200+ | Animation effects, landing pages, Framer Motion |
| **Magic UI** | magicui.design | 150+ | Animated components, design engineer style |
| **Origin UI** | originui.com | 449 | Base UI system, production components |
| **ui.ibelick** | ui.ibelick.com | ~20 | Dark mode effects, gradients, glows |
| **Cult UI** | cult-ui.com | 58+ | Shadcn extensions, AI patterns, animations |
| **HyperUI** | hyperui.dev | 400+ | Pure HTML + Tailwind, framework-agnostic |
| **UIverse** | uiverse.io | 7191+ | Community UI collection, creative variety, inspiration |
| **Float UI** | floatui.com | 100+ | Tailwind + Radix templates, startup pages |

---

## Relationship Map (关系图谱)

```
┌─────────────────────────────────────────────────────┐
│                  Radix Primitives                    │
│              (Unstyled, Accessible)                  │
├────────────────────┬────────────────────────────────┤
│                    │                                 │
│   ┌────────────────▼────────────┐                   │
│   │       Radix Themes          │                   │
│   │   (Styled, Vanilla CSS)     │                   │
│   └─────────────────────────────┘                   │
│                    │                                 │
│   ┌────────────────▼────────────┐                   │
│   │        shadcn/ui            │◄── 核心基座       │
│   │   (Copy-paste, Tailwind)    │                   │
│   └──┬──────┬──────┬──────┬─────┘                   │
│      │      │      │      │                         │
│      ▼      ▼      ▼      ▼                         │
│  Aceternity Magic  Cult  Origin                     │
│    UI       UI     UI    UI                         │
│  (动画)   (动画) (动画) (Base UI)                    │
└─────────────────────────────────────────────────────┘

┌──────────────────┐  ┌──────────────────┐  ┌──────────────────┐
│  NextUI / HeroUI │  │     Tremor       │  │    DaisyUI       │
│ (React Aria +    │  │ (Recharts +      │  │ (Tailwind Plugin │
│  Tailwind)       │  │  Radix + Tailwind│  │  纯 CSS, 35 主题 │
│  独立设计系统     │  │  数据可视化专家   │  │  框架无关)        │
└──────────────────┘  └──────────────────┘  └──────────────────┘

┌──────────────────┐  ┌──────────────────┐  ┌──────────────────┐
│   ui.ibelick     │  │    HyperUI       │  │    UIverse       │
│ (暗色效果组件)    │  │ (纯 Tailwind     │  │ (社区 UI 集合    │
│                  │  │  HTML 片段)       │  │  7191+ 元素)     │
└──────────────────┘  └──────────────────┘  └──────────────────┘

┌──────────────────┐
│    Float UI      │
│ (Tailwind + Radix│
│  启动页模板)      │
└──────────────────┘
```

---

## Selection Guide (选型指南)

### By Project Type (按项目类型)

| Project Type | Primary Choice | Secondary | Real-time Lookup |
|-------------|---------------|-----------|-----------------|
| **SaaS 产品** | shadcn/ui | Radix Themes | Aceternity (landing), Magic UI (landing) |
| **企业后台 (B端)** | shadcn/ui | NextUI | Tremor (dashboard pages) |
| **数据仪表盘** | Tremor | shadcn/ui | — |
| **营销落地页** | shadcn/ui (skeleton) | DaisyUI | Aceternity, Magic UI, HyperUI, Float UI |
| **移动端优先** | NextUI | Radix Themes | — |
| **AI 产品** | shadcn/ui | — | Cult UI (AI patterns) |
| **快速原型 / MVP** | DaisyUI | NextUI | HyperUI, Float UI (templates) |
| **暗色主题产品** | Radix Themes | NextUI | ui.ibelick (effects) |
| **多框架项目** | DaisyUI | — | HyperUI (HTML only) |
| **创意实验** | — | — | UIverse (7191+ creative elements) |

### By Design Need (按设计需求)

| Need | Best Choice |
|------|-------------|
| 完整组件 API + 主题系统 | NextUI / Radix Themes |
| 最大社区生态 + 灵活定制 | shadcn/ui |
| 图表 + 数据可视化 | Tremor |
| 语义化 CSS + 快速开发 | DaisyUI |
| 炫酷动画效果 | Aceternity UI / Magic UI |
| 无框架依赖的 HTML 模板 | HyperUI / DaisyUI |
| 无障碍优先 | Radix Themes |
| AI 交互模式 | Cult UI |
| 创意灵感 + 实验性 UI | UIverse |
| 启动页 + Radix 模板 | Float UI |

---

## Cross-references (交叉引用)

### Related Knowledge
- Design Systems: `knowledge/design-systems/index.md` — Platform-level design systems (Apple HIG, Material Design, Ant Design, Arco Design)
- Design Practice: `knowledge/design-practice/index.md` — Decision chain for component selection, layout, color, etc.
- Design Theory: `knowledge/books/index.md` — Foundational UX theory

### Key Distinction
- **Design Systems** (设计系统) = Platform-level guidelines (Apple, Google, Ant)
- **Component Libraries** (组件库) = Implementation-level tools (shadcn, NextUI, Tremor, DaisyUI)
- The agent uses design systems for **principles** and component libraries for **implementation**
