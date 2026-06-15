# Radix Themes — 组件库知识文件 (Component Library Knowledge)

| Field | Value |
|-------|-------|
| **Name** | Radix Themes |
| **Publisher** | WorkOS / Radix team |
| **URL** | https://www.radix-ui.com/themes |
| **GitHub** | https://github.com/radix-ui/themes |
| **NPM** | `@radix-ui/themes` |
| **Latest Version** | 3.3.0 (2026-01-31) |
| **Weekly Downloads** | ~460K |
| **GitHub Stars** | ~8.1K |
| **License** | MIT |
| **Study Date** | 2026-02-18 |
| **Author** | zhi.qu |

---

## 1. Overview 概述

Radix Themes is a **pre-styled, accessible React component library** published by the
WorkOS/Radix team. It provides production-ready UI components out of the box with a
built-in design system — color scales, typography, spacing, and responsive breakpoints.

Key characteristics:

- **Ready-to-use (开箱即用)**: Install the package, wrap with `<Theme>`, start building.
- **Accessibility-first (无障碍优先)**: Every interactive component follows WAI-ARIA
  patterns with keyboard navigation and screen reader support.
- **Vanilla CSS approach**: No Tailwind, no CSS-in-JS runtime. Theming via CSS custom
  properties.
- **Built on Radix Primitives**: Styled layer on top of battle-tested unstyled primitives
  with 130M+ monthly npm downloads.
- **Composable**: Components use a composition-first API — `asChild`, slot forwarding,
  and nesting patterns instead of monolithic configuration.

### Quick Start

```jsx
import '@radix-ui/themes/styles.css';
import { Theme, Flex, Text, Button } from '@radix-ui/themes';

export default function App() {
  return (
    <Theme accentColor="indigo" radius="medium">
      <Flex direction="column" gap="3">
        <Text size="3">Hello from Radix Themes</Text>
        <Button>Get Started</Button>
      </Flex>
    </Theme>
  );
}
```

---

## 2. Architecture 架构

### Radix Ecosystem Layers

```
┌──────────────────────────────────────────────────┐
│              Your Application                     │
├──────────────────────────────────────────────────┤
│         Radix Themes (styled layer)               │
│   Pre-styled components · Design tokens           │
│   Color system · Typography · Layout              │
├──────────────────────────────────────────────────┤
│        Radix Primitives (behavior layer)          │
│   Unstyled · Accessible · Composable              │
│   WAI-ARIA · Keyboard · Focus management          │
├──────────────────────────────────────────────────┤
│           Radix Colors (color layer)              │
│   12-step scales · Light/Dark · Alpha variants    │
└──────────────────────────────────────────────────┘
```

| Layer | Package | Role |
|-------|---------|------|
| **Primitives (基元)** | `@radix-ui/react-*` | Unstyled behavior — accessibility, state, keyboard |
| **Colors (色彩)** | `@radix-ui/colors` | 30 color scales, 12 steps each, light/dark/alpha |
| **Themes (主题)** | `@radix-ui/themes` | Pre-styled components combining Primitives + Colors |

### How Theme Wraps the App

`<Theme>` injects CSS custom properties onto a `.radix-themes` wrapper div. It sets
color tokens, spacing, radius, and typography. Supports **nesting** — child `<Theme>`
inherits and overrides parent. No runtime CSS-in-JS — pure vanilla CSS.

```jsx
<Theme appearance="light" accentColor="blue">
  <Theme accentColor="red">{/* Red subtree */}</Theme>
</Theme>
```

---

## 3. Design Philosophy 设计理念

### Core Principles

| Principle | Description |
|-----------|-------------|
| **Accessibility-first (无障碍优先)** | Every component follows WAI-ARIA design patterns. Keyboard navigation, focus management, and screen reader announcements are built in. |
| **Separation of behavior and style (行为与样式分离)** | Radix Primitives handle behavior (state, accessibility, keyboard). Themes add the visual layer. You can use Primitives alone for full control. |
| **Composition over configuration (组合优于配置)** | Small, composable parts instead of monolithic props. Use `asChild` to merge behavior onto your own elements. |
| **Unstyled primitives philosophy (无样式基元)** | Primitives ship zero CSS — your design system, your styles. Themes provides one opinionated styled interpretation. |
| **Vanilla CSS (原生 CSS)** | No Tailwind dependency, no styled-components, no emotion. Theming via CSS custom properties that work everywhere. |

