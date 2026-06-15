---
name: design-to-code
description: Design-to-Code implementation guidance skill. Use when implementing a page from a design specification document. Provides structured workflow from spec reading to code implementation, ensuring design fidelity across colors, spacing, typography, visual atmosphere, and interactions.
---

# Design-to-Code Implementation Guidance (设计实现指导)

A systematic methodology for translating design specifications into high-fidelity code implementations. This skill bridges the gap between design decisions and code quality, ensuring that no design intent is lost during implementation.

## When to Use 使用时机

Trigger this skill when the user says:
- "基于设计规范开发" / "Implement from design spec"
- "实现这个设计" / "Build this design"
- "把规范变成代码" / "Turn spec into code"
- "开发首页" / "Develop the homepage" (when a design spec exists)

## Pre-Implementation Checklist 实现前检查清单

Before writing any code, **read the design spec thoroughly** and extract the following:

### 1. Read Tech Stack (附录 C)
- [ ] Identify framework (Next.js / React / Vue)
- [ ] Identify CSS approach (Tailwind v4 / CSS Modules / Styled-components)
- [ ] Identify component library (Shadcn/Tremor/custom)
- [ ] Identify icon library (Lucide/Phosphor/Material)
- [ ] List all dependencies and versions

### 2. Extract Global Styles (附录 A/B)
- [ ] CSS variables / design tokens — **copy directly from spec**, do not approximate
- [ ] Tailwind `@theme` configuration — set up immediately
- [ ] Font families + loading strategy
- [ ] Global animations / keyframes

### 3. Understand Visual Atmosphere (Step 4.5)
- [ ] Identify theme type (dark immersive / light elegant / brand-colored)
- [ ] Identify depth model layers (how many layers, what each contains)
- [ ] Note ambient effects (gradients, particles, blur, noise)
- [ ] Note card/container style (glassmorphism / solid / bordered)

### 4. Extract Spacing & Motion (Step 5)
- [ ] Spacing tokens (4px/8px base unit, specific values)
- [ ] Animation durations + easing functions
- [ ] Hover/active/focus state definitions

## Implementation Order 实现顺序

Follow this **outside-in** order — do NOT start with individual components:

```
Phase 1: Global Foundation 全局基础
    │  ↓ CSS variables, token system, fonts, globals.css
    │
Phase 2: Layout Skeleton 布局骨架
    │  ↓ Page grid, sidebar, header, main content area
    │
Phase 3: Ambient Layer 氛围层
    │  ↓ Background gradients, ambient effects, depth layers
    │
Phase 4: Component Implementation 逐模块实现
    │  ↓ Each component from the spec, one by one
    │
Phase 5: Interaction + Motion 交互与动效
       ↓ Hover states, animations, transitions
```

### Phase 1: Global Foundation 全局基础

**Goal**: Establish the token system so all subsequent code references tokens, never hardcoded values.

1. Create `globals.css` with:
   - CSS custom properties from the spec's Appendix A
   - Light/dark theme token sets under `[data-theme="light"]` and `[data-theme="dark"]`
   - `@import` for external CSS (fonts, Leaflet, etc.)
   - Global `@keyframes` animations from the spec
   - Scrollbar, selection, and text gradient utility classes

2. Set up Tailwind `@theme` (if using Tailwind v4):
   - Map CSS variables into `@theme` directive
   - Configure custom colors, spacing, fonts

3. Create `ThemeProvider` component:
   - React context for `theme` state management
   - `localStorage` persistence
   - `data-theme` attribute on `<html>`
   - System preference detection + listener

4. Create utility functions:
   - `cn()` for Tailwind class merging (clsx + tailwind-merge)
   - `formatNumber()`, `formatCurrency()` etc. for data display

**Fidelity Rule**: Copy CSS variable values **exactly** from the spec. Do not use "close enough" Tailwind defaults.

→ Reference: [design-tokens.md](../../knowledge/design-practice/design-tokens.md) §2-§4

### Phase 2: Layout Skeleton 布局骨架

**Goal**: Build the page structure matching the spec's wireframe/ASCII diagram.

1. Create the overall page layout (grid/flex):
   - Sidebar width and collapse behavior
   - Header height and sticky behavior
   - Main content area with proper grid columns
   - Content padding and gap values from spacing tokens

2. Use the spec's grid specification:
   - Verify column counts match (12-col / 24-col)
   - Verify responsive breakpoints

**Fidelity Rule**: Use the exact grid ratios from the spec. If spec says "8:4 split", use `col-span-8` + `col-span-4`, not eyeballed widths.

→ Reference: [layout-patterns.md](../../knowledge/design-practice/layout-patterns.md) §2-§3

### Phase 3: Ambient Layer 氛围层

**Goal**: Implement the visual atmosphere BEFORE any content components.

1. Create the background/ambient component:
   - Layer 0: Base gradient background
   - Layer 1: Ambient light effects (blurred orbs, gradients)
   - Layer 2: Texture or pattern overlays (if specified)
   - Position: `fixed` + `pointer-events: none` + `z-index: 0`

