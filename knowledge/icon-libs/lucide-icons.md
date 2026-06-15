# Lucide Icons — Comprehensive Knowledge (图标库知识)

---
- **Name**: Lucide Icons
- **Publisher**: Lucide Community (fork of Feather Icons)
- **URL**: https://lucide.dev
- **GitHub**: https://github.com/lucide-icons/lucide
- **NPM**: https://www.npmjs.com/package/lucide-react
- **License**: ISC
- **Icon Count**: 1,685+ (as of v0.574.0)
- **Study Date**: 2026-02-18
- **Author**: zhi.qu
---

## 1. Overview (概述)

Lucide is an open-source, community-driven icon library — a fork of Feather Icons that has
far surpassed its predecessor in scope, activity, and adoption.

| Metric              | Value                         |
|---------------------|-------------------------------|
| GitHub Stars        | 21K+                          |
| NPM Weekly DL       | ~24.8M (`lucide-react`)       |
| Total Icons         | 1,685+                        |
| Contributors        | 280+                          |
| License             | ISC (permissive)              |
| Current Version     | 0.574.0                       |
| Default in shadcn/ui| Yes                           |

### Why Lucide Exists

Feather Icons (~287 icons) became abandoned with 300+ open issues and 100+ unmerged PRs.
Lucide was forked to continue development, expanding to 1,685+ icons while preserving the
original minimalist design language.

### Key Differentiators (核心优势)

- **Tree-shakable (按需引入)**: Only ship icons you import — zero dead code
- **SVG-native**: Inline SVG, not icon fonts — crisp at any size
- **Framework agnostic**: React, Vue 3, Svelte, Angular, Solid, Preact, React Native, Astro, vanilla JS
- **Design consistency**: Strict 13-rule design guide ensures visual harmony
- **shadcn/ui default**: Ships with the most popular React component library
- **Active maintenance**: Multiple releases per week

---

## 2. Architecture (架构)

### 2.1 SVG Structure (SVG 结构)

Every Lucide icon is a pure SVG with these global attributes:

```xml
<svg xmlns="http://www.w3.org/2000/svg" width="24" height="24"
  viewBox="0 0 24 24" fill="none" stroke="currentColor"
  stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
  <!-- SVG path/shape elements -->
</svg>
```

- **Canvas**: 24×24 pixel viewBox | **Stroke**: 2px, `currentColor` | **Fill**: `none`
- **Line caps/joins**: `round` | **No transforms, filters, or fills** — only simple paths/shapes
- **Allowed elements**: `<path>`, `<line>`, `<rect>`, `<circle>`, `<ellipse>`, `<polyline>`, `<polygon>`
- **Forbidden**: `<use>`, `<g>`, `<defs>`, `<clipPath>`, transforms

### 2.2 Package Ecosystem (包生态)

| Package                | Framework        | Import Style                        |
|------------------------|------------------|-------------------------------------|
| `lucide`               | Vanilla JS/TS    | `createIcons`, `createElement`      |
| `lucide-react`         | React            | Named component exports             |
| `lucide-vue-next`      | Vue 3            | Named component exports             |
| `lucide-svelte`        | Svelte           | Named component exports             |
| `lucide-angular`       | Angular          | Directive + component               |
| `lucide-react-native`  | React Native     | Named component exports             |
| `lucide-preact`        | Preact           | Named component exports             |
| `lucide-solid`         | Solid.js         | Named component exports             |
| `lucide-astro`         | Astro            | Named component exports             |
| `@lucide/lab`          | Experimental     | Extra icons via `Icon` component    |

### 2.3 Build & Tooling

- **Lucide Studio** (studio.lucide.dev): Visual icon design tool with SVG optimization
- **Design templates**: Adobe Illustrator, Inkscape, Figma, Affinity Designer
- **JSON metadata**: Each icon has a descriptor with `tags`, `categories`, `contributors`

---

## 3. Design System (设计规范)

### 3.1 The 13 Design Rules (13 条设计规则)

