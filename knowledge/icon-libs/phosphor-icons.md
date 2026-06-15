# Phosphor Icons — Flexible Icon Family (灵活图标家族)

> **Name**: Phosphor Icons
> **Creators**: Helena Zhang (张海伦) & Tobias Fried
> **URL**: https://phosphoricons.com
> **GitHub**: https://github.com/phosphor-icons
> **License**: MIT
> **Icons**: 1,512 unique icons × 6 weights = 9,072 total variants
> **GitHub Stars**: ~6.2K (homepage repo) | ~1.6K (React repo)
> **NPM Weekly Downloads**: ~813K (@phosphor-icons/react)
> **Design Grid**: 16×16px base, scales to any size
> **Study Date**: 2026-02-18
> **Author**: zhi.qu

---

## 1. Overview (概述)

Phosphor Icons is a flexible, cohesive icon family designed for interfaces, diagrams,
presentations, and any visual communication need. Created by Helena Zhang (a designer
with 15+ years experience who previously led design at Medium) and Tobias Fried, Phosphor
distinguishes itself through its **6-weight system** — offering Thin, Light, Regular, Bold,
Fill, and Duotone variants for every single icon.

### Key Characteristics (核心特征)

| Attribute            | Value                                      |
|----------------------|--------------------------------------------|
| Unique Icons (独立图标) | 1,512                                      |
| Total Variants (总变体) | 9,072 (1,512 × 6 weights)                  |
| Design Grid (设计网格)  | 16×16px native, infinitely scalable        |
| Format (格式)         | SVG-based, tree-shakable components        |
| License (许可)        | MIT — free for commercial and personal use |
| Figma/Sketch Plugin   | Official plugins available                |

### Why Phosphor Matters (为什么选择 Phosphor)

1. **Weight System as Design Language (权重系统即设计语言)**: No other major icon library offers
   6 cohesive weights per icon. This enables visual hierarchy through weight alone.
2. **Duotone as Differentiator (双色调差异化)**: The duotone weight adds depth and expressiveness
   unavailable in stroke-only libraries.
3. **Framework Completeness (框架完整性)**: Official packages for React, Vue, Web, Flutter,
   Elm, Swift, and Web Components — plus 30+ community ports.
4. **Design-Development Parity (设计开发一致性)**: Figma/Sketch plugins ensure what designers
   choose is exactly what developers implement.

---

## 2. Architecture (架构)

Phosphor is built on a **SVG-first architecture**. Every icon is a hand-crafted SVG designed
on a 256×256 internal coordinate space (displayed at 16×16px by default). Raw stroke
information is retained to enable fine-tuned styling.

### Package Ecosystem (包生态系统)

| Package                      | Platform      | Tree-Shakable | Context API |
|------------------------------|---------------|---------------|-------------|
| `@phosphor-icons/react`      | React         | ✅            | ✅ IconContext |
| `@phosphor-icons/vue`        | Vue 3         | ✅            | ✅ provide/inject |
| `@phosphor-icons/web`        | Vanilla JS    | ✅ (per-weight CSS) | ❌       |
| `@phosphor-icons/flutter`    | Flutter/Dart  | ✅            | ✅ IconTheme |
| `@phosphor-icons/swift`      | SwiftUI       | ✅            | ✅ Environment |
| `@phosphor-icons/webcomponents` | Web Components | ✅         | ❌          |
| `phosphor-elm`               | Elm           | ✅            | ❌          |
| `@phosphor-icons/core`       | Raw SVG/JSON  | N/A           | N/A         |

### Community Ports (社区移植)

Svelte, Solid, React Native, Astro, Nuxt, Laravel Blade, Ruby/Rails, Elixir/Phoenix,
Rust/Leptos, Go/Templ, Clojure, Compose Multiplatform, and 20+ more.

### Tree-Shaking (按需加载)

All official packages support tree-shaking. Your production bundle includes only the icons
you import — critical given the library's 9,072 total variants.

