# Material Symbols (Material 符号图标)

> Comprehensive Knowledge File for UED Expert Agent

---

## Metadata

| Field | Value |
|-------|-------|
| **Name** | Material Symbols |
| **Publisher** | Google |
| **URL** | https://fonts.google.com/icons |
| **GitHub** | https://github.com/google/material-design-icons |
| **GitHub Stars** | 52.8K+ (material-design-icons repo) |
| **License** | Apache License 2.0 |
| **Icon Count** | 2,500+ |
| **Design System** | Material Design 3 (MD3) |
| **Study Date** | 2026-02-18 |
| **Author** | zhi.qu |

---

## 1. Overview (概述)

Material Symbols is Google's latest icon system, introduced April 2022 as the
successor to legacy Material Icons. It is the official icon set for Material
Design 3 (MD3), using **variable font technology** with 4 customizable axes
(Fill, Weight, Grade, Optical Size).

- **2,500+ icons** in a single variable font file
- **4 adjustable axes** — dynamic customization without swapping assets
- **3 style variants**: Outlined, Rounded, Sharp
- **Cross-platform**: Web, Android, iOS, Flutter
- **Open source**: Apache 2.0 — free for commercial use
- **Browsable catalog**: https://fonts.google.com/icons

**Why it matters (为什么重要):** Eliminates maintaining multiple icon asset sets
(filled, outlined, thin, bold). A single variable font produces all variations
dynamically via CSS, reducing asset overhead and enabling smooth animated
transitions between icon states.

**Legacy Material Icons:** No longer updated. Supported 5 variants (Outlined,
Filled, Rounded, Sharp, Two-Tone) as static fonts. Google recommends migrating
to Material Symbols for all new projects.

---

## 2. Architecture (架构)

### Variable Font vs Traditional SVG

| Aspect | Variable Font | Traditional SVG |
|--------|---------------|----------------|
| Delivery | Single font (~300–500KB woff2) | Individual files per icon |
| Customization | Runtime via CSS `font-variation-settings` | Different asset files |
| Animation | Smooth CSS transitions between axis values | SVG animation or swapping |
| Bundle at scale | Fixed cost regardless of count | Grows linearly |
| Tree-shaking | N/A (full font loaded) | Load only needed icons |
| Color | Single-color (inherits `color`) | Multi-color possible |

### How It Works

Google Fonts serves Material Symbols via a `<link>` tag. The browser downloads
a woff2 file and renders each icon glyph as a text character via **ligature
rendering** — typing `home` in the font renders the home icon.

```
https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:opsz,wght,FILL,GRAD@20..48,100..700,0..1,-50..200
```

### Integration Options (集成方式)

| Platform | Method |
|----------|--------|
| **Web (CDN)** | Google Fonts `<link>` tag |
| **Web (Self-hosted)** | Fontsource npm packages |
| **Web (SVG)** | Individual SVG downloads |
| **React** | `react-material-symbols` (v4.4+) |
| **Angular** | `@angular/material` icon registry |
| **Android** | Vector Drawable XML / Jetpack Compose |
| **iOS** | SF Symbols mapping / SVG asset catalogs |
| **Flutter** | `material_symbols_icons` (pub.dev) |
| **Figma** | Material Symbols plugin |

### Package Ecosystem (包生态)

| Package | Purpose |
|---------|---------|
| `@fontsource/material-symbols-outlined` | Self-hosted Outlined |
| `@fontsource/material-symbols-rounded` | Self-hosted Rounded |
| `@fontsource/material-symbols-sharp` | Self-hosted Sharp |
| `@fontsource-variable/material-symbols-outlined` | Variable font variant |
| `react-material-symbols` | React component wrapper |
| `@savaryna/tailwindcss-material-symbols` | Tailwind CSS plugin |
| `material_symbols_icons` | Flutter/Dart package |

---

## 3. Variable Font Axes (可变字体轴) — The Unique Feature

### CSS Syntax

```css
.material-symbols-outlined {
  font-variation-settings: 'FILL' 0, 'wght' 400, 'GRAD' 0, 'opsz' 24;
}
```

### 3.1 Fill (填充轴) — `FILL` 0–1, default 0