| Rule | Specification (规范) |
|------|---------------------|
| 1. Canvas (画布) | 24×24 pixels |
| 2. Padding (内边距) | Minimum 1px padding within canvas |
| 3. Stroke width (描边宽度) | 2px |
| 4. Joins (连接) | Round joins |
| 5. Caps (端点) | Round caps |
| 6. Stroke alignment (描边对齐) | Centered strokes |
| 7a. Border radius ≥8px shapes | 2px radius |
| 7b. Border radius <8px shapes | 1px radius |
| 8. Element spacing (元素间距) | 2px between distinct elements |
| 9. Optical volume (视觉体积) | Similar visual weight to circle/square base |
| 10. Visual centering (视觉居中) | Center by center of gravity, not bounding box |
| 11. Visual density (视觉密度) | Consistent detail level across icons |
| 12. Curves (曲线) | Smooth joins using arcs/quadratic curves |
| 13. Pixel alignment (像素对齐) | Align to grid for sharpness on low-DPI |

### 3.2 Optical Balance Tips (视觉平衡技巧)

- **Volume test**: Place next to circle/square, blur both — similar darkness
- **Centering test**: Place above/below square — should not feel off-center
- **Density test**: Blur icon — should not appear overly dark
- **Symmetry**: Symmetrical icons must align to exact center

### 3.3 Icon Design Principles (图标设计原则)

1. **Simplicity (简洁)**: Minimize detail, maximize recognizability
2. **Recognizability (可识别性)**: Universally understandable
3. **Consistency (一致性)**: Match existing visual language
4. **Abstraction (抽象化)**: Clean shapes over dense real-world elements
5. **Descriptive naming (描述性命名)**: Name for what it depicts, not use case

---

## 4. Icon Catalog by Category (图标分类目录)

Lucide organizes 1,685+ icons into 40+ categories. Representative icons per category:

**Accessibility (无障碍)**: `accessibility`, `eye`, `eye-off`, `ear`, `ear-off`, `hand`

**Account & People (账户与人物)**: `user`, `user-check`, `user-cog`, `user-minus`, `user-plus`, `user-x`, `users`, `user-round`, `contact`, `person-standing`, `baby`

**Animals & Nature (动物与自然)**: `bird`, `bug`, `cat`, `dog`, `fish`, `rabbit`, `snail`, `squirrel`, `turtle`, `leaf`, `clover`, `flower`, `sprout`, `trees`, `tree-pine`, `mountain`, `waves`

**Arrows & Navigation (箭头与导航)**: `arrow-up/down/left/right`, `arrow-up-right`, `chevron-up/down/left/right`, `chevrons-up/down`, `move`, `corner-down-left`, `undo`, `redo`, `refresh-cw`, `rotate-cw`, `repeat`, `orbit`

**Buildings (建筑)**: `building`, `church`, `castle`, `factory`, `hospital`, `hotel`, `house`, `landmark`, `school`, `store`, `warehouse`, `tent`

**Charts & Data (图表与数据)**: `bar-chart`, `area-chart`, `line-chart`, `pie-chart`, `trending-up`, `trending-down`, `activity`, `chart-area`, `chart-bar`, `chart-column`, `chart-scatter`, `chart-spline`

**Communication (通信)**: `mail`, `mail-check/open/plus/x`, `inbox`, `send`, `forward`, `reply`, `message-circle`, `message-square`, `phone`, `phone-call/incoming/outgoing`, `at-sign`, `megaphone`, `rss`, `podcast`

**Connectivity (连接)**: `bluetooth`, `wifi`, `wifi-off`, `signal`, `nfc`, `cast`, `airplay`, `download`, `upload`, `cloud`, `globe`, `link`, `share`, `external-link`

**Currency & Finance (货币与金融)**: `dollar-sign`, `euro`, `bitcoin`, `coins`, `piggy-bank`, `wallet`, `banknote`, `receipt`, `credit-card`

**Design & Development (设计与开发)**: `code`, `terminal`, `git-branch/commit/merge/pull-request`, `palette`, `paintbrush`, `pen`, `pencil`, `eraser`, `scissors`, `crop`, `figma`, `component`, `puzzle`, `regex`, `braces`, `database`, `server`, `cpu`