### The `asChild` Composition Pattern

Merges Radix's props/behavior onto your child element via slot forwarding,
avoiding DOM nesting:

```jsx
// Without asChild — renders a <button> wrapper
<Dialog.Trigger>Open</Dialog.Trigger>

// With asChild — merges onto YOUR element
<Dialog.Trigger asChild>
  <a href="#">Open as link</a>
</Dialog.Trigger>
```

Rules: your component **must** spread props onto its DOM node; you maintain
accessibility when changing element types; uses `React.cloneElement` under the hood.

---

## 4. Theming System 主题系统

### Theme Component Props

| Prop | Type | Default | Description |
|------|------|---------|-------------|
| `appearance` | `"inherit" \| "light" \| "dark"` | `"inherit"` | Color scheme (配色方案) |
| `accentColor` | 30 color names | `"indigo"` | Primary interactive color (主色) |
| `grayColor` | `"auto" \| "gray" \| "mauve" \| "slate" \| "sage" \| "olive" \| "sand"` | `"auto"` | Neutral color (中性色) |
| `radius` | `"none" \| "small" \| "medium" \| "large" \| "full"` | `"medium"` | Border radius scale (圆角) |
| `scaling` | `"90%" \| "95%" \| "100%" \| "105%" \| "110%"` | `"100%"` | UI density (密度) |
| `panelBackground` | `"solid" \| "translucent"` | `"translucent"` | Panel surface style (面板背景) |
| `hasBackground` | `boolean` | `true` | Whether Theme applies background color |

```jsx
<Theme
  appearance="dark"
  accentColor="cyan"
  grayColor="slate"
  radius="large"
  scaling="100%"
  panelBackground="translucent"
>
  <App />
</Theme>
```

### CSS Custom Properties (CSS 自定义属性)

All tokens exposed as CSS variables on `.radix-themes`:

| Token Pattern | Example | Purpose |
|--------------|---------|---------|
| `--accent-1` to `--accent-12` | `var(--accent-9)` | Accent color scale |
| `--accent-a1` to `--accent-a12` | `var(--accent-a3)` | Accent alpha variants |
| `--gray-1` to `--gray-12` | `var(--gray-11)` | Gray scale |
| `--accent-surface/indicator/track/contrast` | `var(--accent-surface)` | Functional tokens |
| `--color-background/panel-solid/panel-translucent/surface/overlay` | `var(--color-background)` | Background tokens |
| `--focus-1` to `--focus-12` | `var(--focus-8)` | Focus ring (auto-adjusted) |
| `--space-1` to `--space-9` | `var(--space-3)` | Spacing scale |
| `--radius-1` to `--radius-6` | `var(--radius-2)` | Radius scale |

### Light/Dark Mode (明暗模式)

Set `appearance` on `<Theme>`: `"inherit"` (system), `"light"`, or `"dark"`. Every
color scale auto-switches. Alpha colors maintain visual consistency across modes.

### ThemePanel — Live Preview

Drop `<ThemePanel />` inside `<Theme>` for a real-time theme configurator.

---

## 5. Color System 色彩系统

Powered by **Radix Colors** — a perceptually uniform color system with carefully
designed scales for UI development.

### Color Scales (色阶)

**30 accent colors** available:

| Category | Colors |
|----------|--------|
| **Gray tints (灰色调)** | Gray, Mauve, Slate, Sage, Olive, Sand |
| **Warm colors (暖色)** | Tomato, Red, Ruby, Crimson, Pink, Plum |
| **Cool colors (冷色)** | Purple, Violet, Iris, Indigo, Blue, Cyan, Teal |
| **Earth tones (大地色)** | Jade, Green, Grass, Lime, Mint, Sky |
| **Neutral warm (中性暖色)** | Gold, Bronze, Brown |
| **Bright (明亮色)** | Yellow, Amber, Orange |

### 12-Step Scale Semantic Usage (12 级色阶语义)