Toggle between outline (0) and solid filled (1) states. Animatable.
- `FILL: 0` — Default, inactive items, unselected navigation
- `FILL: 1` — Active/selected state, favorited items, toggled on

```css
.nav-icon        { font-variation-settings: 'FILL' 0, 'wght' 400, 'GRAD' 0, 'opsz' 24; }
.nav-icon.active { font-variation-settings: 'FILL' 1, 'wght' 400, 'GRAD' 0, 'opsz' 24; }
```

### 3.2 Weight (字重轴) — `wght` 100–700, default 400

Controls stroke thickness. Match to adjacent text `font-weight`.

| Value | Name | Use |
|-------|------|-----|
| 100 | Thin | Ultra-light display |
| 300 | Light | Secondary elements |
| 400 | Regular | Default / body text |
| 500 | Medium | Slightly emphasized |
| 700 | Bold | Strong emphasis / headers |

### 3.3 Grade (等级轴) — `GRAD` -25–200, default 0

Fine-tunes visual weight **without changing icon size** (unlike Weight which
affects bounding area).

| Value | Context | Reasoning |
|-------|---------|-----------|
| -25 | Dark mode | Reduces glare/halation on dark backgrounds |
| 0 | Light mode (default) | Standard appearance |
| 200 | High emphasis | Maximum visual prominence |

**Dark mode optimization (暗色模式优化):** Light icons on dark backgrounds
appear optically heavier (irradiation illusion). `GRAD: -25` compensates.

```css
@media (prefers-color-scheme: dark) {
  .material-symbols-outlined {
    font-variation-settings: 'FILL' 0, 'wght' 400, 'GRAD' -25, 'opsz' 24;
  }
}
```

### 3.4 Optical Size (光学尺寸轴) — `opsz` 20–48, default 24

Adjusts detail level for rendering size. Smaller = thicker strokes for
legibility. Larger = finer strokes with more detail. **Match `opsz` to actual
rendered `font-size`.**

| Rendered size | opsz | Context |
|---------------|------|---------|
| 20px | 20 | Dense UIs, small badges |
| 24px | 24 | Default Material size |
| 40px | 40 | Prominent icons, FABs |
| 48px | 48 | Hero icons, empty states |

### 3.5 Axis Interactions (轴的交互)

- **Fill + Weight**: `FILL:1, wght:700` = maximum density — use sparingly
- **Weight + Grade**: Both affect thickness; `wght:700` + `GRAD:200` is excessive
- **Grade + Optical Size**: Grade most impactful at `opsz:48`, less visible at 20
- **Fill + Grade (dark mode)**: Use `FILL:1, GRAD:-25` to prevent filled icons appearing too heavy

### 3.6 Recommended Values (常用场景推荐值)

| Use Case | FILL | wght | GRAD | opsz |
|----------|------|------|------|------|
| Default body icon | 0 | 400 | 0 | 24 |
| Active nav item | 1 | 400 | 0 | 24 |
| Dark mode default | 0 | 400 | -25 | 24 |
| Dark mode active | 1 | 400 | -25 | 24 |
| Dense toolbar | 0 | 300 | 0 | 20 |
| FAB icon | 0 | 400 | 0 | 40 |
| Hero / empty state | 0 | 300 | 0 | 48 |
| Bold heading icon | 0 | 700 | 0 | 24 |
| Disabled state | 0 | 300 | -25 | 24 |
| High emphasis callout | 1 | 500 | 200 | 24 |

---

## 4. Style Variants (风格变体)

### Outlined (轮廓) — `Material Symbols Outlined`
Clean strokes, open interiors, modern. **Default choice** for most UIs,
dashboards, professional apps. Neutral personality.

### Rounded (圆角) — `Material Symbols Rounded`
Rounded terminals, softer corners. Consumer apps, children's apps,
friendly brands. Warm, playful personality.

### Sharp (尖角) — `Material Symbols Sharp`
Hard geometric terminals, precise corners. Technical UIs, dev tools,
financial platforms. Authoritative personality.

### Selection Guide (风格选择指南)