```tsx
import { HouseIcon, ChatCircleIcon } from "@phosphor-icons/react"; // ✅ Only these bundled
import * as Icons from "@phosphor-icons/react"; // ⚠️ Avoid — imports everything
```

---

## 3. Weight System (权重系统) — The Defining Feature

The weight system is Phosphor's **most important differentiator**. Every icon exists in all 6
weights, designed to work together as a cohesive visual system.

### 3.1 Weight Specifications (权重规格)

| Weight   | Stroke  | Chinese  | Visual Character           | CSS Class    |
|----------|---------|----------|----------------------------|--------------|
| Thin     | 1px     | 极细      | Minimal, airy, delicate    | `.ph-thin`   |
| Light    | 1.5px   | 细体      | Subtle, refined, gentle    | `.ph-light`  |
| Regular  | 2px     | 常规      | Balanced, clear, versatile | `.ph`        |
| Bold     | 3px     | 粗体      | Strong, prominent, impactful | `.ph-bold` |
| Fill     | solid   | 填充      | Dense, active, high-contrast | `.ph-fill` |
| Duotone  | 2px+fill| 双色调    | Layered, expressive, rich  | `.ph-duotone`|

### 3.2 Thin (极细) — 1px Stroke

Whisper-quiet, ultra-refined. **Best for**: spacious minimal dashboards (留白丰富的极简仪表盘),
luxury/premium brand interfaces (奢侈品界面), large display sizes (48px+), decorative usage.
**Avoid when**: small (<20px), low-contrast backgrounds, accessibility-critical contexts.

### 3.3 Light (细体) — 1.5px Stroke

Elegant without being fragile. **Best for**: reading-heavy UIs (阅读为主的界面), iOS-style
aesthetics (iOS风格美学), settings panels (设置面板), sidebar navigation in content tools.
**Avoid when**: high information density, small sizes (<16px), vision-impaired users.

### 3.4 Regular (常规) — 2px Stroke (Default)

The workhorse. **Best for**: primary UI chrome — toolbars, navigation, menus (主要界面元素),
form field icons (表单图标), mixed-density interfaces (混合密度界面), cross-platform.
**This is the safe default.** If unsure, use Regular.

### 3.5 Bold (粗体) — 3px Stroke

Assertive, attention-grabbing. **Best for**: navigation bars and tab bars (导航栏和标签栏),
primary CTAs (主要行动按钮), hero section icons (英雄区域图标), mobile interfaces (移动端).
**Avoid when**: dense UIs, text-heavy layouts, alongside Thin/Light (contrast mismatch).

### 3.6 Fill (填充) — Solid

Maximum visual presence. **Best for**: active/selected states (激活/选中状态), high-contrast,
state toggling paired with Regular (`regular`=off, `fill`=on), rating systems (评分系统).
**Classic Pattern**: `<Heart weight={liked ? "fill" : "regular"} />`

### 3.7 Duotone (双色调) — Two-Tone Layer System

Expressive, dimensional. **Best for**: feature cards and marketing (功能卡片和营销页面),
onboarding flows (引导流程), dashboard KPI icons (仪表盘指标), empty states (空状态).
**Avoid when**: dense UI chrome, small sizes (<20px), alongside Fill weight.

### 3.8 Weight Selection Decision Tree (权重选择决策树)

```
Start: What is the icon's role?
│
├─ Navigation/Chrome → Is it active?
│   ├─ Yes → Fill (填充)
│   └─ No → Regular (常规) or Bold (粗体) for mobile
│
├─ Content/Inline → How dense is the layout?
│   ├─ Dense → Regular (常规)
│   ├─ Spacious → Light (细体)
│   └─ Very spacious/decorative → Thin (极细)
│
├─ State Indicator → Is it togglable?
│   ├─ Yes → Regular ↔ Fill pair (常规↔填充配对)
│   └─ No → Match surrounding context weight
│
├─ Marketing/Feature → Need personality?
│   ├─ Yes → Duotone (双色调)
│   └─ No → Bold (粗体) or Regular (常规)
│
└─ Action/CTA → Need emphasis?
    ├─ Primary action → Bold (粗体) or Fill (填充)
    └─ Secondary action → Regular (常规)
```

