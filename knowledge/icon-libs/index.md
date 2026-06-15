# Icon Libraries Knowledge Index (图标库知识索引)

> **Author**: zhi.qu
> **Created**: 2026-02-18

---

## Classification Strategy (分类策略)

Icon libraries are classified based on their customization depth, design system integration, and usage complexity:

### Persistent Learning (持久学习) — Deep Knowledge Files

Libraries with deep customization systems (weight axes, variable fonts) worth systematic learning.

| Library | File | Icons | Downloads | Key Feature |
|---------|------|-------|-----------|-------------|
| **Lucide Icons** | `lucide-icons.md` | 1,685 | 24.8M/week | shadcn/ui default, configurable stroke width |
| **Phosphor Icons** | `phosphor-icons.md` | 9,072 | 806K/week | 6 weight system (Thin→Duotone) |
| **Material Symbols** | `material-symbols.md` | 2,500+ | — (via Google Fonts) | Variable font, 4 axes (fill/weight/grade/optical size) |

### Real-time Lookup (实时查阅) — Search When Needed

Libraries with straightforward usage (pick icon, import, use). Browse catalogs as needed.

| Library | URL | Icons | Best For |
|---------|-----|-------|----------|
| **Heroicons** | heroicons.com | 300 | Tailwind ecosystem, curated quality |
| **Radix Icons** | icons.radix-ui.com | 300 | Radix UI companion, compact 15×15 |
| **Tabler Icons** | tabler.io/icons | 5,984 | Largest free set, shadcn-compatible |
| **Iconoir** | iconoir.com | 1,671 | Clean outlines, multi-framework |
| **Untitled UI Icons** | untitledui.com | 1,100+ | Figma-native, design teams |
| **Remix Icon** | remixicon.com | 3,200+ | Line + fill, popular in Asia |
| **Feather Icons** | feathericons.com | 286 | Lucide predecessor, legacy only |

---

## Ecosystem Relationships (生态关系)

```
┌─────────────────────────────────────────────────────┐
│              Component Library Ecosystem              │
├─────────────────────────────────────────────────────┤
│                                                       │
│  shadcn/ui ──────► Lucide Icons (默认)                │
│  Radix Themes ───► Radix Icons (配套)                 │
│  Tailwind UI ────► Heroicons (官方)                   │
│  Material Design ► Material Symbols (官方)            │
│                                                       │
│  通用选择 ───────► Phosphor Icons (最灵活)            │
│  大型项目 ───────► Tabler Icons (最多图标)             │
│                                                       │
└─────────────────────────────────────────────────────┘
```

---

## Selection Guide (选型指南)

### By Component Library (按组件库选择)

| Component Library | Default Icons | Alternative |
|-------------------|--------------|-------------|
| **shadcn/ui** | Lucide Icons | Phosphor, Tabler |
| **Radix Themes** | Radix Icons | Lucide |
| **NextUI / HeroUI** | — (BYO) | Lucide, Phosphor |
| **DaisyUI** | — (BYO) | Heroicons, Lucide |
| **Tremor** | — (BYO) | Lucide, Heroicons |
| **Material Design 3 apps** | Material Symbols | — |
| **Tailwind projects** | Heroicons | Lucide |

### By Design Need (按设计需求)

| Need | Best Choice |
|------|-------------|
| 最大生态 + React 标准 | Lucide Icons |
| 多权重视觉层次 | Phosphor Icons (6 weights) |
| 可变字体 + MD3 | Material Symbols |
| Tailwind 原生 | Heroicons |
| 最多图标数量 | Tabler Icons (5,984) |
| 双色调/装饰性 | Phosphor Duotone |
| Figma 设计协作 | Untitled UI Icons |
| 中国项目常用 | Remix Icon |
| 极简小尺寸 | Radix Icons (15×15) |

### By Project Type (按项目类型)

| Project | Primary | Secondary |
|---------|---------|-----------|
| **SaaS 产品** | Lucide | Phosphor |
| **企业后台** | Lucide | Tabler |
| **Android / MD3** | Material Symbols | — |
| **营销落地页** | Phosphor (Duotone) | Lucide |
| **设计系统** | Phosphor (6 weights) | Lucide |
| **快速原型** | Heroicons | Lucide |
| **Figma→Code** | Untitled UI | Phosphor |

---

## Weight/Style Comparison (权重/风格对比)

| Feature | Lucide | Phosphor | Material Symbols | Heroicons | Tabler |
|---------|--------|----------|-----------------|-----------|--------|
| Outline | ✅ | ✅ Regular | ✅ Outlined | ✅ Outline | ✅ Outline |
| Solid/Fill | ❌ | ✅ Fill | ✅ Fill axis | ✅ Solid | ✅ Filled |
| Thin | ❌ | ✅ Thin | ✅ Weight 100 | ❌ | ❌ |
| Light | ❌ | ✅ Light | ✅ Weight 200 | ❌ | ❌ |
| Bold | ❌ | ✅ Bold | ✅ Weight 700 | ❌ | ❌ |
| Duotone | ❌ | ✅ Duotone | ❌ | ❌ | ❌ |
| Stroke Width | ✅ configurable | Via weight | Via weight axis | ❌ fixed | ❌ fixed |
| Variable Font | ❌ | ❌ | ✅ 4 axes | ❌ | ❌ |

---

## Cross-references (交叉引用)

### Related Knowledge
- Component Libraries: `knowledge/component-libs/index.md` — Component libraries that pair with icon libraries
- Design Practice: `knowledge/design-practice/icon-system.md` — Icon system design decision chain
- Design Systems: `knowledge/design-systems/index.md` — Platform-level design systems

### Key Principle
- **Icon library** choice should follow **component library** choice
- Use the icon library that your component library defaults to unless there's a strong reason to switch
- Phosphor Icons is the best "universal" choice when building a custom design system (6 weights = visual hierarchy tool)