| App Type | Recommended | Reasoning |
|----------|-------------|-----------|
| Enterprise SaaS | Outlined | Neutral, professional |
| Consumer mobile | Rounded | Friendly, approachable |
| Developer tools | Sharp | Technical precision |
| E-commerce | Outlined/Rounded | Brand dependent |
| Healthcare | Outlined | Clean, trustworthy |
| Educational/Kids | Rounded | Soft, approachable |
| Financial | Outlined/Sharp | Authority and clarity |

**Mixing variants: Generally discouraged.** Use the Fill axis for state
changes instead of switching between variant families.

---

## 5. Icon Catalog by Category (图标分类目录)

### Action (操作)
`home` `search` `settings` `delete` `bookmark` `favorite` `visibility`
`zoom_in` `done` `info` `help` `history` `language` `print` `dashboard`
`shopping_cart` `thumb_up` `code` `build` `bug_report` `schedule`

### Alert (警告)
`error` `warning` `info` `notification_important` `warning_amber`
`report_problem` `add_alert`

### Audio & Video (音视频)
`play_arrow` `pause` `stop` `skip_next` `skip_previous` `volume_up`
`volume_off` `mic` `mic_off` `videocam` `fast_forward` `replay` `shuffle`
`equalizer` `library_music` `album`

### Communication (通讯)
`mail` `chat` `phone` `forum` `message` `call` `contacts` `sms`
`drafts` `chat_bubble` `comment` `send` `attach_file`

### Content (内容)
`add` `create` `save` `undo` `redo` `content_copy` `content_paste`
`content_cut` `remove` `clear` `select_all` `flag` `link` `push_pin`

### Device (设备)
`smartphone` `laptop` `tablet` `desktop_windows` `battery_full`
`battery_alert` `signal_cellular_alt` `signal_wifi_4_bar` `bluetooth`
`gps_fixed` `screen_rotation`

### Editor (编辑器)
`format_bold` `format_italic` `format_underlined` `format_list_bulleted`
`format_list_numbered` `format_align_left` `format_align_center`
`table_chart` `title` `text_fields` `notes`

### File (文件)
`folder` `folder_open` `file_present` `description` `cloud`
`cloud_upload` `cloud_download` `upload_file` `download` `file_copy`
`create_new_folder`

### Hardware (硬件)
`keyboard` `mouse` `printer` `cast` `headset` `speaker` `tv`
`memory` `storage` `developer_board` `power`

### Image (图像)
`camera` `photo` `photo_library` `filter` `tune` `crop` `rotate_left`
`brightness_high` `contrast` `color_lens` `panorama` `add_a_photo`

### Maps (地图)
`place` `navigation` `directions` `layers` `map` `my_location`
`near_me` `explore` `directions_car` `directions_walk` `terrain` `traffic`

### Navigation (导航)
`menu` `arrow_back` `arrow_forward` `chevron_left` `chevron_right`
`expand_more` `expand_less` `close` `fullscreen` `more_vert` `more_horiz`
`apps` `refresh` `first_page` `last_page`

### Notification (通知)
`notifications` `notifications_active` `notifications_off` `sync`
`sync_disabled` `update` `system_update`

### People (人物)
`person` `group` `account_circle` `face` `person_add` `person_remove`
`people_alt` `manage_accounts` `supervisor_account`

### Places (场所)
`room` `store` `restaurant` `hotel` `school` `business` `apartment`
`house` `fitness_center` `spa`

### Social (社交)
`share` `thumb_up` `thumb_down` `favorite` `star` `star_border`
`public` `groups` `recommend` `rate_review`

### Toggle (切换)
`check_box` `check_box_outline_blank` `radio_button_checked`
`radio_button_unchecked` `toggle_on` `toggle_off` `bookmark_border`
`favorite_border` `star_half`

---

## 6. Usage Patterns (使用模式)

### 6.1 Google Fonts CDN (推荐)

```html
<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:opsz,wght,FILL,GRAD@20..48,100..700,0..1,-50..200" />
```
```html
<span class="material-symbols-outlined">home</span>
```

### 6.2 Self-Hosted (自托管)

```bash
npm install @fontsource-variable/material-symbols-outlined
```
```js
import '@fontsource-variable/material-symbols-outlined';
```

### 6.3 SVG (Tree-shakable)

```bash
npm install @material-symbols/svg-400
```
```js
import HomeIcon from '@material-symbols/svg-400/outlined/home.svg';
```