**Devices & Hardware (设备与硬件)**: `monitor`, `laptop`, `smartphone`, `tablet`, `keyboard`, `mouse`, `printer`, `tv`, `camera`, `webcam`, `mic`, `headphones`, `speaker`, `volume/volume-x`, `battery`, `plug`, `power`, `usb`, `gamepad`

**Emoji & Expressions (表情)**: `smile`, `frown`, `meh`, `laugh`, `heart`, `heart-crack`, `thumbs-up/down`, `sparkles`, `flame`, `zap`, `star`, `trophy`, `crown`

**Files & Documents (文件与文档)**: `file`, `file-text/code/json/image/video/audio`, `file-check/plus/minus/x`, `folder`, `folder-open/closed/plus/minus`, `clipboard`, `clipboard-check/copy/list`, `book`, `book-open`, `notebook`, `scroll`, `newspaper`

**Food & Drink (食物与饮品)**: `apple`, `cherry`, `pizza`, `cake`, `cookie`, `ice-cream`, `coffee`, `wine`, `beer`, `utensils`, `chef-hat`

**Gaming (游戏)**: `gamepad`, `joystick`, `dice-1` to `dice-6`, `puzzle`, `swords`, `target`, `trophy`, `gem`, `wand`

**Home & Furniture (家居)**: `house`, `home`, `sofa`, `lamp`, `bed`, `armchair`, `bath`, `door-open`, `key`

**Layout & Interface (布局与界面)**: `layout-dashboard/grid/list`, `sidebar`, `panel-left/right/top/bottom`, `columns`, `rows`, `grid-2x2/3x3`, `table`, `kanban`, `app-window`, `maximize/minimize`, `expand/shrink`, `fullscreen`

**Maps & Location (地图与位置)**: `map`, `map-pin`, `compass`, `navigation`, `globe`, `locate`, `crosshair`, `flag`, `route`, `waypoints`, `traffic-cone`

**Math & Numbers (数学与数字)**: `plus`, `minus`, `x`, `divide`, `equal`, `percent`, `calculator`, `hash`, `infinity`, `sigma`, `pi`, `binary`

**Media & Multimedia (媒体与多媒体)**: `play`, `pause`, `stop-circle`, `skip-back/forward`, `rewind`, `fast-forward`, `music`, `radio`, `podcast`, `video`, `film`, `image`, `disc`

**Medical & Health (医疗)**: `heart-pulse`, `stethoscope`, `syringe`, `pill`, `thermometer`, `activity`, `brain`, `dna`, `microscope`, `flask-conical`, `test-tube`

**Notifications (通知)**: `bell`, `bell-dot/off/ring`, `alarm-clock`, `alert-circle/triangle/octagon`, `siren`, `megaphone`

**Security (安全)**: `lock`, `lock-open`, `unlock`, `key`, `shield`, `shield-check/alert/ban/off`, `eye`, `eye-off`, `scan`, `fingerprint`, `badge-check`

**Shapes (形状)**: `circle`, `square`, `triangle`, `pentagon`, `hexagon`, `octagon`, `diamond`, `heart`, `star`

**Shopping & Commerce (购物与商务)**: `shopping-cart/bag/basket`, `store`, `receipt`, `credit-card`, `wallet`, `tag`, `ticket`, `barcode`, `qr-code`, `package`, `truck`, `gift`

**Social & Brands (社交)**: `github`, `gitlab`, `figma`, `chrome`, `youtube`, `twitter`, `slack`, `share`

**Status & Feedback (状态与反馈)**: `check`, `check-circle`, `x`, `x-circle`, `alert-circle/triangle`, `info`, `help-circle`, `ban`, `loader`, `loader-2`, `badge-check/x/alert/info`

**Text & Formatting (文本与格式)**: `bold`, `italic`, `underline`, `strikethrough`, `heading-1` to `heading-6`, `align-left/center/right/justify`, `list`, `list-ordered`, `indent`, `outdent`, `quote`, `type`, `spell-check`

