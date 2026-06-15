# DaisyUI — Component Library Knowledge File (组件库知识文件)

---
name: DaisyUI
publisher: Pouya Saadeghi (@saadeghi)
url: https://daisyui.com
github: https://github.com/saadeghi/daisyui
npm: daisyui
license: MIT
stars: ~40,300+ (2026-02)
contributors: 300+
weekly_downloads: ~530,000+
total_installs: 22M+ (2025 annual)
latest_version: 5.5.18 (2026-02-05)
study_date: 2026-02-18
author: zhi.qu
---

## 1. Overview (概述)

### What is DaisyUI (什么是 DaisyUI)

DaisyUI is the **most popular free and open-source component library for Tailwind CSS**. It works
as a **Tailwind CSS plugin (Tailwind CSS 插件)** that adds semantic, human-readable component
class names on top of Tailwind's utility-first foundation — bringing a "Bootstrap-like" workflow
to modern Tailwind development.

> "Use component class names like `btn`, `card`, `modal` — then customize with Tailwind utility
> classes. No JavaScript, no framework lock-in." — DaisyUI

### Core Identity (核心定位)

| Attribute           | Detail                                                       |
| ------------------- | ------------------------------------------------------------ |
| Created by          | Pouya Saadeghi                                               |
| Initial release     | 2021                                                         |
| GitHub stars        | ~40,300+ (Feb 2026)                                          |
| Weekly NPM DL       | ~530,000+                                                    |
| Total installs      | 22M+ (2025)                                                  |
| Open source usage   | 428,000+ projects on GitHub                                  |
| Language            | Svelte (41.9%), JS (29.6%), Astro (15.8%), CSS (12.1%)       |
| Architecture        | Pure CSS Tailwind plugin — zero JavaScript runtime           |
| Frameworks          | React, Vue, Svelte, Astro, Next.js, Nuxt, SvelteKit, plain HTML |
| Components          | 65 components, 35 built-in themes                            |
| Dependencies        | Zero (since v5)                                              |
| Philosophy          | Semantic CSS · Framework-agnostic · Pure CSS · Themeable     |

### Who Uses DaisyUI (谁在使用)

Engineers at **Meta, Alibaba, Amazon, Adobe, Google Cloud** use DaisyUI. It is also adopted by
platforms like **Upwork** and **ChatGPT**. Ranking among the **top 400 repositories** on GitHub,
DaisyUI is the de facto standard for Tailwind-based component styling.

### Why It Matters for UED (为什么对体验设计重要)

- **88% fewer class names (减少 88% 的类名)**: Drastically shorter markup vs raw Tailwind.
- **~79% smaller DOM**: Semantic classes replace long utility chains.
- **Zero JS runtime (零 JS 运行时)**: Pure CSS — no hydration cost, no bundle bloat.
- **Framework freedom (框架自由)**: Works in any HTML-based environment.
- **35 themes out-of-the-box**: Instant dark mode, brand theming, prototyping themes.
- **Rapid prototyping (快速原型)**: Production-quality UI with minimal markup.

---

## 2. Architecture (架构)

### How DaisyUI Works (工作原理)

DaisyUI is **not a JavaScript component framework** — it is a **Tailwind CSS plugin** that
injects CSS component classes during build time. It adds no JavaScript to your bundle.

```
HTML/JSX Markup ──▶ Tailwind Engine ◀── DaisyUI Plugin ──▶ Final CSS (No JS emitted)
```

Key architectural facts:

- **Plugin model (插件模型)**: DaisyUI registers as a Tailwind plugin, not a standalone library.
- **Build-time only (仅构建时)**: All styles resolve at build time; nothing ships as runtime JS.
- **CSS-only components**: `btn`, `card`, `modal` are pure CSS classes — interactive behaviors
  (open/close, animation) rely on native HTML/CSS (`:checked`, `<dialog>`, `<details>`).
- **Additive layer (附加层)**: DaisyUI sits on top of Tailwind — all Tailwind utilities remain
  available and can override DaisyUI defaults.

### Installation — Tailwind CSS v4 (安装 — Tailwind v4)

```bash
npm i -D daisyui@latest
```