Smaller payload for few icons, but no variable font axes.

### 6.4 React

```bash
npm install react-material-symbols
```
```tsx
import { MaterialSymbol } from 'react-material-symbols';
import 'react-material-symbols/rounded';

function App() {
  return <MaterialSymbol icon="favorite" size={24} fill weight={400} grade={0} color="red" />;
}
```

**Props:** `icon` (string, required), `size` (number, 24), `fill` (boolean),
`weight` (100–700), `grade` (-25–200), `color` (CSS color), `as` (element tag).

### 6.5 HTML Class Pattern

Icons use ligature rendering — the text content is the icon name (`snake_case`):

```html
<span class="material-symbols-outlined">home</span>
<span class="material-symbols-rounded">arrow_back</span>
<span class="material-symbols-sharp">shopping_cart</span>
```

### 6.6 Tailwind CSS

```bash
npm install @savaryna/tailwindcss-material-symbols
```
```html
<span class="icon">home</span>
<span class="icon icon-rounded">home</span>
<span class="icon icon-700">home</span>
<span class="icon icon-filled">home</span>
```

---

## 7. Material Design 3 Integration (MD3 集成)

### Icons in MD3 Components

| Component | Icon Usage | Size |
|-----------|------------|------|
| FAB | Primary action | 24dp (standard), 36dp (large) |
| Icon Button | Standalone action | 24dp, 20dp (dense) |
| Navigation Bar | Tab icons | 24dp |
| Navigation Rail | Vertical nav | 24dp |
| Navigation Drawer | Leading icon | 24dp |
| Top/Bottom App Bar | Nav + actions | 24dp |
| Chip | Leading/trailing | 18dp |
| List Item | Leading/trailing | 24dp |
| Text Field | Leading/trailing | 24dp |
| Snackbar | Dismiss icon | 24dp |

### Sizing Contexts

- **24dp** — Default (buttons, nav, lists)
- **20dp** — Dense (compact toolbars)
- **18dp** — Chips, tags, compact controls
- **36dp** — Large FAB
- **48dp** — Hero icons, empty states

### Color Tokens (图标颜色令牌)

| Token | Usage |
|-------|-------|
| `on-surface` | Default icon color |
| `on-surface-variant` | Secondary/less prominent |
| `on-primary` | On primary-colored backgrounds |
| `primary` | Highlighted/selected icons |
| `error` | Error/destructive actions |

**Fill axis in navigation:** MD3 uses `FILL: 1` for active/selected nav items
and `FILL: 0` for inactive — the canonical use of the Fill axis.

### Icon + Label Patterns

| Pattern | Icon Position |
|---------|---------------|
| Navigation bar/rail | Above label |
| Extended FAB | Leading (left of label) |
| Chip | Leading or trailing |
| List item | Leading and/or trailing |
| Button | Leading |
| Text field | Leading and/or trailing |

---

## 8. Customization with CSS (CSS 定制)

### 8.1 CSS Custom Properties Pattern (推荐)

Composable axis overrides without re-declaring all four:

```css
.material-symbols-outlined {
  --icon-fill: 0;
  --icon-wght: 400;
  --icon-grad: 0;
  --icon-opsz: 24;
  font-variation-settings:
    'FILL' var(--icon-fill),
    'wght' var(--icon-wght),
    'GRAD' var(--icon-grad),
    'opsz' var(--icon-opsz);
}
.icon-filled { --icon-fill: 1; }
.icon-bold   { --icon-wght: 700; }
.icon-large  { --icon-opsz: 48; font-size: 48px; }
```

**Important:** Raw `font-variation-settings` is all-or-nothing — omitted axes
reset to font defaults, not your base class values. The CSS custom properties
pattern above avoids this pitfall.

### 8.2 Responsive Axes (响应式轴值)

```css
.material-symbols-outlined {
  font-size: 20px;
  font-variation-settings: 'FILL' 0, 'wght' 300, 'GRAD' 0, 'opsz' 20;
}
@media (min-width: 768px) {
  .material-symbols-outlined {
    font-size: 24px;
    font-variation-settings: 'FILL' 0, 'wght' 400, 'GRAD' 0, 'opsz' 24;
  }
}
```