Each color has 12 steps. Every step has a specific semantic purpose:

```
Step  │ Category          │ Use Case                         │ CSS Token Example
──────┼───────────────────┼──────────────────────────────────┼──────────────────
  1   │ Background (背景)  │ App background                   │ var(--accent-1)
  2   │ Background        │ Subtle background (cards, code)  │ var(--accent-2)
──────┼───────────────────┼──────────────────────────────────┼──────────────────
  3   │ Interactive (交互) │ Normal state component bg        │ var(--accent-3)
  4   │ Interactive        │ Hover state                      │ var(--accent-4)
  5   │ Interactive        │ Pressed / selected state         │ var(--accent-5)
──────┼───────────────────┼──────────────────────────────────┼──────────────────
  6   │ Border (边框)      │ Subtle borders, separators       │ var(--accent-6)
  7   │ Border             │ Interactive component borders    │ var(--accent-7)
  8   │ Border             │ Strong borders, focus rings      │ var(--accent-8)
──────┼───────────────────┼──────────────────────────────────┼──────────────────
  9   │ Solid (实色)       │ Primary solid backgrounds        │ var(--accent-9)
 10   │ Solid              │ Hover state for solid bg         │ var(--accent-10)
──────┼───────────────────┼──────────────────────────────────┼──────────────────
 11   │ Text (文本)        │ Low-contrast text                │ var(--accent-11)
 12   │ Text               │ High-contrast text               │ var(--accent-12)
```

**Key design details:**
- Step 9 has the **highest chroma** (purest color) — ideal for logos, headers, accents.
- Steps 11-12 guarantee **Lc 60 and Lc 90 APCA** contrast ratios on step 2 backgrounds.
- Most step 9 colors are designed for **white foreground text**.
- Exceptions: Sky, Mint, Lime, Yellow, Amber use **dark foreground text** on steps 9-10.

### Alpha Variants (透明度变体)

Every step has an alpha variant designed to appear visually identical when overlaid
on the page background:

```css
/* Solid */
var(--red-1) ... var(--red-12)
/* Alpha */
var(--red-a1) ... var(--red-a12)
```

Alpha colors are especially powerful for overlays and backgrounds that need to
blend naturally with content behind them.

### Color Override & High Contrast (颜色覆盖与高对比度)

Components with `color` prop override theme accent locally. `highContrast` provides
stronger visual presence:

```jsx
<Button color="red">Delete</Button>
<Badge color="green" highContrast>Active</Badge>
```

### Custom Brand Color (自定义品牌色)

Override step 9 to inject brand: `--indigo-9: #3052f6; --indigo-a9: #3052f6;`

### CSS Bundle Optimization (CSS 包体积优化)

Color CSS is ~20% of total bundle. Import individual color files:
`@radix-ui/themes/tokens/colors/indigo.css` instead of full `styles.css`.

---

## 6. Typography 排版

### Type Scale (字号阶梯)

9-step scale — each step defines font size, line height, and letter spacing:

| Step | Size | Line Height | Letter Spacing |
|------|------|-------------|----------------|
| 1 | 12px | 16px | 0.0025em |
| 2 | 14px | 20px | 0em |
| 3 | 16px | 24px | 0em |
| 4 | 18px | 26px | -0.0025em |
| 5 | 20px | 28px | -0.005em |
| 6 | 24px | 30px | -0.00625em |
| 7 | 28px | 36px | -0.0075em |
| 8 | 35px | 40px | -0.01em |
| 9 | 60px | 60px | -0.025em |

### Typography Components (排版组件)

| Component | Element | Purpose |
|-----------|---------|---------|
| `<Heading>` | `<h1>`-`<h6>` | Page/section titles (标题) |
| `<Text>` | `<p>`, `<span>`, `<div>`, `<label>` | Body copy (正文) |
| `<Quote>` | `<q>` | Inline quotation (引用) |
| `<Blockquote>` | `<blockquote>` | Block quotation (块引用) |
| `<Code>` | `<code>` | Inline code (代码) |
| `<Em>` | `<em>` | Emphasis (强调) |
| `<Strong>` | `<strong>` | Strong importance (加粗) |
| `<Link>` | `<a>` | Hyperlinks (链接) |
| `<Kbd>` | `<kbd>` | Keyboard input (键盘键) |