---

## 4. Icon Catalog by Category (图标分类目录)

Phosphor organizes 1,512 unique icons across numerous categories. Representative examples:

**Arrows & Navigation (箭头与导航)**: `ArrowRight`, `ArrowLeft`, `ArrowUp`, `ArrowDown`, `ArrowClockwise`, `ArrowBendUpRight`, `ArrowSquareOut`, `CaretRight`, `CaretDown`, `NavigationArrow`

**Communication (通讯)**: `ChatCircle`, `ChatDots`, `ChatText`, `Envelope`, `EnvelopeOpen`, `Phone`, `PhoneCall`, `Megaphone`, `Bell`, `BellRinging`, `Chats`

**Design Tools (设计工具)**: `PaintBrush`, `Palette`, `Cursor`, `CursorClick`, `PencilSimple`, `Pen`, `PenNib`, `Eyedropper`, `Selection`, `BoundingBox`, `Swatches`

**Development (开发)**: `Code`, `CodeBlock`, `Terminal`, `TerminalWindow`, `GitBranch`, `GitCommit`, `GitDiff`, `GitMerge`, `GitPullRequest`, `Bug`, `Database`, `HardDrive`

**Devices (设备)**: `Desktop`, `DeviceMobile`, `DeviceTablet`, `Laptop`, `Monitor`, `Keyboard`, `Mouse`, `Printer`, `GameController`, `Headphones`, `Speaker`, `Cpu`

**Education (教育)**: `GraduationCap`, `Book`, `BookOpen`, `Chalkboard`, `ChalkboardTeacher`, `Student`, `Certificate`, `MathOperations`, `Atom`, `Microscope`, `Brain`

**Files & Folders (文件与文件夹)**: `File`, `FileText`, `FilePdf`, `FileCode`, `FileZip`, `FilePlus`, `Folder`, `FolderOpen`, `FolderPlus`, `Clipboard`, `ClipboardText`, `Note`

**Finance (金融)**: `CurrencyDollar`, `CurrencyEur`, `CurrencyBtc`, `Bank`, `Wallet`, `CreditCard`, `Money`, `Coins`, `PiggyBank`, `Receipt`, `ChartLine`, `TrendUp`

**Food & Drink (餐饮)**: `Coffee`, `CookingPot`, `ForkKnife`, `Hamburger`, `Pizza`, `IceCream`, `Cookie`, `Beer`, `Wine`, `Martini`, `Cake`, `Pepper`

**Games & Entertainment (游戏与娱乐)**: `GameController`, `Puzzle`, `Dice`, `Cards`, `Crown`, `Ghost`, `Alien`, `Robot`, `Smiley`, `SmileyWink`, `MaskHappy`

**Health & Medical (健康与医疗)**: `Heartbeat`, `Stethoscope`, `Pill`, `Syringe`, `Bandaids`, `Thermometer`, `FirstAid`, `Hospital`, `Eye`, `Wheelchair`, `Virus`, `Dna`

**Maps & Travel (地图与旅行)**: `MapPin`, `MapTrifold`, `Compass`, `Globe`, `Airplane`, `Suitcase`, `Bed`, `Mountains`, `Lighthouse`, `Tent`, `Binoculars`, `Flag`

**Math & Logic (数学与逻辑)**: `Plus`, `Minus`, `X`, `Divide`, `Equals`, `Percent`, `MathOperations`, `Infinity`, `Function`, `Sigma`, `Pi`, `Intersect`

**Media (媒体)**: `Play`, `Pause`, `Stop`, `SkipForward`, `SkipBack`, `Record`, `Camera`, `VideoCamera`, `Microphone`, `SpeakerHigh`, `SpeakerSlash`, `Image`