### 8.3 Dark/Light Mode Grade (暗/亮模式等级)

```css
:root { --icon-grad: 0; }
@media (prefers-color-scheme: dark) {
  :root { --icon-grad: -25; }
}
```

### 8.4 Animated Fill Transitions (填充动画)

```css
.icon-toggle {
  font-variation-settings: 'FILL' 0, 'wght' 400, 'GRAD' 0, 'opsz' 24;
  transition: font-variation-settings 0.3s ease;
  cursor: pointer;
}
.icon-toggle:hover,
.icon-toggle.active {
  font-variation-settings: 'FILL' 1, 'wght' 400, 'GRAD' 0, 'opsz' 24;
}
```

### 8.5 Like Button Animation (点赞动画)

```css
.like-btn {
  font-variation-settings: 'FILL' 0, 'wght' 400, 'GRAD' 0, 'opsz' 24;
  transition: font-variation-settings 0.25s cubic-bezier(0.4, 0, 0.2, 1);
  color: var(--on-surface);
}
.like-btn.liked {
  font-variation-settings: 'FILL' 1, 'wght' 400, 'GRAD' 0, 'opsz' 24;
  color: var(--error);
}
```

### 8.6 Scale + Fill Combined

```css
.bookmark-btn {
  font-variation-settings: 'FILL' 0, 'wght' 400, 'GRAD' 0, 'opsz' 24;
  transition: font-variation-settings 0.2s ease, transform 0.2s ease;
}
.bookmark-btn:active { transform: scale(0.85); }
.bookmark-btn.saved {
  font-variation-settings: 'FILL' 1, 'wght' 400, 'GRAD' 0, 'opsz' 24;
}
```

---

## 9. Comparison (对比)

### Material Symbols vs Material Icons (Legacy)

| Aspect | Material Symbols | Material Icons |
|--------|-----------------|----------------|
| Status | **Active** | **Deprecated** |
| Technology | Variable font | Static font files |
| Axes | 4 (Fill, Weight, Grade, Optical Size) | None |
| Variants | 3 (Outlined, Rounded, Sharp) | 5 (+Filled, Two-Tone) |
| Icons | 2,500+ | ~2,000 |
| Fill toggle | `FILL` axis (animatable) | Separate font (non-animatable) |
| Design system | MD3 | MD2 |

**Migration:** Replace `material-icons-outlined` → `material-symbols-outlined`.
Most names identical; some renamed — test visually.

### Material Symbols vs Lucide

| Aspect | Material Symbols | Lucide |
|--------|-----------------|--------|
| Icons | 2,500+ | 1,500+ |
| Format | Variable font + SVG | SVG only |
| Customization | 4 font axes | Stroke width, size, color |
| Variants | 3 | 1 |
| Tree-shaking | Font: No / SVG: Yes | Yes |
| Bundle (few icons) | Larger (~300KB font) | Smaller |
| Bundle (many icons) | Smaller (fixed) | Larger (linear) |
| Best for | MD3, Google ecosystem | Lightweight, custom systems |

### Material Symbols vs Phosphor

| Aspect | Material Symbols | Phosphor |
|--------|-----------------|----------|
| Icons | 2,500+ | 1,200+ |
| Weights | 100–700 continuous | 6 discrete |
| Duotone | No | Yes (unique) |
| Font axes | 4 | None |
| Best for | MD3 ecosystem | Multi-weight, duotone needs |

### Material Symbols vs SF Symbols (Apple)

| Aspect | Material Symbols | SF Symbols |
|--------|-----------------|------------|
| Platform | Cross-platform | Apple only |
| Icons | 2,500+ | 5,000+ |
| Rendering | 1 mode (monochrome) | 4 modes (Mono, Hierarchical, Palette, Multicolor) |
| License | Apache 2.0 (open) | Apple proprietary |
| Best for | Android, Web, cross-platform | iOS/macOS native |

---

## 10. Best Practices (最佳实践)

### Fill Axis (填充轴)
- Nav bars: `FILL: 0` unselected, `FILL: 1` selected
- Favorites/bookmarks: Animate `FILL: 0 → 1` on toggle
- Stars: `FILL: 1` rated, `FILL: 0` unrated
- Don't use Fill to distinguish different meanings — use different icons