**Time & Calendar (时间与日历)**: `clock`, `calendar`, `calendar-check/days/plus/x`, `timer`, `stopwatch`, `hourglass`, `history`, `watch`, `alarm-clock`

**Tools (工具)**: `wrench`, `hammer`, `settings`, `cog`, `sliders-horizontal`, `filter`, `paperclip`, `scissors`, `ruler`, `trash`, `trash-2`, `archive`, `pin`

**Transportation (交通)**: `car`, `bus`, `truck`, `bike`, `plane`, `ship`, `rocket`, `fuel`, `luggage`, `compass`

**Weather (天气)**: `sun`, `moon`, `cloud`, `cloud-rain/snow/lightning`, `wind`, `tornado`, `rainbow`, `snowflake`, `thermometer`, `umbrella`, `droplet`

---

## 5. Usage Patterns (使用模式)

### 5.1 React — Basic Import

```jsx
import { Home, Settings, User, Search } from 'lucide-react';

const App = () => (
  <nav>
    <Home />
    <Search size={20} />
    <Settings color="#6366f1" />
    <User strokeWidth={1.5} />
  </nav>
);
```

### 5.2 Props Reference (属性参考)

| Prop                 | Type      | Default        | Description (说明)              |
|----------------------|-----------|----------------|-------------------------------|
| `size`               | `number`  | `24`           | Width and height in pixels    |
| `color`              | `string`  | `currentColor` | Stroke color                  |
| `strokeWidth`        | `number`  | `2`            | Stroke width (relative)       |
| `absoluteStrokeWidth`| `boolean` | `false`        | Keep stroke constant at any size |
| `className`          | `string`  | `""`           | CSS class name                |

Plus all SVG presentation attributes (`fill`, `opacity`, `transform`, etc.)

### 5.3 Dynamic Icons (动态图标)

```jsx
import { DynamicIcon } from 'lucide-react/dynamic';
// Warning: imports ALL icons — use only for CMS-driven icon names
<DynamicIcon name="camera" size={24} />
```

### 5.4 Common Patterns (常用模式)

```jsx
// Button with icon + label
<button className="flex items-center gap-2">
  <Plus size={16} /> <span>Add Item</span>
</button>

// Icon-only button
<button aria-label="Close"><X size={20} /></button>

// Status indicator
<div className="flex items-center gap-1.5 text-green-600">
  <CheckCircle size={14} /> <span className="text-sm">Completed</span>
</div>
```

### 5.5 With Tailwind CSS (配合 Tailwind)

```jsx
<Search className="w-5 h-5 text-gray-400" />
<Heart className="w-5 h-5 group-hover:text-red-500 transition-colors" />
<Sun className="w-5 h-5 text-yellow-500 dark:hidden" />
<Moon className="hidden w-5 h-5 text-blue-400 dark:block" />
```

### 5.6 Vanilla JS & Vue 3

```js
// Vanilla JS
import { createIcons, Menu, ArrowRight } from 'lucide';
createIcons({ icons: { Menu, ArrowRight } });
// HTML: <i data-lucide="menu"></i>
```

```vue
<!-- Vue 3 -->
<script setup>
import { Home, User } from 'lucide-vue-next';
</script>
<template>
  <Home :size="24" /> <User :stroke-width="1.5" />
</template>
```

### 5.7 Custom Icons

```tsx
// Using @lucide/lab experimental icons
import { Icon } from 'lucide-react';
import { coconut } from '@lucide/lab';
<Icon iconNode={coconut} size={24} />

// Creating custom icons with createLucideIcon
import { createLucideIcon } from 'lucide-react';
const CustomLogo = createLucideIcon('custom-logo', [
  ['circle', { cx: '12', cy: '12', r: '10', key: 'c' }],
  ['path', { d: 'M8 12h8', key: 'l' }],
]);
<CustomLogo size={32} color="blue" />
```

---

## 6. Customization (定制)

### 6.1 Per-Icon Props

```jsx
<Camera size={48} color="#ef4444" strokeWidth={1.5} absoluteStrokeWidth />
```

### 6.2 Absolute Stroke Width (绝对描边宽度)