**Nature & Weather (自然与天气)**: `Sun`, `Moon`, `Cloud`, `CloudRain`, `CloudLightning`, `Snowflake`, `Wind`, `Drop`, `Umbrella`, `Tree`, `Flower`, `Leaf`, `PawPrint`

**People & Body (人物与身体)**: `User`, `UserCircle`, `Users`, `UserPlus`, `UserGear`, `Person`, `PersonSimple`, `HandWaving`, `HandPointing`, `ThumbsUp`, `ThumbsDown`

**Security (安全)**: `Lock`, `LockOpen`, `Key`, `Shield`, `ShieldCheck`, `ShieldWarning`, `Fingerprint`, `Password`, `Detective`, `Warning`, `Prohibit`, `IdentificationCard`

**Shopping & Commerce (购物与商务)**: `ShoppingCart`, `ShoppingBag`, `Storefront`, `Tag`, `Barcode`, `QrCode`, `Package`, `Gift`, `Basket`, `Receipt`, `CreditCard`, `Truck`

**Social Media & Logos (社交媒体与Logo)**: `GithubLogo`, `TwitterLogo`, `FacebookLogo`, `InstagramLogo`, `LinkedinLogo`, `YoutubeLogo`, `TiktokLogo`, `DiscordLogo`, `SlackLogo`, `FigmaLogo`, `DribbbleLogo`, `SpotifyLogo`

**Sports & Fitness (运动与健身)**: `Barbell`, `Basketball`, `Football`, `SoccerBall`, `TennisBall`, `Medal`, `Trophy`, `PersonSimpleRun`, `PersonSimpleBike`, `Target`

**Text Formatting (文本格式)**: `TextBolder`, `TextItalic`, `TextUnderline`, `TextStrikethrough`, `TextAlignLeft`, `TextAlignCenter`, `TextAlignRight`, `ListBullets`, `ListNumbers`, `Quotes`

**Time & Calendar (时间与日历)**: `Clock`, `Timer`, `Hourglass`, `Calendar`, `CalendarBlank`, `CalendarCheck`, `Alarm`, `Watch`, `Stopwatch`, `ClockClockwise`

**Transport & Vehicles (交通与车辆)**: `Car`, `Taxi`, `Bus`, `Train`, `Airplane`, `Boat`, `Bicycle`, `Motorcycle`, `Truck`, `Rocket`, `Submarine`, `Parachute`

**UI Elements (界面元素)**: `Check`, `CheckCircle`, `X`, `XCircle`, `Plus`, `Minus`, `DotsThree`, `DotsThreeVertical`, `List`, `Gear`, `GearSix`, `Sliders`, `MagnifyingGlass`, `Spinner`, `CircleNotch`

---

## 5. Usage Patterns (使用模式)

### 5.1 React — Basic Usage

```tsx
import { House, ChatCircle, Gear } from "@phosphor-icons/react";

function App() {
  return (
    <nav>
      <House size={24} weight="bold" />
      <ChatCircle size={24} weight="regular" />
      <Gear size={24} weight="regular" />
    </nav>
  );
}
```

### 5.2 Weight Prop (权重属性)

```tsx
<House weight="thin" />      // 极细 — 1px stroke
<House weight="light" />     // 细体 — 1.5px stroke
<House weight="regular" />   // 常规 — 2px stroke (default)
<House weight="bold" />      // 粗体 — 3px stroke
<House weight="fill" />      // 填充 — solid
<House weight="duotone" />   // 双色调 — two-tone layered
```

### 5.3 IconContext for App-Wide Defaults (全局默认配置)

```tsx
import { IconContext, House, Heart, Cube } from "@phosphor-icons/react";

function App() {
  return (
    <IconContext.Provider
      value={{ color: "limegreen", size: 32, weight: "bold", mirrored: false }}
    >
      <House />   {/* limegreen, 32px, bold */}
      <Heart />   {/* limegreen, 32px, bold */}
    </IconContext.Provider>
  );
}
```

Multiple `IconContext.Provider` can be nested for different regions of the app.