### Common Typography Props

```jsx
<Heading size="6" weight="bold" align="center" trim="both">
  Page Title
</Heading>

<Text size="3" weight="regular" color="gray" highContrast>
  Body text content here.
</Text>

<Text as="p" size={{ initial: "2", md: "3" }}>
  Responsive text size
</Text>
```

Shared props: `size`, `weight` (`"light" | "regular" | "medium" | "bold"`),
`align`, `trim` (`"normal" | "start" | "end" | "both"`), `wrap` (`"wrap" | "nowrap" | "pretty" | "balance"`), `color`, `highContrast`.

### Font Weights (字重)

| Weight | Default Value |
|--------|---------------|
| Light | 300 |
| Regular | 400 |
| Medium | 500 |
| Bold | 700 |

### Default Font Families (默认字体)

| Type | Stack |
|------|-------|
| Text | `-apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, system-ui, sans-serif` |
| Code | `'Menlo', 'Consolas', monospace` |
| Em/Quote | `'Times New Roman', 'Times', serif` |

### Custom Font Setup (自定义字体)

```css
.radix-themes {
  --default-font-family: 'Inter', sans-serif;
  --heading-font-family: 'Cal Sans', sans-serif;
  --code-font-family: 'JetBrains Mono', monospace;
  --em-font-family: 'Newsreader', serif;
}
```

With Next.js `next/font`, use the `variable` option and assign via CSS:
`--default-font-family: var(--font-inter);`

---

## 7. Layout 布局

### Layout Components

| Component | Purpose | Key Props |
|-----------|---------|-----------|
| `<Box>` | Generic container (通用容器) | `display`, `p`, `width`, `height`, `position` |
| `<Flex>` | Flexbox container (弹性布局) | `direction`, `align`, `justify`, `gap`, `wrap` |
| `<Grid>` | CSS Grid container (网格布局) | `columns`, `rows`, `gap`, `flow`, `align`, `justify` |
| `<Container>` | Max-width wrapper (最大宽度容器) | `size` (`"1" \| "2" \| "3" \| "4"`) |
| `<Section>` | Vertical spacing section (垂直间距区域) | `size` (`"1" \| "2" \| "3"`) |

### Responsive Props Syntax (响应式属性语法)

All layout props accept responsive object values:

```jsx
<Flex direction={{ initial: "column", md: "row" }} gap={{ initial: "3", lg: "5" }}>
  <Box width={{ initial: "100%", md: "50%" }} display={{ initial: "none", sm: "block" }}>
    Content
  </Box>
</Flex>
```

### Breakpoints (断点)

| Key | Width | Target Device |
|-----|-------|---------------|
| `initial` | 0px | Phones portrait (手机竖屏) |
| `xs` | 520px | Phones landscape (手机横屏) |
| `sm` | 768px | Tablets portrait (平板竖屏) |
| `md` | 1024px | Tablets landscape (平板横屏) |
| `lg` | 1280px | Laptops (笔记本) |
| `xl` | 1640px | Desktops (台式机) |

### Common Layout Props

Available on **all** layout components:

| Category | Props |
|----------|-------|
| Padding | `p`, `px`, `py`, `pt`, `pr`, `pb`, `pl` |
| Width | `width`, `minWidth`, `maxWidth` |
| Height | `height`, `minHeight`, `maxHeight` |
| Position | `position`, `inset`, `top`, `right`, `bottom`, `left` |
| Flex child | `flexBasis`, `flexShrink`, `flexGrow` |
| Grid child | `gridArea`, `gridColumn`, `gridRow`, `gridColumnStart/End`, `gridRowStart/End` |
| Margin | `m`, `mx`, `my`, `mt`, `mr`, `mb`, `ml` (available on most components) |

---

## 8. Component Catalog 组件目录

### Layout Components 布局组件

| Component | Description |
|-----------|-------------|
| `Box` | Generic container — the most fundamental building block |
| `Flex` | Flexbox container with shorthand props for direction, alignment, gap |
| `Grid` | CSS Grid container with `columns`, `rows`, `gap` |
| `Container` | Constrains content to a max-width for readability |
| `Section` | Provides consistent vertical spacing between page sections |