Add to your CSS file:

```css
@import "tailwindcss";
@plugin "daisyui";
```

That's it — no `tailwind.config.js` modification needed in Tailwind v4.

### Installation — Tailwind CSS v3 (安装 — Tailwind v3)

```bash
npm i -D daisyui@v4
```

```js
// tailwind.config.js
import daisyui from "daisyui";

export default {
  plugins: [daisyui],
};
```

### CDN Usage (CDN 使用)

For prototyping without a build step:

```html
<link href="https://cdn.jsdelivr.net/npm/daisyui@5/daisyui.css" rel="stylesheet" />
<script src="https://cdn.tailwindcss.com"></script>
```

### Quick Init (快速初始化)

```bash
npm init daisyui
```

This single command installs Tailwind CSS, PostCSS, and DaisyUI together with proper config.

---

## 3. Design Philosophy (设计理念)

### Semantic over Utility-only (语义优先于纯工具类)

DaisyUI's core belief: **component-level intent should be expressed in class names**.
Raw Tailwind for a button: ~12 classes. DaisyUI: `btn btn-primary` (2 classes).
Result: **88% fewer class names**, **~79% smaller DOM**, consistent design tokens.

### Pure CSS, No JavaScript (纯 CSS，无 JavaScript)

DaisyUI components are entirely CSS-based. Interactive patterns use native HTML/CSS mechanisms:
- `<dialog>` for modals
- `<details>` / `<summary>` for accordions and collapsibles
- `:checked` pseudo-class for toggles, swaps, and theme controllers
- CSS animations for loading spinners, countdowns, transitions

This means **zero JavaScript dependencies, zero hydration, zero bundle impact**.

### Framework Agnosticism (框架无关)

Since DaisyUI is pure CSS class names, it works identically in:
- Plain HTML
- React / Next.js (via `className`)
- Vue / Nuxt (via `class`)
- Svelte / SvelteKit (via `class`)
- Astro
- Angular
- Any templating engine that outputs HTML

### Customize with Tailwind (用 Tailwind 定制)

DaisyUI encourages a two-layer approach:
1. **DaisyUI class** for the component structure: `btn`, `card`, `modal`
2. **Tailwind utilities** for customization: `btn btn-primary w-full rounded-full shadow-lg`

This "semantic foundation + utility customization" is the core design principle.

### Accessibility (无障碍)

DaisyUI v5 incorporates accessibility improvements:
- Semantic HTML elements (`<dialog>`, `<nav>`, `<details>`)
- Keyboard-navigable components
- Focus-visible styles
- ARIA-friendly patterns
- Proper color contrast in built-in themes

---

## 4. Theming System (主题系统)

### 35 Built-in Themes (35 个内置主题)

DaisyUI ships with 35 carefully designed themes. By default only `light` and `dark` are enabled.

**Light themes (20):** light, cupcake, bumblebee, emerald, corporate, retro, cyberpunk,
valentine, garden, lofi, pastel, fantasy, wireframe, cmyk, autumn, acid, lemonade, winter,
nord, caramellatte, silk

**Dark themes (15):** dark, synthwave, halloween, forest, aqua, black, luxury, dracula,
business, night, coffee, dim, sunset, abyss

### Enabling Themes (启用主题)

```css
/* Enable all 35 themes */
@plugin "daisyui" {
  themes: all;
}

/* Enable specific themes */
@plugin "daisyui" {
  themes: light --default, dark --prefersdark, synthwave, cyberpunk, nord;
}
```

### Theme CSS Variables (主题 CSS 变量)

Each theme defines CSS custom properties in OKLCH format. Themes also control radii, borders,
depth, and noise:

```css
[data-theme="mytheme"] {
  --color-primary: oklch(65% 0.25 260);
  --color-primary-content: oklch(98% 0.01 260);
  --color-secondary: oklch(70% 0.18 150);
  --color-accent: oklch(75% 0.2 50);
  --color-neutral: oklch(30% 0.02 260);
  --color-base-100: oklch(98% 0.005 260);
  --color-base-200: oklch(95% 0.008 260);
  --color-base-300: oklch(90% 0.01 260);
  --color-base-content: oklch(25% 0.02 260);
  --color-info: oklch(70% 0.18 230);
  --color-success: oklch(72% 0.19 155);
  --color-warning: oklch(80% 0.18 80);
  --color-error: oklch(65% 0.22 25);
  --radius-box: 1rem;  --border: 1px;  --depth: 1;  --noise: 0;
}
```