Stroke scales proportionally by default. `absoluteStrokeWidth` keeps it constant:

```jsx
<Camera size={48} absoluteStrokeWidth /> // Stroke stays 2px at 48px
<Camera size={16} absoluteStrokeWidth /> // Stroke stays 2px at 16px
```

### 6.3 Global CSS Styling (全局 CSS 样式)

```css
.lucide {
  color: #6366f1;
  width: 20px;
  height: 20px;
  stroke-width: 1.5px;
}
.lucide * { vector-effect: non-scaling-stroke; } /* absolute stroke globally */
```

### 6.4 Animated Icons (动画图标)

```jsx
<Loader2 className="animate-spin w-5 h-5" />   // Spinning loader
<Heart className="animate-pulse text-red-500" /> // Pulsing heart
<Bell className="animate-bounce" />               // Bouncing bell
```

---

## 7. shadcn/ui Integration (shadcn/ui 集成)

Lucide is the **default and recommended** icon library for shadcn/ui — used in all
components, docs, and the Figma kit.

### 7.1 Common Component Patterns

```jsx
// Button with icon
<Button><Mail /> Login with Email</Button>
<Button variant="outline" size="icon"><Settings /></Button>

// DropdownMenu items
<DropdownMenuItem><User /><span>Profile</span></DropdownMenuItem>
<DropdownMenuItem><CreditCard /><span>Billing</span></DropdownMenuItem>
<DropdownMenuItem><LogOut /><span>Log out</span></DropdownMenuItem>

// Sidebar navigation
const items = [
  { title: 'Home', url: '#', icon: Home },
  { title: 'Inbox', url: '#', icon: Inbox },
  { title: 'Settings', url: '#', icon: Settings },
];
{items.map((item) => (
  <SidebarMenuButton asChild>
    <a href={item.url}><item.icon /><span>{item.title}</span></a>
  </SidebarMenuButton>
))}

// Input with icon
<div className="relative">
  <Search className="absolute left-3 top-1/2 -translate-y-1/2 w-4 h-4 text-muted-foreground" />
  <Input className="pl-9" placeholder="Search..." />
</div>

// Toast with icon
toast('Event created', {
  icon: <CheckCircle className="w-4 h-4 text-green-500" />,
});
```

### 7.2 Replacing Lucide

Replace imports per component file. shadcn/ui also supports HeroIcons, Radix Icons,
Tabler Icons, Font Awesome — ensure icons match expected sizing (default 24×24).

---

## 8. Naming Conventions (命名规范)

### 8.1 Naming Format

SVG files: **kebab-case** → Component imports: **PascalCase**

| SVG filename         | React import        |
|----------------------|---------------------|
| `arrow-up.svg`       | `ArrowUp`           |
| `file-text.svg`      | `FileText`          |
| `shopping-cart.svg`   | `ShoppingCart`      |

### 8.2 Import Name Variants (导入名称变体)

Each icon exports three names to prevent collisions:

```tsx
import { House, HouseIcon, LucideHouse } from 'lucide-react'; // All same icon
```

Enforce a single style project-wide:

```ts
// @types/lucide-react.d.ts
declare module "lucide-react" {
  export * from "lucide-react/dist/lucide-react.suffixed"; // HomeIcon style only
}
```

### 8.3 Common Naming Patterns (常见命名模式)

| Pattern            | Meaning (含义)         | Examples                         |
|--------------------|----------------------|----------------------------------|
| `-plus`            | Add / create         | `circle-plus`, `file-plus`       |
| `-minus`           | Remove / subtract    | `circle-minus`, `user-minus`     |
| `-x`               | Close / delete       | `circle-x`, `file-x`, `mail-x`  |
| `-check`           | Verified / completed | `circle-check`, `badge-check`    |
| `-off`             | Disabled / inactive  | `eye-off`, `wifi-off`, `mic-off` |
| `-horizontal/-vertical` | Orientation     | `more-horizontal`, `sliders-vertical` |
| `-up/-down/-left/-right` | Direction      | `arrow-up`, `chevron-down`       |
| `-open/-closed`    | State variant        | `door-open`, `folder-closed`     |
| `-dashed/-dotted`  | Line style           | `circle-dashed`, `circle-dotted` |