### Typography Components 排版组件

| Component | Description |
|-----------|-------------|
| `Heading` | Renders `<h1>`–`<h6>` semantic headings |
| `Text` | Body copy — renders `<p>`, `<span>`, `<div>`, or `<label>` via `as` prop |
| `Blockquote` | Block-level quotation |
| `Quote` | Inline quotation |
| `Code` | Inline code snippet |
| `Em` | Italic emphasis |
| `Strong` | Bold emphasis |
| `Link` | Styled anchor with underline variants |
| `Kbd` | Keyboard shortcut indicator |

### Form Components 表单组件

| Component | Description |
|-----------|-------------|
| `Button` | Primary action trigger with `variant`, `size`, `color`, `loading` |
| `IconButton` | Compact button for icon-only actions |
| `TextField` | Single-line text input with `Root`/`Slot`/`Input` composition |
| `TextArea` | Multi-line text input |
| `Select` | Dropdown selection with `Root`/`Trigger`/`Content`/`Item` parts |
| `Checkbox` | Individual checkbox |
| `CheckboxGroup` | Groups multiple checkboxes with shared state |
| `CheckboxCards` | Visual card-based checkbox selection |
| `RadioGroup` | Groups radio buttons for single selection |
| `RadioCards` | Visual card-based radio selection |
| `Switch` | Toggle switch for boolean values |
| `Slider` | Range input slider |
| `SegmentedControl` | Tab-like segmented selection control |

### Data Display Components 数据展示组件

| Component | Description |
|-----------|-------------|
| `Avatar` | User/entity image with fallback initials |
| `Badge` | Small label for status, counts, categories |
| `Table` | Semantic table with `Header`/`Body`/`Row`/`Cell`/`ColumnHeaderCell`/`RowHeaderCell` |
| `DataList` | Key-value pair display for metadata |
| `Card` | Content container with surface, border, and shadow |
| `Callout` | Informational/warning message with `Root`/`Icon`/`Text` |
| `Inset` | Aligns content flush to parent card edges |

### Feedback Components 反馈组件

| Component | Description |
|-----------|-------------|
| `Dialog` | Modal dialog with `Root`/`Trigger`/`Content`/`Title`/`Description`/`Close` |
| `AlertDialog` | Confirmation dialog requiring explicit user action |
| `Progress` | Determinate progress bar |
| `Spinner` | Animated loading indicator with `loading` prop for conditional display |
| `Skeleton` | Content placeholder preserving target dimensions during loading |

### Navigation Components 导航组件

| Component | Description |
|-----------|-------------|
| `DropdownMenu` | Action menu triggered by a button, with `Root`/`Trigger`/`Content`/`Item`/`Sub` |
| `ContextMenu` | Right-click menu with `Root`/`Trigger`/`Content`/`Item`/`Sub` |
| `Tabs` | Tabbed content sections with `Root`/`List`/`Trigger`/`Content` |
| `HoverCard` | Displays supplementary content on hover |
| `Popover` | General-purpose popup with `Root`/`Trigger`/`Content`/`Close` |
| `Tooltip` | Brief informational tooltip on hover/focus |

### Utility Components 工具组件

| Component | Description |
|-----------|-------------|
| `Separator` | Visual divider between content sections |
| `ScrollArea` | Styled scrollable area with custom scrollbars |
| `AspectRatio` | Maintains a fixed width-to-height ratio |
| `VisuallyHidden` | Hides content visually while keeping it accessible to screen readers |
| `Portal` | Renders children outside normal DOM hierarchy |
| `Reset` | Strips default browser styles for composing custom elements within Themes |
| `Theme` | Root theme provider — configures the design system |
| `ThemePanel` | Drop-in UI for live theme configuration preview |

### Shared Component Props (通用组件属性)

Most interactive components share these props:

| Prop | Description |
|------|-------------|
| `size` | Component size scale (usually `"1"` to `"4"`) |
| `variant` | Visual style (`"solid"`, `"soft"`, `"outline"`, `"ghost"`, `"surface"`, `"classic"`) |
| `color` | Override theme accent for this component |
| `highContrast` | Stronger visual presence |
| `radius` | Override theme radius for this component |
| `m`, `mx`, `my`, etc. | Margin spacing props |