### Creating Custom Themes (创建自定义主题)

Use the **Theme Generator** at [daisyui.com/theme-generator](https://daisyui.com/theme-generator/),
or define manually in CSS:

```css
@plugin "daisyui" { themes: light --default, dark --prefersdark, mytheme; }
```

### Theme Controller (主题控制器)

DaisyUI provides a pure-CSS theme switching mechanism via the `theme-controller` class:

```html
<!-- Toggle between light and synthwave -->
<input type="checkbox" value="synthwave" class="toggle theme-controller" />

<!-- Radio buttons for multiple themes -->
<input type="radio" name="theme" value="light" class="btn theme-controller" aria-label="Light" />
<input type="radio" name="theme" value="dark" class="btn theme-controller" aria-label="Dark" />
<input type="radio" name="theme" value="cyberpunk" class="btn theme-controller" aria-label="Cyberpunk" />
```

The theme controller works via CSS only. To persist the selection, add JS for localStorage.

### Per-element Theme Override (单元素主题覆盖)

Apply a different theme to any element and its children using `data-theme`. Nesting has no
depth limit:

```html
<html data-theme="light">
  <div data-theme="dark"><button class="btn btn-primary">Dark themed</button></div>
  <div data-theme="cyberpunk"><div class="card bg-base-100">Cyberpunk card</div></div>
</html>
```

---

## 5. Color System (色彩系统)

### Semantic Colors (语义色彩)

DaisyUI replaces Tailwind's palette-based colors (blue-500, red-600) with **semantic,
purpose-driven color names (语义化、目的驱动的色彩名称)**:

**Brand colors (品牌色)** — each has a `-content` counterpart for foreground text:

| Color Name    | CSS Variable          | Purpose (用途)                       |
| ------------- | --------------------- | ------------------------------------ |
| `primary`     | `--color-primary`     | Primary brand color (主品牌色)        |
| `secondary`   | `--color-secondary`   | Secondary brand color (次品牌色)      |
| `accent`      | `--color-accent`      | Accent/highlight color (强调色)       |
| `neutral`     | `--color-neutral`     | Neutral dark, unsaturated UI (中性色) |

**Base colors (基础色)** — page surface and default text:

| Color Name      | CSS Variable            | Purpose                              |
| --------------- | ----------------------- | ------------------------------------ |
| `base-100`      | `--color-base-100`      | Page background (页面底色)            |
| `base-200`      | `--color-base-200`      | Slightly darker, for elevation       |
| `base-300`      | `--color-base-300`      | Darker still, deeper elevation       |
| `base-content`  | `--color-base-content`  | Default text color (基础文本色)       |

**State colors (状态色)** — each has a `-content` counterpart:

| Color Name | CSS Variable       | Purpose                              |
| ---------- | ------------------ | ------------------------------------ |
| `info`     | `--color-info`     | Informational messages (信息提示)     |
| `success`  | `--color-success`  | Success/safe state (成功状态)         |
| `warning`  | `--color-warning`  | Warning/caution state (警告状态)      |
| `error`    | `--color-error`    | Error/danger state (错误状态)         |

### OKLCH Color Format

DaisyUI v5 uses **OKLCH** (Oklab Lightness Chroma Hue) for color definitions, a perceptually
uniform color space that provides:
- Consistent perceived lightness across hues
- Better color interpolation for gradients
- More predictable contrast ratios

### Using Colors (使用方式)

Colors work as standard Tailwind utility class modifiers (`bg-primary`, `text-base-content`,
`border-secondary`, etc.). Compatible prefixes: `bg-`, `text-`, `border-`, `from-`, `via-`,
`to-`, `ring-`, `fill-`, `stroke-`, `shadow-`, `outline-`, `divide-`.

**Opacity modifiers** create text hierarchy — consistent across all themes:

```html
<p class="text-base-content">Full</p>
<p class="text-base-content/70">Secondary</p>
<p class="text-base-content/50">Muted</p>
```

**Content color pairing (内容色配对)**: Components automatically pair background with text.
`btn-primary` sets `bg-primary` + `text-primary-content` for guaranteed contrast.

---

## 6. Component Catalog (组件目录)

DaisyUI v5 provides **65 components** across 7 categories. All are pure CSS — no JS required.

### 6.1 Actions (操作类)

| Component          | Class Name          | Description                                            |
| ------------------ | ------------------- | ------------------------------------------------------ |
| Button             | `btn`               | Enables user actions and choices                       |
| Dropdown           | `dropdown`          | Opens a menu or element on click                       |
| Modal              | `modal`             | Dialog overlay using `<dialog>` element                |
| Swap               | `swap`              | Toggles visibility of two elements via checkbox        |
| Theme Controller   | `theme-controller`  | Switches page theme via checked input                  |

```html
<button class="btn">Default</button>
<button class="btn btn-primary">Primary</button>
<button class="btn btn-secondary btn-outline">Outline</button>
<button class="btn btn-accent btn-sm">Small Accent</button>
```

### 6.2 Data Display (数据展示)

| Component       | Class Name         | Description                                           |
| --------------- | ------------------ | ----------------------------------------------------- |
| Accordion       | `accordion`        | Show/hide content, one item open at a time            |
| Avatar          | `avatar`           | Thumbnail for users or entities                       |
| Badge           | `badge`            | Small status indicator label                          |
| Calendar        | `calendar` ★       | Calendar date display styling                         |
| Card            | `card`             | Groups and displays content                           |
| Carousel        | `carousel`         | Scrollable images/content                             |
| Chat Bubble     | `chat`             | Conversation messages with author info                |
| Collapse        | `collapse`         | Show/hide content via `<details>`                     |
| Countdown       | `countdown`        | Number transition effect (0–999)                      |
| Diff            | `diff`             | Side-by-side comparison of two items                  |
| Kbd             | `kbd`              | Keyboard shortcut display                             |
| List            | `list` ★           | Vertical layout for information rows                  |
| Stat            | `stat`             | Numbers and data in a block                           |
| Status          | `status` ★         | Small icon for online/offline/error state             |
| Table           | `table`            | Structured data in table format                       |
| Timeline        | `timeline`         | Chronological event list                              |
| Toast           | `toast`            | Stacked notification positioned at page corner        |

★ = New in DaisyUI v5

```html
<div class="card bg-base-100 w-96 shadow-xl">
  <figure><img src="/photo.jpg" alt="Photo" /></figure>
  <div class="card-body">
    <h2 class="card-title">Title <div class="badge badge-secondary">NEW</div></h2>
    <p>Description.</p>
    <div class="card-actions justify-end"><button class="btn btn-primary">Buy Now</button></div>
  </div>
</div>
```

### 6.3 Data Input (数据输入)

| Component       | Class Name         | Description                                           |
| --------------- | ------------------ | ----------------------------------------------------- |
| Checkbox        | `checkbox`         | Select or deselect a value                            |
| Fieldset        | `fieldset` ★       | Groups related form elements with legend              |
| File Input      | `file-input`       | File upload field                                     |
| Filter          | `filter` ★         | Radio button group with reset                         |
| Label           | `label` ★          | Name/title for an input field                         |
| Radio           | `radio`            | Single selection from options                         |
| Range           | `range`            | Value selection via slider                            |
| Rating          | `rating`           | Star-based rating input                               |
| Select          | `select`           | Dropdown selection                                    |
| Text Input      | `input`            | Single-line text entry                                |
| Textarea        | `textarea`         | Multi-line text entry                                 |
| Toggle          | `toggle`           | Switch button (styled checkbox)                       |
| Validator       | `validator` ★      | Validation styling for form elements                  |

★ = New in DaisyUI v5

```html
<fieldset class="fieldset">
  <legend class="fieldset-legend">Account</legend>
  <label class="label">Username</label>
  <input type="text" class="input input-bordered w-full" placeholder="Username" />
  <label class="label">Password</label>
  <input type="password" class="input input-bordered w-full" placeholder="Password" />
</fieldset>
```

### 6.4 Layout (布局类)

| Component           | Class Name       | Description                                        |
| ------------------- | ---------------- | -------------------------------------------------- |
| Divider             | `divider`        | Separates content vertically or horizontally       |
| Drawer              | `drawer`         | Grid layout with slide-in sidebar                  |
| FAB / Speed Dial    | `fab` ★          | Floating action button at bottom corner            |
| Footer              | `footer`         | Logo, copyright, and navigation links              |
| Hero                | `hero`           | Large display box with title and description       |
| Indicator           | `indicator`      | Places element on corner of another element        |
| Join                | `join`           | Groups items with connected border radius          |
| Mask                | `mask`           | Crops content to common shapes                     |
| Stack               | `stack`          | Visually stacks elements on top of each other      |

★ = New in DaisyUI v5

```html
<div class="hero min-h-screen bg-base-200">
  <div class="hero-content text-center">
    <div class="max-w-md">
      <h1 class="text-5xl font-bold">Hello</h1>
      <p class="py-6">Welcome.</p>
      <button class="btn btn-primary">Get Started</button>
    </div>
  </div>
</div>
```

### 6.5 Navigation (导航类)

| Component         | Class Name        | Description                                         |
| ----------------- | ----------------- | --------------------------------------------------- |
| Breadcrumbs       | `breadcrumbs`     | Hierarchical navigation path                        |
| Dock              | `dock` ★          | Bottom navigation bar (sticky)                      |
| Link              | `link`            | Styled anchor with underline                        |
| Menu              | `menu`            | Vertical/horizontal link list                       |
| Navbar            | `navbar`          | Top navigation bar                                  |
| Pagination        | `pagination`/`join`| Page navigation button group                       |
| Steps             | `steps`           | Step-by-step progress indicator                     |
| Tabs              | `tab`             | Tabbed content switching                            |

★ = New in DaisyUI v5

```html
<div class="navbar bg-base-100">
  <div class="navbar-start"><a class="btn btn-ghost text-xl">Brand</a></div>
  <div class="navbar-center hidden lg:flex">
    <ul class="menu menu-horizontal px-1"><li><a>Home</a></li><li><a>About</a></li></ul>
  </div>
  <div class="navbar-end"><a class="btn btn-primary">Sign Up</a></div>
</div>
```

### 6.6 Feedback (反馈类)

| Component       | Class Name       | Description                                          |
| --------------- | ---------------- | ---------------------------------------------------- |
| Alert           | `alert`          | Informational/warning/error messages                 |
| Loading         | `loading`        | Spinner/dots/ring/ball animation indicators          |
| Progress        | `progress`       | Linear progress bar                                  |
| Radial Progress | `radial-progress`| Circular progress indicator                          |
| Skeleton        | `skeleton`       | Loading placeholder for content                      |
| Tooltip         | `tooltip`        | Contextual message on hover                          |

```html
<div class="alert alert-info">
  <span>New update available. Please refresh.</span>
</div>

<span class="loading loading-spinner loading-lg"></span>

<progress class="progress progress-primary w-56" value="70" max="100"></progress>
```

### 6.7 Mockup (模型展示)

| Component       | Class Name          | Description                                       |
| --------------- | ------------------- | ------------------------------------------------- |
| Browser Mockup  | `mockup-browser`    | Box that looks like a browser window              |
| Code Mockup     | `mockup-code`       | Code editor–styled block                          |
| Phone Mockup    | `mockup-phone`      | iPhone-like device frame                          |
| Window Mockup   | `mockup-window`     | OS window–styled box                              |

```html
<div class="mockup-browser bg-base-300 border">
  <div class="mockup-browser-toolbar"><div class="input">https://daisyui.com</div></div>
  <div class="bg-base-200 flex justify-center px-4 py-16">Hello!</div>
</div>
```

### 6.8 Special / Interactive (特殊/交互)

| Component         | Class Name        | Description                                        |
| ----------------- | ----------------- | -------------------------------------------------- |
| Hover 3D Card     | `hover-3d` ★      | 3D tilt effect on hover based on mouse position   |
| Hover Gallery     | `hover-gallery` ★ | Image gallery revealing on horizontal hover        |
| Text Rotate       | `text-rotate` ★   | Looping text animation (up to 6 lines)            |
| Tag               | `tag` ★           | Tagging/labeling element                           |

★ = New in DaisyUI v5

---

## 7. Size System (尺寸系统)

### Consistent Sizing (一致的尺寸)

DaisyUI uses a consistent size scale across all sizeable components:

| Modifier | Name         | Description                |
| -------- | ------------ | -------------------------- |
| `xs`     | Extra Small  | Compact, dense UI          |
| `sm`     | Small        | Smaller than default       |
| `md`     | Medium       | Default size (often implicit) |
| `lg`     | Large        | Larger, more prominent     |
| `xl`     | Extra Large  | Maximum built-in size      |

```html
<button class="btn btn-xs">Tiny</button>
<button class="btn btn-sm">Small</button>
<button class="btn">Medium</button>
<button class="btn btn-lg">Large</button>
<button class="btn btn-xl">Extra Large</button>
```

### Responsive Sizing (响应式尺寸)

Combine with Tailwind's responsive breakpoints:

```html
<!-- Small on mobile, large on desktop -->
<button class="btn btn-sm lg:btn-lg">Responsive Button</button>
```

---

## 8. Component Variants (组件变体)

### Color Variants (色彩变体)

All color-aware components support semantic modifiers: `btn-primary`, `btn-secondary`,
`btn-accent`, `btn-neutral`, `btn-info`, `btn-success`, `btn-warning`, `btn-error`.

Same pattern for: `badge-primary`, `alert-warning`, `checkbox-success`, `progress-error`,
`toggle-accent`, `input-primary`, etc.

### Style Modifiers (样式修饰符)

Buttons support multiple visual styles:

| Modifier      | Effect                                        |
| ------------- | --------------------------------------------- |
| `btn-outline` | Transparent background with colored border    |
| `btn-ghost`   | No background or border, text only            |
| `btn-link`    | Styled as an underlined text link             |
| `btn-glass`   | Semi-transparent glassmorphism effect         |
| `btn-soft`    | Soft/muted background variant                 |
| `btn-dash`    | Dashed border style                           |

```html
<button class="btn btn-outline btn-primary">Outline</button>
<button class="btn btn-ghost">Ghost</button>
<button class="btn btn-link">Link</button>
```

### State & Shape Modifiers (状态/形状修饰符)

- **State**: `btn-active`, `btn-disabled`, or HTML `disabled` attribute
- **Shape**: `btn-circle`, `btn-square`, `btn-wide`, `btn-block`
- **Loading**: Add `<span class="loading loading-spinner"></span>` inside any button

---

## 9. Integration Patterns (集成模式)

### Framework Usage (各框架使用方式)

Since DaisyUI is pure CSS, the only difference across frameworks is the class attribute name:

| Framework         | Attribute     | Example                                       |
| ----------------- | ------------- | --------------------------------------------- |
| React / Next.js   | `className`   | `<button className="btn btn-primary">Go</button>` |
| Vue / Nuxt        | `class`       | `<button class="btn btn-primary">Go</button>`  |
| Svelte / SvelteKit| `class`       | `<button class="btn btn-primary">Go</button>`  |
| Astro             | `class`       | `<button class="btn btn-primary">Go</button>`  |
| Plain HTML        | `class`       | `<button class="btn btn-primary">Go</button>`  |

```jsx
// React example — identical markup to all frameworks
export function LoginForm() {
  return (
    <div className="card bg-base-100 shadow-xl">
      <div className="card-body">
        <h2 className="card-title">Login</h2>
        <input type="email" className="input input-bordered w-full" placeholder="Email" />
        <input type="password" className="input input-bordered w-full" placeholder="Password" />
        <div className="card-actions justify-end">
          <button className="btn btn-primary w-full">Sign In</button>
        </div>
      </div>
    </div>
  );
}
```

### Coexisting with Headless Libraries (与无头组件库共存)

DaisyUI can coexist with **Radix UI**, **Headless UI**, or **React Aria**. Use DaisyUI classes
for styling (`className="btn btn-primary"`, `className="card bg-base-100"`) while the headless
library manages accessible JS behavior (focus traps, keyboard navigation, ARIA).

---

## 10. Comparison with Others (对比)

### DaisyUI vs shadcn/ui

| Dimension              | DaisyUI                          | shadcn/ui                          |
| ---------------------- | -------------------------------- | ---------------------------------- |
| Type                   | CSS plugin (Tailwind)            | Copy-paste component source code   |
| Framework support      | Any (HTML, React, Vue, Svelte…)  | React only (+ Next.js, Remix)      |
| Components             | 65                               | 50+                                |
| Themes                 | 35 built-in, unlimited custom    | 2 (light/dark), customizable       |
| JavaScript             | Zero JS, zero dependencies       | 159 dependencies, 2000kB JS        |
| Styling approach       | Semantic class names             | Tailwind utilities + cn()          |
| Open source projects   | 428,000+                         | 22,600+                            |
| Weekly NPM downloads   | ~530,000                         | ~173,000                           |
| RTL support            | Yes                              | No                                 |
| Accessibility          | CSS-level + semantic HTML        | Radix UI primitives (comprehensive)|
| Best for               | Rapid prototyping, any framework | Production React apps, full control|

### DaisyUI vs Tailwind UI

- **Tailwind UI** ($299): 500+ premium copy-paste templates, manual per-template theming
- **DaisyUI** (free): 65 reusable component classes, 35 built-in themes, CSS variables

### DaisyUI vs Bootstrap

- **Bootstrap**: Standalone framework with its own JS (Popper), Sass variables, 172K stars
- **DaisyUI**: Built on Tailwind, zero JS, modern CSS (OKLCH, native nesting), 35 themes, 40K stars

### When to Choose DaisyUI (何时选择 DaisyUI)

Choose DaisyUI when you need:
- **Multi-framework support** — not locked to React
- **Rapid prototyping** — build UI in minutes, not hours
- **Zero JS overhead** — pure CSS components
- **Rich theming** — 35 themes or custom brand themes
- **Tailwind ecosystem** — stay within Tailwind's mental model
- **Lightweight approach** — no dependency tree concerns

Choose alternatives when you need:
- **Complex JS interactions** built-in (shadcn/ui + Radix for modals, popovers, etc.)
- **Full component ownership** with TypeScript types (shadcn/ui)
- **Premium, polished templates** (Tailwind UI)

---

## 11. Best Practices (最佳实践)

### When DaisyUI Is the Right Choice (适用场景)

| Scenario                                    | Fit    |
| ------------------------------------------- | ------ |
| Admin dashboards / internal tools           | ★★★★★  |
| Marketing / landing pages                   | ★★★★★  |
| Rapid prototypes / hackathons               | ★★★★★  |
| Multi-framework projects (React + Vue)      | ★★★★★  |
| Documentation sites / blogs                 | ★★★★☆  |
| Design-heavy, brand-specific products       | ★★★★☆  |
| Complex interactive SPA (heavy JS needed)   | ★★★☆☆  |
| Enterprise design system (strict tokens)    | ★★★☆☆  |

### Combining DaisyUI with Tailwind Utilities (组合使用)

DaisyUI for structure, Tailwind for fine-tuning:

```html
<button class="btn btn-primary rounded-full shadow-lg hover:scale-105 transition-transform">Custom</button>
<div class="card bg-base-100 shadow-xl max-w-sm mx-auto">
  <div class="card-body gap-4 p-8">
    <h2 class="card-title text-2xl">Title</h2>
    <p class="text-base-content/70">Description</p>
  </div>
</div>
```

### Custom Theme Creation Workflow (自定义主题工作流)

1. **Start with the Theme Generator**: [daisyui.com/theme-generator](https://daisyui.com/theme-generator/)
2. **Define brand colors** in OKLCH format for perceptual uniformity
3. **Test across components** — a single theme change propagates everywhere
4. **Use `data-theme` for preview** — nest themes to compare side-by-side
5. **Export as CSS variables** and add to your stylesheet

### Performance Benefits (性能优势)

| Metric                  | Raw Tailwind    | DaisyUI          | Improvement     |
| ----------------------- | --------------- | ---------------- | --------------- |
| Class names per element | ~12-15 avg      | ~2-3 avg         | 88% fewer       |
| HTML size               | Larger DOM      | ~79% smaller     | Significant     |
| JS bundle               | N/A             | 0 KB             | Zero impact     |
| Package size (v5)       | N/A             | 61% smaller vs v4| Optimized       |
| CDN file size (v5)      | N/A             | 75% smaller vs v4| Optimized       |

### Limitations (局限性)

- **No built-in JS interactions (无内置 JS 交互)**: Date pickers, comboboxes, drag-and-drop
  require additional JS. DaisyUI provides CSS styling; you bring the behavior.
- **Less granular control than shadcn/ui**: Customization via CSS variables and Tailwind
  overrides, not source code ownership.
- **Not a design system**: A styling library — Tailwind provides the full token layer.

### Recommended Complementary Tools (推荐配套工具)

| Need                   | Tool                                           |
| ---------------------- | ---------------------------------------------- |
| Complex dialogs        | Radix UI, Headless UI, native `<dialog>`       |
| Date pickers           | react-day-picker, flatpickr                    |
| Forms                  | React Hook Form + Zod                          |
| Data tables            | TanStack Table                                 |
| Animation              | Framer Motion, GSAP                            |
| Icons                  | Heroicons, Lucide, Phosphor                    |
| Theme generator        | daisyui.com/theme-generator                    |
| Code generation        | DaisyUI Blueprint (MCP Server)                 |

---

## 12. Quick Reference (速查表)

### Essential Class Patterns (基本类模式)

```
Component:    btn, card, modal, alert, badge, input, select, toggle, tabs
Color:        btn-primary, btn-secondary, btn-accent, btn-neutral
              btn-info, btn-success, btn-warning, btn-error
Style:        btn-outline, btn-ghost, btn-link, btn-glass, btn-soft, btn-dash
Size:         btn-xs, btn-sm, btn-md, btn-lg, btn-xl
Shape:        btn-circle, btn-square, btn-wide, btn-block
State:        btn-active, btn-disabled
Loading:      loading-spinner, loading-dots, loading-ring, loading-ball
              loading-bars, loading-infinity
```

### Common Patterns (常用模式)

```html
<!-- Navbar -->
<div class="navbar bg-base-100 shadow-md">
  <div class="navbar-start"><a class="btn btn-ghost text-xl">Logo</a></div>
  <div class="navbar-end"><button class="btn btn-primary">CTA</button></div>
</div>

<!-- Modal (pure HTML/CSS via <dialog>) -->
<button class="btn" onclick="my_modal.showModal()">Open</button>
<dialog id="my_modal" class="modal">
  <div class="modal-box">
    <h3 class="text-lg font-bold">Title</h3>
    <div class="modal-action">
      <form method="dialog"><button class="btn">Close</button></form>
    </div>
  </div>
</dialog>

<!-- Toast + Dock + Theme switcher -->
<div class="toast toast-end"><div class="alert alert-success">Saved!</div></div>
<div class="dock"><button class="dock-active">Home</button><button>Settings</button></div>
<select class="select theme-controller"><option value="light">Light</option><option value="dark">Dark</option></select>
```

### DaisyUI v5 Migration Highlights (v5 迁移要点)

- **Tailwind**: v3 → v4; plugin registration moves from `tailwind.config.js` to `@plugin "daisyui"` in CSS
- **Dependencies**: Some → Zero; **Package size**: 61% smaller; **CDN**: 75% smaller
- **Colors**: HSL → OKLCH; **CSS nesting**: PostCSS → Native
- **Renamed**: `btm-nav` → `dock`
- **New components**: Calendar, Validator, Filter, Dock, List, Status, Fieldset, Label, Tag, FAB, Hover 3D, Hover Gallery, Text Rotate

---

*Knowledge file created: 2026-02-18*
*Source: daisyui.com, GitHub, npm, DaisyUI v5.5.18 documentation*
*Author: zhi.qu*