### 8.4 Alias System (别名系统)

Some icons have aliases: `edit-2 → pen`, `home → house`, `trash-2 → trash`.
Both names export the same component.

### 8.5 Naming Rules for Contributors

- Use International English (`color` not `colour`)
- Name for depiction, not use case (`floppy-disk` not `save`)
- Group variants: `badge-plus` based on `badge`
- Multiple elements: list largest first (`circle-person` if circle is bigger)
- No numerals unless depicted in the icon

### 8.6 Search & Discovery

- **Search**: https://lucide.dev/icons — by name, tag, or category
- **Browse**: https://lucide.dev/icons/categories
- Tags in metadata enable concept search (e.g., "save" finds `floppy-disk`)

---

## 9. Performance (性能)

### 9.1 Bundle Size (包体积)

| Metric                        | Value                |
|-------------------------------|----------------------|
| Single icon (gzipped)         | ~200–500 bytes       |
| Full library (all icons)      | ~300KB+ uncompressed |
| Tree-shaken (10 icons)        | ~2–5KB gzipped       |
| `DynamicIcon` overhead        | ~30KB+               |

### 9.2 Tree-Shaking (按需打包)

Fully tree-shakable with ES Module exports. Only imported icons are bundled:

```jsx
import { Home, Settings } from 'lucide-react'; // Only these two ship
```

### 9.3 Vite Dev Mode Caveat (Vite 开发模式注意)

Vite does NOT tree-shake in dev mode — barrel imports can cause 1,400+ network requests
and 30-second delays. **Fix**:

```ts
// vite.config.ts
export default defineConfig({
  resolve: { alias: { 'lucide-react': 'lucide-react/dist/esm' } },
});
```

Production builds are unaffected.

### 9.4 SSR & Icon Font Comparison

**SSR**: Fully compatible (Next.js, Nuxt, SvelteKit) — inline SVG with no DOM dependencies.

| Aspect         | Lucide (SVG)             | Icon Fonts              |
|----------------|--------------------------|-------------------------|
| Tree-shaking   | Yes — per icon           | No — entire font loaded |
| Styling        | CSS + props + attributes | CSS only                |
| Accessibility  | Native SVG semantics     | Pseudo-elements, fragile|
| Rendering      | Crisp at any size        | Anti-aliasing artifacts |
| Multi-color    | Yes, per-element         | No                      |
| Animation      | Full SVG animation       | Limited                 |

---

## 10. Accessibility (无障碍)

### 10.1 Default: `aria-hidden="true"`

Icons are invisible to screen readers. Correct for decorative icons with visible text.

### 10.2 Decorative vs. Functional Icons

```jsx
// Decorative — no extra attributes needed
<button><Plus /> Add document</button>

// Icon-only button — label on BUTTON, not icon
<button>
  <X />
  <span className="sr-only">Close dialog</span>
</button>

// WRONG — label on icon creates clutter
<button><Plus aria-label="Plus icon" /> Add document</button>
```

### 10.3 Key Rules

- **44×44px minimum target** for interactive icons
- **WCAG 2.1 SC 1.4.3** — minimum 4.5:1 contrast ratio
- **Never rely solely on color** to convey meaning
- Accessible name goes on **wrapper element**, not icon
- Use `sr-only` (Tailwind) or `visually-hidden` class over `aria-label` when possible

### 10.4 With Radix UI

```jsx
import { AccessibleIcon } from '@radix-ui/react-accessible-icon';
<AccessibleIcon label="Next item"><ArrowRight /></AccessibleIcon>
```

---

## 11. Best Practices (最佳实践)

### 11.1 Consistent Sizing (统一尺寸)

```tsx
const ICON_SIZES = { xs: 14, sm: 16, md: 20, lg: 24, xl: 32 } as const;
```

- **14–16px**: Badges, tags, inline text
- **18–20px**: Buttons, form fields, nav items
- **24px**: Default, standalone, headers
- **32–48px**: Hero sections, empty states