### Component Composition Example

```jsx
<Dialog.Root>
  <Dialog.Trigger>
    <Button>Edit Profile</Button>
  </Dialog.Trigger>
  <Dialog.Content maxWidth="450px">
    <Dialog.Title>Edit Profile</Dialog.Title>
    <Flex direction="column" gap="3">
      <label>
        <Text as="div" size="2" mb="1" weight="bold">Name</Text>
        <TextField.Root placeholder="Enter your name" />
      </label>
    </Flex>
    <Flex gap="3" mt="4" justify="end">
      <Dialog.Close>
        <Button variant="soft" color="gray">Cancel</Button>
      </Dialog.Close>
      <Dialog.Close>
        <Button>Save</Button>
      </Dialog.Close>
    </Flex>
  </Dialog.Content>
</Dialog.Root>
```

---

## 9. Radix Primitives Deep Dive 基元深度解析

Radix Primitives (`@radix-ui/react-*`) are the **unstyled, accessible behavior layer**
that powers Radix Themes. They can be used independently for full style control.

### Key Primitives (核心基元)

| Primitive | Parts | Description |
|-----------|-------|-------------|
| **Dialog** | Root, Trigger, Portal, Overlay, Content, Title, Description, Close | Modal overlay dialog (模态对话框) |
| **Popover** | Root, Trigger, Portal, Content, Arrow, Close | Non-modal popup (弹出框) |
| **DropdownMenu** | Root, Trigger, Portal, Content, Item, Group, Label, Separator, Sub, CheckboxItem, RadioGroup, RadioItem | Action menu (下拉菜单) |
| **ContextMenu** | Root, Trigger, Portal, Content, Item, Sub, CheckboxItem, RadioGroup, RadioItem | Right-click menu (右键菜单) |
| **NavigationMenu** | Root, List, Item, Trigger, Content, Link, Viewport, Indicator | Site navigation (导航菜单) |
| **Accordion** | Root, Item, Header, Trigger, Content | Collapsible sections (手风琴) |
| **Tabs** | Root, List, Trigger, Content | Tabbed content (标签页) |
| **Select** | Root, Trigger, Value, Portal, Content, Viewport, Item, ItemText, ItemIndicator, Group, Label, Separator, ScrollUpButton, ScrollDownButton | Native-like select (选择器) |
| **Slider** | Root, Track, Range, Thumb | Range input (滑块) |
| **Switch** | Root, Thumb | Toggle switch (开关) |
| **Checkbox** | Root, Indicator | Checkable input (复选框) |
| **RadioGroup** | Root, Item, Indicator | Single-select group (单选组) |
| **Toast** | Provider, Root, Title, Description, Action, Close, Viewport | Notification (通知) |
| **Tooltip** | Provider, Root, Trigger, Portal, Content, Arrow | Hover tip (提示) |
| **HoverCard** | Root, Trigger, Portal, Content, Arrow | Hover preview (悬浮卡) |
| **AlertDialog** | Root, Trigger, Portal, Overlay, Content, Title, Description, Cancel, Action | Confirmation dialog (确认对话框) |
| **Collapsible** | Root, Trigger, Content | Show/hide content (折叠) |
| **Form** | Root, Field, Label, Control, Message, ValidityMatcher, Submit | Accessible forms (表单) |
| **Menubar** | Root, Menu, Trigger, Portal, Content, Item, Sub | Application menubar (菜单栏) |
| **Toolbar** | Root, Button, Separator, Link, ToggleGroup, ToggleItem | Action toolbar (工具栏) |
| **Toggle** | Root | On/off toggle (切换) |
| **ToggleGroup** | Root, Item | Multi-toggle set (切换组) |
| **ScrollArea** | Root, Viewport, Scrollbar, Thumb, Corner | Custom scrollbar (滚动区域) |
| **Progress** | Root, Indicator | Progress bar (进度条) |

### Additional Primitives