### Weight Axis (字重轴)
- Match icon `wght` to adjacent text `font-weight`
- Body (400) → `wght: 400`, Headings (700) → `wght: 700`
- Creates visual harmony (视觉和谐) between text and icons

### Grade Axis (等级轴)
- Light theme: `GRAD: 0`, Dark theme: `GRAD: -25`
- High emphasis: `GRAD: 200`
- Match icon grade to text font grade when available

### Optical Size (光学尺寸)
- Always match `opsz` to actual rendered `font-size`
- 20px → `opsz: 20` (thicker), 48px → `opsz: 48` (finer)
- Never use `opsz: 48` at 20px — strokes too thin

### Performance (性能)

| Strategy | When | Trade-off |
|----------|------|-----------|
| CDN variable font | Standard web | ~300–500KB, cached via Google Fonts |
| Self-hosted font | Privacy-sensitive | Same size, your CDN |
| Individual SVGs | <10 icons | Smallest for few, no axes |
| Subset font | 50–200 icons | Smaller file, limited set |

Crossover: <20 icons → SVGs lighter; 50+ icons → variable font wins.

### Accessibility (无障碍)

**Decorative icons** (next to text labels):
```html
<button>
  <span class="material-symbols-outlined" aria-hidden="true">delete</span>
  Delete
</button>
```

**Standalone icons** (no visible text):
```html
<button aria-label="Delete item">
  <span class="material-symbols-outlined" aria-hidden="true">delete</span>
</button>
```

**Alternative — `role="img"`:**
```html
<span class="material-symbols-outlined" role="img" aria-label="Error">error</span>
```

**Font override compatibility:** `role="img"` allows users to override fonts
while preserving icon rendering:
```css
*:not([role="img"]) { font-family: Verdana, sans-serif !important; }
```

**Contrast:** Icons must meet WCAG 2.1 non-text contrast ratio (3:1).

### Design Consistency Checklist (设计一致性检查清单)

- [ ] Single style variant throughout the app
- [ ] Icon `wght` matches adjacent text `font-weight`
- [ ] `opsz` matches rendered `font-size`
- [ ] `FILL` axis for active/inactive, not different icons
- [ ] `GRAD: -25` in dark mode
- [ ] Consistent sizing per component context (24dp default)
- [ ] `aria-hidden="true"` on decorative icons
- [ ] `aria-label` on standalone icons
- [ ] Tested at 1x and 2x pixel density

---

## Quick Reference (快速参考)

```html
<!-- Load font -->
<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:opsz,wght,FILL,GRAD@20..48,100..700,0..1,-50..200" />

<!-- Use icon -->
<span class="material-symbols-outlined">icon_name</span>

<!-- Accessible standalone -->
<button aria-label="Search">
  <span class="material-symbols-outlined" aria-hidden="true">search</span>
</button>
```

```css
/* Base config */
.material-symbols-outlined {
  font-variation-settings: 'FILL' 0, 'wght' 400, 'GRAD' 0, 'opsz' 24;
  font-size: 24px;
}
/* Dark mode */
@media (prefers-color-scheme: dark) {
  .material-symbols-outlined {
    font-variation-settings: 'FILL' 0, 'wght' 400, 'GRAD' -25, 'opsz' 24;
  }
}
/* Active nav */
.nav-icon.active {
  font-variation-settings: 'FILL' 1, 'wght' 400, 'GRAD' 0, 'opsz' 24;
}
/* Fill animation */
.icon-toggle { transition: font-variation-settings 0.3s ease; }
```

---

## Resources (资源)

| Resource | URL |
|----------|-----|
| Icon Browser | https://fonts.google.com/icons |
| Developer Guide | https://developers.google.com/fonts/docs/material_symbols |
| GitHub | https://github.com/google/material-design-icons |
| MD3 Guidelines | https://m3.material.io/styles/icons |
| Fontsource | https://fontsource.org/fonts/material-symbols |
| React Package | https://www.npmjs.com/package/react-material-symbols |
| Font Glossary | https://fonts.google.com/knowledge/glossary/material_symbols |

---

*Last updated: 2026-02-18 | Author: zhi.qu*