2. Set up container styles:
   - Card background with proper opacity/blur
   - Border styles matching the depth model
   - Shadow values from shadow tokens

**Fidelity Rule**: Always implement atmosphere FIRST. Without it, the page looks flat and "AI-generated."

→ Reference: [visual-craft.md](../../knowledge/design-practice/visual-craft.md) §2-§4

### Phase 4: Component Implementation 逐模块实现

**Goal**: Build each component following the spec's component specifications.

For each component:

1. **Read the spec section** for this component
2. **Extract**: layout, colors, typography, spacing, states
3. **Build**: using tokens (never hardcoded values)
4. **Verify**: against the spec's description

**Component order recommendation**:
- KPI cards / summary metrics first (simplest, high impact)
- Charts and data visualizations
- Tables and lists
- Navigation and interactive elements
- Decorative / secondary elements last

**Chart implementation notes**:
- Use the chart type specified in the design spec
- Apply gradient fills and custom tooltips per spec
- Ensure chart colors use theme tokens
- Consider using custom SVG for premium look (avoid standard library defaults)

→ Reference: [data-visualization.md](../../knowledge/design-practice/data-visualization.md) §5
→ Reference: [component-selection.md](../../knowledge/design-practice/component-selection.md) §2

### Phase 5: Interaction + Motion 交互与动效

**Goal**: Add polish through animations and interaction states.

1. Hover / Active / Focus states for all interactive elements
2. Entry animations (staggered fade-in, grow-from-zero for charts)
3. Page transition effects
4. Loading states (skeleton screens, shimmer effects)

→ Reference: [detail-refinement.md](../../knowledge/design-practice/detail-refinement.md) §2

## Design Fidelity Rules 设计还原度规则

### Colors 颜色
- **Use spec hex values directly** — do not substitute with "close" Tailwind defaults
- All colors must reference CSS variables / tokens
- Verify both light and dark mode colors are implemented
- Semantic colors (success/error/warning) must match the theme system

### Spacing 间距
- Use spacing tokens exclusively — no magic numbers (`p-[13px]`)
- Follow the 4px/8px grid from the spec
- Verify padding, margin, gap values against the spec table

### Typography 排版
- Match font-size, font-weight, line-height exactly
- Set up font loading (Google Fonts / local)
- Verify heading hierarchy (h1 > h2 > h3 sizes)

### Border Radius & Shadows 圆角与阴影
- Use token values — do not eyeball
- Verify shadow depth matches the elevation hierarchy

### Animation 动效
- Match duration + easing function from the spec
- Use `cubic-bezier` for custom easing, never `linear`
- Stagger entry animations (50-100ms interval)

## Anti-Pattern Checks 实现反模式检查

During implementation, actively check for and avoid these common deviations:

| Anti-Pattern 反模式 | Check 检查方式 |
|---|---|
| Using Tailwind default colors instead of spec tokens | Search for `bg-blue-500`, `text-gray-*` etc. |
| Ignoring hover/active/focus states | Verify every clickable element has state styles |
| Skipping skeleton loading states | Ensure charts/lists have loading UI |
| Using emoji as placeholder icons | Replace with proper icon library |
| Hard-coded color values in components | Search for `#`, `rgb(`, `hsl(` in component files |
| Missing dark mode styles | Toggle theme and visually verify every component |
| Inconsistent spacing | Check for magic numbers in spacing |
| Animation shorthand + longhand conflict | Don't mix `animation:` with `animation-delay:` |
| Ambient background scrolling with content | Verify `position: fixed` on ambient layers |
| Standard chart library defaults | Customize chart colors, tooltips, grid to match spec |

## Mock Data Strategy 模拟数据策略

When implementing before real API integration:

1. Create a centralized `mock-data.ts` file
2. Use **realistic** values (not "Lorem ipsum" for numbers)
3. Structure mock data to match expected API response format
4. Include edge cases: zero values, very large numbers, empty states, error states
5. Use mock data that exercises all visual states (positive/negative trends, various status types)

## Responsive Implementation 响应式实现

1. Check the spec for breakpoint definitions
2. Test at each breakpoint during implementation
3. For charts: follow the chart responsive strategy from data-visualization.md §7
4. For layout: ensure sidebar collapse, grid reflow, and card stacking work correctly

## Post-Implementation Verification 实现后验证

After completing implementation:

1. **Visual Comparison**: Open spec and implementation side-by-side
2. **Theme Toggle**: Verify light/dark mode
3. **Token Audit**: Search for any remaining hardcoded values
4. **Interaction Test**: Verify all hover/click/focus states
5. **Console Check**: Ensure no CSS/React warnings
6. **Responsive Test**: Verify at mobile, tablet, desktop breakpoints

→ For comprehensive review, use the [design-review](../design-review/SKILL.md) skill

---

*Skill: design-to-code*
*Author: zhi.qu*
*Date: 2026-02-18*