AspectRatio, Avatar, Label, Separator, Slot (powers `asChild`), VisuallyHidden,
Portal, Direction Provider (RTL/LTR), Accessible Icon, One-Time Password Field,
Password Toggle Field.

### Controlled vs Uncontrolled (受控 vs 非受控)

Every stateful primitive supports both patterns:

```jsx
// Uncontrolled — primitive manages its own state
<Accordion.Root type="single" defaultValue="item-1">
  <Accordion.Item value="item-1">...</Accordion.Item>
</Accordion.Root>

// Controlled — you manage state
const [value, setValue] = useState('item-1');
<Accordion.Root type="single" value={value} onValueChange={setValue}>
  {/* ... */}
</Accordion.Root>
```

### Composition API with `asChild`

```jsx
// Compose multiple primitives via asChild
<Tooltip.Trigger asChild>
  <Dialog.Trigger asChild>
    <Button>Open with tooltip</Button>
  </Dialog.Trigger>
</Tooltip.Trigger>
```

**Caveat**: When composing multiple primitives with `asChild`, `data-state`
attributes from outer primitives may conflict. Use controlled mode to work around.

---

## 10. shadcn/ui Relationship 与 shadcn/ui 的关系

Both share the same Radix Primitives foundation. The difference is distribution
and styling strategy.

### Key Differences (关键差异)

| Aspect | Radix Themes | shadcn/ui |
|--------|-------------|-----------|
| **Distribution** | npm package install | Copy code into your project |
| **Ownership** | Library dependency | You own the code |
| **Styling** | Vanilla CSS, CSS variables | Tailwind CSS |
| **Customization** | Theme props + CSS overrides | Edit source code directly |
| **Bundle** | ~40-50 KB | Depends on components used |
| **Updates** | npm update | Manual re-copy or git merge |
| **Design system** | Built-in complete system | Bring your own (Tailwind) |
| **Learning curve** | Lower — use props | Higher — understand internals |

### When to Choose Each (何时选择)

**Choose Radix Themes when:**
- You want a production-ready UI immediately (快速上线)
- Building internal tools, dashboards, admin panels (内部工具)
- Consistent design without a dedicated design team (无设计团队)
- You prefer not to maintain component source code (不想维护组件源码)
- You don't use Tailwind CSS (不使用 Tailwind)

**Choose shadcn/ui when:**
- You need deep customization for a unique brand identity (深度定制)
- Your project already uses Tailwind CSS extensively (已用 Tailwind)
- You want full control over every component's internals (完全控制)
- You need to extend or modify component behavior (扩展行为)
- You prefer owning your dependency code (拥有依赖代码)

### Migration & Coexistence (迁移与共存)

- **shadcn → Themes**: Replace Tailwind classes with prop-based API (`color`/`variant`/`size`). Both share Radix Primitives, so behavior logic is compatible.
- **Themes → shadcn**: Extract primitives, re-style with Tailwind utilities.
- **Both together**: Possible — use Themes for standard components, shadcn for highly custom ones. Watch for CSS conflicts.

---

## 11. Best Practices 最佳实践

### When to Use Themes vs Primitives (何时选择 Themes 与 Primitives)

| Scenario | Recommendation |
|----------|---------------|
| Rapid prototyping / internal tools | **Themes** — ready to use |
| Unique brand design system | **Primitives** — full style control |
| Need accessible behavior only | **Primitives** — zero style baggage |
| Consistent UI without designer | **Themes** — built-in design system |
| Highly custom component UX | **Primitives** — compose your own |

### Accessibility Patterns (无障碍模式)

1. **Use semantic HTML**: Radix components output correct semantic elements by default.
   Don't override with generic `<div>` unless necessary.

2. **Preserve keyboard navigation**: When using `asChild`, ensure the target element is
   keyboard-accessible (focusable and activatable).

3. **Label everything**: Use `Dialog.Title`, `Dialog.Description`, `AlertDialog.Title`
   etc. — these set `aria-labelledby` and `aria-describedby`.

4. **VisuallyHidden for icon-only buttons**:
   ```jsx
   <IconButton>
     <MagnifyingGlassIcon />
     <VisuallyHidden>Search</VisuallyHidden>
   </IconButton>
   ```