### 5.4 Dynamic Weight Switching (动态权重切换)

```tsx
function FavoriteButton({ isFavorited }: { isFavorited: boolean }) {
  return (
    <Heart
      weight={isFavorited ? "fill" : "regular"}
      color={isFavorited ? "#e74c3c" : "#666"}
      size={24}
    />
  );
}
```

### 5.5 Mirroring for RTL (RTL镜像)

```tsx
<ArrowRight mirrored />  // Flips horizontally for RTL (Arabic, Hebrew) layouts
```

### 5.6 SVG Children Composition (SVG子元素组合)

Icons accept arbitrary SVG children (placed below normal contents). Coordinate space: 256×256.

```tsx
function BadgedIcon() {
  return (
    <Envelope size={32}>
      <circle cx="210" cy="50" r="40" fill="red" />
      <text x="210" y="58" textAnchor="middle" fill="white" fontSize="48">3</text>
    </Envelope>
  );
}
```

### 5.7 SSR / React Server Components (服务端渲染)

```tsx
import { Fish } from "@phosphor-icons/react/ssr";
// SSR variants do NOT use React Context and cannot inherit from IconContext
```

### 5.8 Performance Optimization (性能优化)

```tsx
// Direct file import — avoids transpiling all 9,000+ modules during dev
import { BellSimple } from "@phosphor-icons/react/dist/csr/BellSimple";
```

```js
// next.config.js — Next.js 13+ optimization
module.exports = {
  experimental: { optimizePackageImports: ["@phosphor-icons/react"] },
};
```

### 5.9 Vue Usage (Vue 使用)

```vue
<template>
  <PhHouse :size="24" weight="bold" color="#333" />
</template>
<script setup>
import { PhHouse } from "@phosphor-icons/vue";
</script>
```

### 5.10 Vanilla Web (原生Web)

```html
<link rel="stylesheet" href="@phosphor-icons/web/regular/style.css" />
<link rel="stylesheet" href="@phosphor-icons/web/bold/style.css" />

<i class="ph ph-house"></i>           <!-- Regular -->
<i class="ph-bold ph-house"></i>      <!-- Bold -->
<i class="ph-fill ph-house"></i>      <!-- Fill -->
<i class="ph-duotone ph-house"></i>   <!-- Duotone -->
```

---

## 6. Duotone System (双色调系统)

### 6.1 How Duotone Works (工作原理)

Each duotone icon has **two layers**:
1. **Primary layer (主层)**: Full-opacity strokes and outlines (same as Regular)
2. **Secondary layer (副层)**: A filled shape at reduced opacity (typically 20%)

The secondary layer sits behind the primary strokes, creating depth and dimension.

### 6.2 Customizing Duotone (自定义双色调)

```tsx
// Default — single color, secondary at 20% opacity
<House weight="duotone" color="#6366f1" />

// Custom secondary opacity via CSS
<House
  weight="duotone"
  color="#6366f1"
  style={{ "--ph-duotone-opacity": 0.3 } as React.CSSProperties}
/>
```

### 6.3 Duotone Design Patterns (双色调设计模式)

- **Feature Cards (功能卡片)**: 48-64px duotone icons make benefit sections feel premium
- **Onboarding Steps (引导步骤)**: 64-96px with short descriptions for engaging flows
- **Dashboard KPIs (仪表盘指标)**: Duotone next to metrics adds visual interest
- **Category Headers (分类标题)**: Section markers with personality
- **Empty States (空状态)**: 96-128px as lightweight illustrations for zero-data states

### 6.4 When to Use / Avoid (何时使用/避免)

**Use when**: Icons 32px+, decorative/promotional context, brand personality needed,
feature highlights, pricing tables, visual distinction from competitor UIs.

**Avoid when**: Dense navigation chrome, small sizes (<20px), high-density data tables,
maximum clarity needed, alongside Fill weight (visual conflict).

---

## 7. Customization (定制)

### 7.1 Component Props (组件属性)