### 11.2 Color Inheritance (颜色继承)

Icons use `currentColor` — they inherit parent text color automatically:

```jsx
<div className="text-blue-500"><Home /> Dashboard</div>
<Bell className="text-red-500" /> {/* Override specific icon */}
```

### 11.3 Stroke vs Fill (描边 vs 填充)

```jsx
<Heart size={20} />                                    // Outlined (default)
<Heart size={20} fill="currentColor" />                // Filled (active state)
<Heart fill={isLiked ? "currentColor" : "none"}        // Toggle pattern
  className={isLiked ? "text-red-500" : "text-gray-400"} />
```

### 11.4 Icon Selection for UX (UX 图标选择原则)

1. **Universal recognition (通用识别)**: `trash-2` for delete, `pencil` for edit, `plus` for create
2. **Consistency over creativity (一致优于创意)**: Same icon = same action everywhere
3. **Text + icon > icon alone (文字+图标 > 纯图标)**: Always pair non-obvious icons with labels
4. **Action vs. object (动作 vs 对象)**: Action icons on buttons, object icons for navigation
5. **Contextual variants (上下文变体)**: `bell` → `bell-dot`, `eye` → `eye-off`
6. **Visual hierarchy (视觉层次)**: Larger/bolder for primary, smaller/lighter for secondary

### 11.5 Project Organization (项目组织)

```tsx
// lib/icons.ts — centralize imports for discoverability and tree-shaking
export {
  Home, Settings, User, Search, Plus, X, Check,
  ChevronRight, ChevronDown, MoreHorizontal,
  LogOut, Bell, Mail, Calendar, Trash2, Pencil,
  Eye, EyeOff, Loader2, AlertCircle, CheckCircle,
  Info, ArrowLeft, ArrowRight, ExternalLink,
  Download, Upload, Filter, SlidersHorizontal,
} from 'lucide-react';
```

### 11.6 Common UI Patterns Quick Reference (常用 UI 模式速查)

| Pattern           | Icon(s)                          | Notes                       |
|-------------------|----------------------------------|-----------------------------|
| Close             | `X`                              | Top-right dialogs/modals    |
| Back              | `ArrowLeft`, `ChevronLeft`       | Top-left                    |
| Menu              | `Menu`, `MoreHorizontal`         | Hamburger or dots           |
| Search            | `Search`                         | In search inputs            |
| Add               | `Plus`, `PlusCircle`             | FAB or inline               |
| Edit              | `Pencil`, `PenLine`              | Inline or toolbar           |
| Delete            | `Trash2`                         | With confirmation           |
| Settings          | `Settings`, `SlidersHorizontal`  | App/section settings        |
| Notifications     | `Bell`, `BellDot`                | With badge for unread       |
| Expand/collapse   | `ChevronDown`, `ChevronRight`    | Accordion, tree             |
| External link     | `ExternalLink`                   | Opens in new tab            |
| Loading           | `Loader2` + `animate-spin`       | Async operations            |
| Success           | `CheckCircle`, `CircleCheck`     | Toast, status badge         |
| Error             | `AlertCircle`, `XCircle`         | Toast, form validation      |
| Warning           | `AlertTriangle`                  | Caution state               |
| Info              | `Info`, `CircleHelp`             | Tooltip, help text          |
| Dark/Light mode   | `Sun` / `Moon`                   | Theme toggle                |
| Visibility toggle | `Eye` / `EyeOff`                | Password field              |
| Logout            | `LogOut`                         | Account menu                |

---

## 12. Quick Reference Card (速查卡片)

```
Install:           npm install lucide-react
Import:            import { IconName } from 'lucide-react'
Default size:      24px          Default stroke:    2px
Default color:     currentColor  CSS class:         .lucide
Canvas:            24×24         License:           ISC
Total icons:       1,685+        Categories:        40+
Tree-shakable:     Yes           SSR:               Yes
TypeScript:        Full support  A11y:              aria-hidden="true" default
Search:            https://lucide.dev/icons
```

---

*End of Lucide Icons Knowledge File*
*Last updated: 2026-02-18 | Author: zhi.qu*
