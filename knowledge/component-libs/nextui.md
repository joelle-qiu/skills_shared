# NextUI / HeroUI (React 组件库)

> **Name**: HeroUI (formerly NextUI)
> **Publisher**: HeroUI Inc (YC S24)
> **URL**: https://heroui.com/
> **GitHub**: https://github.com/heroui-inc/heroui (28K+ stars)
> **npm**: `@heroui/react` (185K+ weekly downloads)
> **License**: MIT
> **Stack**: React 18+ / TypeScript / Tailwind CSS / React Aria / Framer Motion
> **Study Date**: 2026-02-18
> **Author**: zhi.qu

---

## Overview (概述)

HeroUI (formerly NextUI) is a modern, beautiful, and fully accessible React UI component library.
Built on top of **React Aria** (Adobe's accessibility primitives) and **Tailwind CSS**, it delivers
production-ready components that are gorgeous by default while remaining deeply customizable.

### Key Facts

- **28,000+ GitHub stars**, 220+ contributors, 2K+ forks — one of the fastest-growing React UI libs
- **Rebranded from NextUI to HeroUI** in January 2025 to reflect expanded mission beyond Next.js —
  now serving the entire React ecosystem including Vite, Remix, Astro, and future React Native
- **Backed by Y Combinator** (S24 batch), signaling serious commercial investment
- **70+ components** in v3 (beta), 60+ stable in v2
- **HeroUI Pro**: commercial offering with 220+ professionally-crafted components and templates

### Rebranding (品牌更名)

The name "NextUI" implied tight coupling with Next.js. The rebrand to "HeroUI" signals:
- **Framework agnosticism** (框架无关性): Next.js, Vite, Remix, Astro, Laravel
- **Broader ambition**: React Native support planned, enterprise features incoming
- **Seamless migration**: `@nextui-org/*` → `@heroui/*` with automated codemod, zero breaking changes

Migration: `npx heroui-codemod migrate`

### Version Landscape

| Version | Status | Tailwind | Notes |
|---------|--------|----------|-------|
| v2.x | Stable | Tailwind CSS v3 | Production-ready, all docs on heroui.com |
| v3.x | Beta (v3.0.0-beta.6) | Tailwind CSS v4 | Refreshed designs, new components, reduced bundle |

---

## Architecture (架构)

```
┌─────────────────────────────────────┐
│         Your Application            │
├─────────────────────────────────────┤
│       HeroUI Components            │  ← Beautiful defaults + customization
├─────────────────────────────────────┤
│   tailwind-variants (tv())         │  ← Class conflict resolution + variant API
├──────────────┬──────────────────────┤
│  React Aria  │   Tailwind CSS      │  ← Accessibility + Utility CSS
│  (Adobe)     │   (v3 or v4)        │
├──────────────┴──────────────────────┤
│   Framer Motion                    │  ← Physics-based animations
├─────────────────────────────────────┤
│           React 18+                │
└─────────────────────────────────────┘
```

### Core Dependencies

| Dependency | Role | Why |
|-----------|------|-----|
| **React Aria** | Accessibility (可访问性) | WCAG 2.1 AA, ARIA, keyboard nav, screen reader |
| **Tailwind CSS** | Style engine (样式引擎) | Build-time CSS, zero runtime, atomic utilities |
| **tailwind-variants** | Variant API (变体接口) | Type-safe variants, class conflict resolution |
| **Framer Motion** | Animation (动画引擎) | Physics-based animations, production-tested |

### Modular Packages (模块化包)

```bash
# Full installation
npm install @heroui/react

# Individual components (better tree-shaking)
npm install @heroui/button @heroui/input @heroui/modal @heroui/table
```

Each `@heroui/<component>` package contains only what's needed, enabling aggressive tree-shaking.

### Provider Pattern (提供者模式)

```tsx
import { HeroUIProvider } from "@heroui/react";

function App() {
  return (
    <HeroUIProvider>
      <YourApplication />
    </HeroUIProvider>
  );
}
```

Provider handles: theme context, locale/i18n (via React Aria), router integration, global config.

### Build-Time CSS (构建时 CSS)

No runtime CSS — Tailwind generates everything at build time. Full RSC compatibility, no
CSS-in-JS overhead, optimal with Next.js App Router.

---

## Design Philosophy (设计理念)

### 1. Beautiful by Default (默认美观)

Components look polished out of the box — smooth gradients, refined shadows, consistent spacing,
careful animations. **"Zero-config beauty"** — import and it already looks professional.

### 2. Accessible as Foundation (可访问性为基石)

Every component inherits React Aria: WCAG 2.1 AA compliance, automatic ARIA attributes, full
keyboard navigation, screen reader support, focus management, `prefers-reduced-motion` respect.

### 3. Developer Experience First (开发者体验优先)

TypeScript-first with full type inference. Consistent prop patterns across all components
(size, color, variant, radius, isDisabled). Minimal boilerplate with sensible defaults.

### 4. Customizable by Design (设计即可定制)

| Level | Method | Effort |
|-------|--------|--------|
| 1 | Props (color, size, variant) | Trivial |
| 2 | className / classNames (slots) | Low |
| 3 | Theme tokens (design tokens) | Medium |
| 4 | tailwind-variants (tv()) | Medium |
| 5 | extendVariants() | Advanced |
| 6 | Fork component source | Full control |

### Design Aesthetic (设计美学)

Soft rounded corners, subtle shadows, smooth transitions, modern color palette, clean typography,
micro-interactions (button press scale, skeleton shimmer, popover zoom).

---

## Theming System (主题系统)

### Setup (v2 — Tailwind v3)

```js
// tailwind.config.js
const { heroui } = require("@heroui/react");

module.exports = {
  content: ["./node_modules/@heroui/theme/dist/**/*.{js,ts,jsx,tsx}"],
  darkMode: "class",
  plugins: [heroui()],
};
```

### Setup (v3 — Tailwind v4)

```css
@import "tailwindcss";
@import "@heroui/styles";
```

### Plugin Options

```js
heroui({
  prefix: "heroui",              // CSS variable prefix
  addCommonColors: false,        // Add common color scales
  defaultTheme: "light",         // "light" | "dark"
  defaultExtendTheme: "light",   // Base theme for customization
  layout: {},                    // Global layout tokens
  themes: {
    light: { colors: {} },
    dark: { colors: {} },
    "my-theme": {                // Custom named theme
      extend: "dark",
      colors: { primary: { DEFAULT: "#BEF264" } },
    },
  },
})
```

### Design Tokens (设计令牌)

#### Layout Tokens (布局令牌)

| Token | Values |
|-------|--------|
| `fontSize` | tiny, small, medium, large |
| `radius` | small, medium, large, full |
| `borderWidth` | small, medium, large |
| `boxShadow` | small, medium, large |
| `disabledOpacity` | 0.5 (default) |
| `hoverOpacity` | 0.9 (default) |

### Built-in Themes

- **Light** (default): Clean white backgrounds, dark text, subtle shadows
- **Dark**: Rich dark backgrounds, light text, elevated shadows

```html
<html class="dark">
  <body class="bg-background text-foreground">
```

### Custom Theme (创建自定义主题)

```js
heroui({
  themes: {
    "brand-blue": {
      extend: "light",
      colors: {
        background: "#F0F7FF",
        foreground: "#11181C",
        primary: {
          50: "#E6F1FE", 100: "#CCE3FD", 200: "#99C7FB",
          300: "#66AAF9", 400: "#338EF7", 500: "#006FEE",
          600: "#005BC4", 700: "#004493", 800: "#002E62",
          900: "#001731", DEFAULT: "#006FEE", foreground: "#FFFFFF",
        },
        focus: "#006FEE",
      },
      layout: { radius: { small: "4px", medium: "8px", large: "12px" } },
    },
  },
})
```

Palette generation tools: Eva Design System, Smart Swatch, Palettte, Color Box.

---

## Color System (色彩系统)

### Semantic Colors (语义色彩)

Colors defined by **meaning**, not hue — enabling consistent theming:

| Category | Colors | Purpose |
|----------|--------|---------|
| **Layout** | `background`, `foreground`, `divider`, `focus` | Structural |
| **Content** | `content1–4` | Surface hierarchy |
| **Base** | `default`, `primary`, `secondary`, `success`, `warning`, `danger` | Interactive semantics |

### Color Scale (色阶)

Each base color has a **50–900 scale**:

```
primary-50  → lightest (最浅)    primary-500 → DEFAULT (默认)    primary-900 → darkest (最深)
```

### Color Roles

- **No suffix** = backgrounds: `bg-primary`, `bg-success`
- **`-foreground`** = text on that background: `text-primary-foreground`
- Ensures accessible contrast ratios by design

### CSS Variables (CSS 变量)

Format: `--{prefix}-{colorname}-{shade}` (default prefix: `heroui`)

### Usage

```tsx
// Component props
<Button color="primary">Submit</Button>
<Chip color="success">Active</Chip>

// Tailwind utilities
<div className="bg-primary text-primary-foreground">Primary surface</div>

// CSS variables
.custom { background: hsl(var(--heroui-primary)); }
```

### Common Colors (通用色彩)

Disabled by default. Enable with `addCommonColors: true`:
blue, purple, green, red, pink, yellow, cyan, zinc (50–900 scales), white, black.

### v3: OKLCH Color Space

V3 uses OKLCH for perceptually uniform transitions, replacing HSL.

---

## Component Catalog (组件目录)

### Layout (布局组件)

| Component | Package | Description |
|-----------|---------|-------------|
| **Spacer** | `@heroui/spacer` | Flexible space between elements (元素间距) |
| **Divider** | `@heroui/divider` | Horizontal/vertical separator (分隔线) |
| **Card** | `@heroui/card` | Content container with header/body/footer (卡片) |

### Form (表单组件)

| Component | Package | Description |
|-----------|---------|-------------|
| **Button** | `@heroui/button` | Action trigger with variants (按钮) |
| **ButtonGroup** | `@heroui/button` | Related buttons group (按钮组) |
| **Input** | `@heroui/input` | Text input with label/description/error (文本输入) |
| **Textarea** | `@heroui/input` | Multi-line text input (多行文本) |
| **Select** | `@heroui/select` | Single/multi select dropdown (选择器) |
| **Autocomplete** | `@heroui/autocomplete` | Searchable select (自动补全) |
| **Checkbox** | `@heroui/checkbox` | Boolean toggle (复选框) |
| **CheckboxGroup** | `@heroui/checkbox` | Multiple checkbox selection (复选框组) |
| **Radio** | `@heroui/radio` | Single option selector (单选按钮) |
| **RadioGroup** | `@heroui/radio` | Exclusive selection group (单选组) |
| **Switch** | `@heroui/switch` | On/off toggle (开关) |
| **Slider** | `@heroui/slider` | Range value selection (滑块) |
| **DatePicker** | `@heroui/date-picker` | Calendar-based date selection (日期选择器) |
| **DateRangePicker** | `@heroui/date-picker` | Date range selection (日期范围) |
| **TimeInput** | `@heroui/date-input` | Time value input (时间输入) |
| **DateInput** | `@heroui/date-input` | Date input without calendar (日期输入) |
| **Form** | `@heroui/form` | Form container with validation (表单容器) |

### Data Display (数据展示)

| Component | Package | Description |
|-----------|---------|-------------|
| **Avatar** | `@heroui/avatar` | User image with fallback (头像) |
| **AvatarGroup** | `@heroui/avatar` | Stacked avatar collection (头像组) |
| **Badge** | `@heroui/badge` | Status indicator (徽标) |
| **Chip** | `@heroui/chip` | Compact information tag (标签) |
| **Code** | `@heroui/code` | Inline code display (代码) |
| **Image** | `@heroui/image` | Optimized image with loading (图片) |
| **Listbox** | `@heroui/listbox` | Selectable list of options (列表框) |
| **Table** | `@heroui/table` | Data table with sort/select/paginate (数据表格) |
| **User** | `@heroui/user` | Avatar + name + description (用户信息) |
| **Snippet** | `@heroui/snippet` | Copyable code snippet (代码片段) |
| **Accordion** | `@heroui/accordion` | Expandable sections (折叠面板) |
| **Calendar** | `@heroui/calendar` | Standalone calendar (日历) |
| **RangeCalendar** | `@heroui/calendar` | Date range calendar (范围日历) |

### Feedback (反馈组件)

| Component | Package | Description |
|-----------|---------|-------------|
| **Progress** | `@heroui/progress` | Linear progress bar (进度条) |
| **CircularProgress** | `@heroui/progress` | Circular progress (环形进度) |
| **Skeleton** | `@heroui/skeleton` | Loading placeholder (骨架屏) |
| **Spinner** | `@heroui/spinner` | Loading spinner (加载旋转) |
| **Modal** | `@heroui/modal` | Dialog overlay (模态框) |
| **Popover** | `@heroui/popover` | Floating content (弹出层) |
| **Tooltip** | `@heroui/tooltip` | Hover info display (文字提示) |
| **Alert** | `@heroui/alert` | Inline status message (警告提示) |

### Navigation (导航组件)

| Component | Package | Description |
|-----------|---------|-------------|
| **Breadcrumbs** | `@heroui/breadcrumbs` | Path navigation (面包屑) |
| **Dropdown** | `@heroui/dropdown` | Action/menu dropdown (下拉菜单) |
| **Link** | `@heroui/link` | Navigation link (链接) |
| **Navbar** | `@heroui/navbar` | App navigation bar (导航栏) |
| **Pagination** | `@heroui/pagination` | Page navigation (分页) |
| **Tabs** | `@heroui/tabs` | Tabbed content (选项卡) |

### Utility (工具组件)

| Component | Package | Description |
|-----------|---------|-------------|
| **ScrollShadow** | `@heroui/scroll-shadow` | Scroll shadow indicators (滚动阴影) |
| **Kbd** | `@heroui/kbd` | Keyboard shortcut display (键盘快捷键) |

### New in v3 Beta (v3 新增)

| Component | Description |
|-----------|-------------|
| **InputOTP** | One-time password input (密码输入) |
| **InputGroup** | Grouped inputs (输入组合) |
| **Toast** | Notification messages (通知提示) |
| **AlertDialog** | Confirmation dialog (确认对话框) |
| **ColorPicker** | Color selection (颜色选择器) |
| **ColorArea/Slider/Field/Swatch** | Full color system (完整颜色系统) |
| **NumberField** | Numeric input with stepper (数字输入) |
| **SearchField** | Search input (搜索框) |
| **TagGroup** | Tag collection (标签组) |
| **Disclosure/DisclosureGroup** | Expand/collapse (展开折叠) |
| **Surface** | Generic container (通用容器) |
| **Separator** | Semantic separator (语义分隔符) |

---

## Variant System (变体系统)

### v2 Variants (Visual Names)

| Variant | Description | Visual Effect |
|---------|-------------|---------------|
| `solid` | Filled (实心) | Solid color bg, white fg |
| `bordered` | Outlined (边框) | Transparent bg, colored border |
| `light` | Subtle (轻量) | No bg, colored text, hover reveals bg |
| `flat` | Soft (扁平) | Light tinted bg, colored text |
| `faded` | Muted (淡化) | Neutral bg, subtle border |
| `shadow` | Elevated (阴影) | Solid bg with drop shadow |
| `ghost` | Minimal (幽灵) | Transparent, border on hover |

### v3 Variants (Semantic Names)

| Variant | Intent | When to Use |
|---------|--------|-------------|
| `primary` | Main action (主要) | 1 per context — the hero action |
| `secondary` | Alternative (次要) | Supporting actions |
| `tertiary` | Dismissive (第三级) | Cancel, skip, close |
| `outline` | Outlined (轮廓) | Less visual weight |
| `ghost` | Minimal (幽灵) | Toolbar/inline actions |
| `danger` | Destructive (危险) | Delete, remove |
| `danger-soft` | Soft destructive (柔和危险) | Less aggressive destructive |

### Shared Props

```tsx
// Size (尺寸): sm | md | lg
// Color (颜色): default | primary | secondary | success | warning | danger
// Radius (圆角): none | sm | md | lg | full
// State (状态): isDisabled, isLoading, isReadOnly, isRequired, isInvalid
```

Variants, colors, and sizes compose freely:

```tsx
<Button variant="bordered" color="primary" size="lg" radius="full">Get Started</Button>
<Chip variant="flat" color="success" size="sm">Active</Chip>
```

---

## Animation System (动画系统)

### Built-in Animations (内置动画)

- **Button**: Scale-down on press (`scale(0.97)`)
- **Modal**: Fade + slide-up entrance / fade + slide-down exit
- **Popover**: Zoom-in + fade entrance
- **Accordion**: Smooth height transition
- **Skeleton**: Shimmer/pulse loading animation
- **Spinner**: Continuous rotation

### Data Attributes for States

```css
[data-entering] { animation: fadeIn 200ms ease-out; }
[data-exiting] { animation: fadeOut 150ms ease-in; }
[data-hovered="true"] { transform: translateY(-1px); }
[data-pressed="true"] { transform: scale(0.97); }
```

### Framer Motion Integration

```tsx
import { motion } from "framer-motion";
import { Button } from "@heroui/react";

const MotionButton = motion(Button);

<MotionButton
  whileHover={{ scale: 1.05 }}
  whileTap={{ scale: 0.95 }}
  transition={{ type: "spring", stiffness: 400, damping: 10 }}
>
  Bounce
</MotionButton>
```

### Motion Accessibility

HeroUI respects `prefers-reduced-motion` automatically. Framer Motion provides
`useReducedMotion()` hook for custom animation decisions.

---

## Framework Integration (框架集成)

### Next.js (App Router)

```tsx
// app/providers.tsx — "use client"
import { HeroUIProvider } from "@heroui/react";
import { useRouter } from "next/navigation";

export function Providers({ children }) {
  const router = useRouter();
  return <HeroUIProvider navigate={router.push}>{children}</HeroUIProvider>;
}

// app/layout.tsx — wrap with <Providers>
```

### Next.js (Pages Router)

```tsx
// pages/_app.tsx
import { HeroUIProvider } from "@heroui/react";
export default function App({ Component, pageProps }) {
  return <HeroUIProvider><Component {...pageProps} /></HeroUIProvider>;
}
```

### Vite

Wrap root with `<BrowserRouter>` + `<HeroUIProvider>` in `main.tsx`.

### Remix

Use `useNavigate` and `useHref` from `@remix-run/react` in provider.

### Astro

Requires `@astrojs/react`. Components need `client:visible` directive for interactivity.

### HeroUI CLI

```bash
heroui init my-app          # Initialize project
heroui add button input     # Add components
heroui remove spinner       # Remove components
heroui upgrade              # Upgrade all
heroui list                 # List installed
```

---

## Customization Patterns (定制模式)

### Props (属性定制)

```tsx
<Button color="primary" variant="shadow" size="lg" radius="full"
  startContent={<Icon />} isLoading={loading}>Submit</Button>
```

### classNames — Slots System (插槽系统)

Each component exposes internal sub-elements as **slots**, targetable via `classNames`:

```tsx
<Input
  label="Email"
  classNames={{
    base: "max-w-xs",
    inputWrapper: "border-2 border-primary shadow-lg",
    input: "text-primary placeholder:text-primary/50",
    label: "text-primary font-semibold",
    errorMessage: "text-danger",
  }}
/>
```

Common slots: `base`, `wrapper`, `label`, `input`, `trigger`, `content`, `description`, `errorMessage`.

### tailwind-variants (tv())

```tsx
import { tv } from "@heroui/react";

const card = tv({
  base: "rounded-xl shadow-md p-6",
  variants: {
    color: {
      primary: "bg-primary text-primary-foreground",
      secondary: "bg-secondary text-secondary-foreground",
    },
    size: { sm: "p-4 text-sm", md: "p-6 text-base", lg: "p-8 text-lg" },
  },
  defaultVariants: { color: "primary", size: "md" },
});
```

### extendVariants (扩展变体)

```tsx
import { extendVariants, Button } from "@heroui/react";

const CustomButton = extendVariants(Button, {
  variants: {
    color: { olive: "bg-[#84cc16] text-white", ocean: "bg-[#06b6d4] text-white" },
    size: { xl: "px-8 h-14 text-lg gap-4" },
  },
  compoundVariants: [
    { color: "ocean", size: "xl", class: "font-bold uppercase tracking-wider" },
  ],
});
```

### Variant Functions (变体函数)

Use HeroUI styling on non-HeroUI elements:

```tsx
import { buttonVariants } from "@heroui/styles";
<a href="/about" className={buttonVariants({ variant: "primary" })}>About</a>
```

### BEM Classes (v3)

```html
<a class="button button--primary button--lg" href="/">Button</a>
```

---

## Comparison with Others (与其他库比较)

### vs shadcn/ui

| Aspect | HeroUI | shadcn/ui |
|--------|--------|-----------|
| **Model** | npm dependency | Copy-paste source code |
| **Foundation** | React Aria + Tailwind | Radix UI + Tailwind |
| **Styling** | Pre-styled, beautiful defaults | Minimal defaults, full code ownership |
| **Bundle** | ~80KB (tree-shakable) | 10-20KB (only what you copy) |
| **Animations** | Framer Motion built-in | Bring-your-own |
| **Best For** | Rapid polish (快速精美) | Custom design systems (自定义设计系统) |

### vs Ant Design (蚂蚁设计)

| Aspect | HeroUI | Ant Design |
|--------|--------|------------|
| **Target** | Consumer-facing / modern web | Enterprise / B-end |
| **Aesthetic** | Modern, vibrant, animated | Professional, corporate, dense |
| **Data-heavy** | Basic (Table, Calendar) | Advanced (Tree, Transfer, Cascader) |
| **Bundle** | Lighter | Heavier (comprehensive) |
| **Community** | 28K stars | 93K+ stars |
| **Best For** | SaaS / consumer products | Enterprise admin / data-intensive |

### vs Chakra UI

| Aspect | HeroUI | Chakra UI |
|--------|--------|-----------|
| **Style Engine** | Tailwind (build-time) | Emotion (runtime) → Panda CSS (v3) |
| **Accessibility** | React Aria (Adobe) | Custom implementation |
| **Server Components** | Full support | Limited (v2) |
| **API Style** | Props + Tailwind classes | Props + style props (sx) |
| **Best For** | Tailwind + RSC stacks | Style-props workflow |

---

## Key Takeaways for UED (UED 实践要点)

1. **"Beautiful fast"** — HeroUI's defaults are among the best for getting a polished product
   quickly without extensive custom design work.

2. **Accessibility built-in** — React Aria ensures WCAG AA compliance in every component,
   making it safe for projects with accessibility requirements.

3. **Tailwind synergy** — seamless integration if your stack already uses Tailwind. The
   `tailwind-variants` library (by same team) resolves class conflicts elegantly.

4. **Semantic variants (v3)** — shift from visual (solid, bordered) to intent-based
   (primary, secondary, tertiary) aligns with how designers think about action hierarchy.

5. **Slot system** — understanding slots is key to adapting HeroUI to any design system
   without forking. Each component exposes typed `classNames` for internal structure.

6. **Choose HeroUI for**: consumer products, SaaS dashboards, marketing sites, startups
   needing polish without a dedicated design team, Tailwind-first stacks.

7. **Choose alternatives for**: enterprise admin (→ Ant Design), maximum code ownership
   (→ shadcn/ui), Material Design requirements (→ MUI).

8. **The HeroUI vs shadcn/ui decision** is the most common comparison in 2025-2026:
   **pre-styled convenience** (HeroUI) vs **code ownership and control** (shadcn/ui).
   Both are excellent — the choice reflects team values more than technical capability.

---

## Ecosystem (生态系统)

| Project | Stars | Description |
|---------|-------|-------------|
| **heroui** | 28K+ | Core component library |
| **tailwind-variants** | 3K+ | Tailwind variant API (same team) |
| **heroui-native** | 3K+ | React Native UI library |
| **heroui-cli** | — | CLI for project management |
| **HeroUI Pro** | Commercial | Premium components + templates |

### Resources

- Docs: https://heroui.com/docs | v3 Beta: https://v3.heroui.com/
- GitHub: https://github.com/heroui-inc/heroui
- Theme Builder: https://v3.heroui.com/themes
- tailwind-variants: https://www.tailwind-variants.org/
- React Aria: https://react-spectrum.adobe.com/react-aria/