| Prop       | Type                        | Default          | Description           |
|------------|------------------------------|------------------|-----------------------|
| `size`     | `number \| string`          | `"1em"`          | Width and height      |
| `color`    | `string`                    | `"currentColor"` | Stroke/fill color     |
| `weight`   | Weight union type            | `"regular"`      | Icon weight           |
| `mirrored` | `boolean`                   | `false`          | Horizontal flip (RTL) |
| `alt`      | `string`                    | `undefined`      | Accessible alt text   |

All standard SVG element props (`className`, `style`, `onClick`, etc.) are also accepted.

### 7.2 Tailwind CSS Integration (配合Tailwind CSS)

```tsx
<House className="text-indigo-500 w-6 h-6" weight="regular" />
<Heart className="text-red-500 hover:text-red-600 transition-colors cursor-pointer" weight="fill" />

<div className="group">
  <Gear className="text-gray-400 group-hover:text-gray-600 transition-colors" />
</div>
```

### 7.3 Animation (动画)

```tsx
// CSS spin animation
<Spinner className="animate-spin" size={24} />

// Framer Motion
<motion.div whileTap={{ scale: 1.4 }} transition={{ type: "spring", stiffness: 300 }}>
  <Heart weight="fill" color="#e74c3c" size={32} />
</motion.div>
```

### 7.4 Combining Weights in One Interface (同一界面混合权重)

A well-designed interface uses **2-3 weights** strategically:

```
┌─────────────────────────────────────────┐
│ ☰ App Name           🔔  👤            │  ← Bold: navigation
├─────────────────────────────────────────┤
│ ├ 📊 Dashboard                         │
│ ├ 📁 Projects                          │  ← Regular: sidebar
│ ├ ⚙ Settings                           │
├─────────────────────────────────────────┤
│  ┌─────────┐ ┌─────────┐ ┌─────────┐  │
│  │ 🏠 feat │ │ 📈 feat │ │ 🔒 feat │  │  ← Duotone: features
│  └─────────┘ └─────────┘ └─────────┘  │
│  Light icons in body text ✎ ☁ 📎       │  ← Light: inline
└─────────────────────────────────────────┘
```

### 7.5 Custom Icons (自定义图标)

Design on a **256×256 grid**, export as SVG with flattened `path` elements:

```tsx
import { forwardRef, ReactElement } from "react";
import { Icon, IconBase, IconWeight } from "@phosphor-icons/react";

const weights = new Map<IconWeight, ReactElement>([
  ["thin",    <path d="..." />],
  ["light",   <path d="..." />],
  ["regular", <path d="..." />],
  ["bold",    <path d="..." />],
  ["fill",    <path d="..." />],
  ["duotone", <><path d="..." opacity="0.2" /><path d="..." /></>],
]);

const CustomIcon: Icon = forwardRef((props, ref) => (
  <IconBase ref={ref} {...props} weights={weights} />
));
```

---

## 8. Design Guidelines (设计指南)

### 8.1 Weight for Hierarchy (用权重建立层级)

| UI Layer (界面层级)         | Recommended Weight (推荐权重) | Size Range |
|-----------------------------|-------------------------------|------------|
| Primary Navigation (主导航)   | Bold or Fill               | 24-28px    |
| Secondary Navigation (次导航) | Regular                    | 20-24px    |
| Content Inline (正文内联)     | Light or Regular            | 16-20px    |
| Feature Highlights (功能亮点) | Duotone                     | 32-64px    |
| Decorative (装饰)            | Thin                        | 48-128px   |
| Actions/Buttons (操作按钮)    | Regular or Bold             | 16-24px    |
| Status Indicators (状态指示)  | Fill                        | 12-16px    |

### 8.2 Consistent Weight per Context (按上下文统一权重)

**Rule**: Within a single UI zone, use ONE weight consistently.
Exception: State variations (Regular → Fill for active) are intentional.

```
❌ Bad:  Navbar uses Bold + Light + Regular mixed randomly
✅ Good: Navbar uses Bold for all icons, Sidebar uses Regular for all icons
```