5. **Color contrast**: Steps 11-12 guarantee APCA Lc 60/90 on step 2 backgrounds.
   Don't use steps 3-8 for text — they won't pass contrast requirements.

### Responsive Design Patterns (响应式设计模式)

1. **Mobile-first**: Use `initial` for the mobile default, override at larger breakpoints:
   ```jsx
   <Grid columns={{ initial: "1", sm: "2", lg: "3" }} gap="4">
   ```

2. **Conditional display**: Hide/show elements responsively:
   ```jsx
   <Box display={{ initial: "none", md: "block" }}>Desktop only</Box>
   <Box display={{ initial: "block", md: "none" }}>Mobile only</Box>
   ```

3. **Responsive text sizing**:
   ```jsx
   <Heading size={{ initial: "5", md: "7", xl: "9" }}>Title</Heading>
   ```

4. **Section + Container for page structure**:
   ```jsx
   <Section size={{ initial: "1", md: "2" }}>
     <Container size="3">{/* max-width content */}</Container>
   </Section>
   ```

### Performance Tips (性能建议)

1. **Tree-shake colors**: Import individual color CSS files instead of the full bundle
   to save ~20% CSS size.

2. **Avoid unnecessary Theme nesting**: Each `<Theme>` creates a wrapper div with
   CSS variables. Nest only when you need to override accent/appearance.

3. **Use `loading` prop wisely**: Components like `Spinner` and `Skeleton` accept a
   `loading` boolean — they preserve child dimensions while loading, avoiding layout
   shift.

4. **Prefer Server Components**: Radix Themes components work in React Server
   Components for non-interactive parts (Box, Flex, Text, Heading, etc.). Only
   interactive components need `"use client"`.

### Styling & Customization Tips (样式定制建议)

1. **CSS variable overrides** on `.radix-themes` selector — the primary mechanism.
2. **Avoid `!important`** — use `.radix-themes` specificity instead.
3. **Color aliasing** — remap `--red-1: var(--crimson-1)` etc. for semantic names.
4. **className** — all components accept `className` for additional styling.

### Common Patterns (常用模式)

```jsx
// Loading state
<Button loading>Submitting...</Button>
<Skeleton loading={isLoading}><Text>Loaded content</Text></Skeleton>

// Card with inset image
<Card size="2">
  <Inset clip="padding-box" side="top" pb="current">
    <img src="/hero.jpg" style={{ width: '100%', objectFit: 'cover' }} />
  </Inset>
  <Text as="p" size="3">Card content below the image.</Text>
</Card>

// Data list for metadata
<DataList.Root>
  <DataList.Item>
    <DataList.Label minWidth="88px">Status</DataList.Label>
    <DataList.Value>
      <Badge color="jade" variant="soft" radius="full">Active</Badge>
    </DataList.Value>
  </DataList.Item>
</DataList.Root>
```

---

## Quick Reference 速查表

### Import Pattern

```jsx
import { Theme, Button, Flex, Text, Dialog } from '@radix-ui/themes';
import '@radix-ui/themes/styles.css';
```

### Variant Names

| Variant | Use Case |
|---------|----------|
| `solid` | Primary actions, high emphasis |
| `soft` | Secondary actions, subtle emphasis |
| `outline` | Tertiary actions, bordered |
| `ghost` | Minimal UI, text-like buttons |
| `surface` | Cards, form inputs |
| `classic` | Traditional raised appearance |

### Size Scale Convention

Most components use `"1"` to `"4"` (some up to `"9"` for typography):
- `"1"` — compact / small
- `"2"` — default
- `"3"` — comfortable / medium
- `"4"` — large / prominent

### Key URLs

| Resource | URL |
|----------|-----|
| Documentation | https://www.radix-ui.com/themes/docs |
| Components Playground | https://www.radix-ui.com/themes/playground |
| Color Palette Tool | https://www.radix-ui.com/colors/custom |
| GitHub Repository | https://github.com/radix-ui/themes |
| Radix Primitives | https://www.radix-ui.com/primitives |
| Radix Colors | https://www.radix-ui.com/colors |
| NPM Package | https://www.npmjs.com/package/@radix-ui/themes |

---

*End of Radix Themes Knowledge File*