### 8.3 Size Recommendations (尺寸建议)

| Context (上下文)             | Size (尺寸)   |
|------------------------------|---------------|
| Inline with text (文本内联)    | 16px (1em)   |
| Form/button icons (表单/按钮)  | 16-20px      |
| Navigation items (导航项)      | 20-24px      |
| Tab bar (标签栏)              | 24-28px      |
| Card/feature icons (卡片图标)  | 32-48px      |
| Hero/empty state (主视觉)      | 48-96px      |
| Decorative (装饰)             | 64-128px+    |

### 8.4 Color and Contrast (颜色与对比度)

- `color="currentColor"` (default) inherits text color — automatic dark mode support
- Ensure WCAG 2.1 AA contrast (4.5:1 normal, 3:1 large/UI components)
- Duotone secondary layer at 20% opacity may not meet contrast alone — primary strokes carry meaning
- Avoid pure black (#000) icons on white — use dark gray (#1f2937 or similar)

### 8.5 Pairing with Typography (与排版配合)

| Typeface Style (字体风格)    | Best Icon Weight (最佳图标权重) |
|------------------------------|-------------------------------|
| Thin/Hairline fonts          | Thin or Light                 |
| Regular/Book fonts           | Regular                       |
| Medium/Semibold fonts        | Regular or Bold               |
| Bold/Black fonts             | Bold or Fill                  |
| Display/Decorative fonts     | Duotone                       |

---

## 9. Comparison (对比)

### Phosphor vs Lucide

| Dimension (维度)           | Phosphor Icons             | Lucide Icons                |
|---------------------------|----------------------------|-----------------------------|
| Icon Count (图标数量)       | 1,512 unique (9,072 total) | ~1,500+                     |
| Weights (权重)             | 6 (Thin→Duotone)          | 1 (stroke width adjustable) |
| Fill Variant (填充变体)     | ✅ Dedicated Fill weight   | ❌ No built-in fills        |
| Duotone (双色调)            | ✅ Full duotone system     | ❌ Not available            |
| Visual Hierarchy (视觉层级) | Weight system enables it   | Requires manual styling     |
| Bundle Size (包体积)        | Larger (more variants)     | Smaller (single weight)     |
| Popularity (流行度)         | ~813K weekly downloads     | ~5M+ weekly downloads       |

**Choose Phosphor**: Need visual hierarchy through weight, duotone for marketing, beyond stroke-only.
**Choose Lucide**: Maximum ecosystem adoption (shadcn/ui default), minimal footprint.

### Phosphor vs Material Symbols

| Dimension (维度)           | Phosphor Icons             | Material Symbols             |
|---------------------------|----------------------------|------------------------------|
| Icon Count (图标数量)       | 1,512 unique               | 2,500+                       |
| Technology (技术)          | SVG components             | Variable font + SVG          |
| Weight System (权重系统)    | 6 discrete weights         | Continuous axis (100-700)    |
| Aesthetic (美学)           | Friendly, approachable     | Google Material Design       |
| Independence (独立性)       | Framework-independent      | Tied to Material Design      |

**Choose Phosphor**: SVG-level control, freedom from Material Design aesthetic.
**Choose Material Symbols**: Material ecosystem, continuous weight/fill axes, variable font.

### Phosphor vs Tabler Icons

| Dimension (维度)           | Phosphor Icons             | Tabler Icons                 |
|---------------------------|----------------------------|------------------------------|
| Icon Count (图标数量)       | 1,512 unique               | 5,000+                       |
| Weights (权重)             | 6 weight system            | 1 (adjustable stroke width)  |
| Duotone (双色调)            | ✅ Full system             | ❌ Not available             |

**Choose Phosphor**: Weight system and duotone over raw icon count.
**Choose Tabler**: Maximum icon variety with a single weight.

---

## 10. Best Practices (最佳实践)

### 10.1 Weight System as Design Tool (权重系统作为设计工具)

- **Establish weight zones**: Document which weight each UI zone uses in your design system
- **Limit to 2-3 weights per page**: More creates visual chaos
- **Weight = emphasis**: Heavier weight = more important → guides user attention

### 10.2 Consistent Weight per UI Zone (每个界面区域统一权重)

```
Design System Tokens:
  --icon-weight-nav: "bold"
  --icon-weight-content: "regular"
  --icon-weight-feature: "duotone"
  --icon-weight-inline: "light"
  --icon-weight-active: "fill"
```

### 10.3 State Management with Weights (用权重管理状态)

```tsx
<House weight={isActive ? "fill" : "regular"} />           // Navigation active
<BookmarkSimple weight={isSaved ? "fill" : "regular"} />   // Bookmark saved
<Bell weight={hasUnread ? "fill" : "regular"} />           // Notification unread
<Star weight={index <= rating ? "fill" : "regular"} />     // Rating stars
```

### 10.4 Performance (性能)

1. **Always tree-shake** — import individual icons, never `import *`
2. **Direct file imports** in dev to avoid 9,000+ module transpilation
3. **Next.js** `optimizePackageImports` in `next.config.js`
4. **Lazy-load** icon-heavy pages (50+ unique icons → code-splitting)
5. **Consider `@phosphor-icons/web`** for decorative icons without React overhead

### 10.5 Accessibility (无障碍)

```tsx
<House aria-hidden="true" />                              // Decorative — hide from SR
<House alt="Home" />                                      // Meaningful — provide alt text
<button aria-label="Go to homepage">                      // Icon-only button
  <House size={24} weight="bold" />
</button>
<button>                                                  // Icon + text — icon is decorative
  <House size={20} aria-hidden="true" /><span>Home</span>
</button>
```

### 10.6 Design System Integration (设计系统集成)

1. **Pick your weights**: Most systems need 3 max — Regular, Fill, and one accent (Bold or Duotone)
2. **Create wrapper components**:
   ```tsx
   function NavIcon({ icon: Icon, active, ...props }) {
     return <Icon weight={active ? "fill" : "bold"} size={24} {...props} />;
   }
   function FeatureIcon({ icon: Icon, ...props }) {
     return <Icon weight="duotone" size={48} {...props} />;
   }
   ```
3. **Use IconContext** at layout boundaries for zone-specific defaults
4. **Document decisions** — record weight-to-zone mappings in design system docs

---

## Quick Reference Card (速查卡)

```
┌──────────────────────────────────────────────────┐
│              PHOSPHOR ICONS CHEATSHEET           │
├──────────────────────────────────────────────────┤
│  WEIGHTS (权重):                                  │
│    thin     ─────  1px    极细  Minimal/Elegant  │
│    light    ━━━━━  1.5px  细体  Subtle/Refined   │
│    regular  ██━━━  2px    常规  Default/Balanced  │
│    bold     █████  3px    粗体  Strong/Prominent  │
│    fill     █████  solid  填充  Active/Selected   │
│    duotone  ██▓▓▓  2px+   双色  Expressive/Rich  │
│                                                  │
│  INSTALL: npm i @phosphor-icons/react            │
│  IMPORT:  import { House } from "...react"       │
│  PROPS:   size  color  weight  mirrored  alt     │
│  CONTEXT: <IconContext.Provider value={{...}}>    │
│  SSR:     import { X } from "...react/ssr"       │
│  TOGGLE:  weight={active ? "fill" : "regular"}   │
│                                                  │
│  GOLDEN RULE (黄金法则):                           │
│    One weight per UI zone.                       │
│    2-3 weights per page maximum.                 │
│    Weight = Visual Importance.                   │
└──────────────────────────────────────────────────┘
```

---

*Phosphor Icons transforms icon selection from a binary choice (outlined vs filled) into
a nuanced design decision with 6 weights. The weight system, especially paired with the
unique duotone variant, provides a vocabulary for visual hierarchy that no other icon
library matches.*
