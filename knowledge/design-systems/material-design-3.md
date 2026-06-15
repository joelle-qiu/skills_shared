# Material Design 3 (M3)

> **Publisher**: Google
> **Version**: Material Design 3 (Material You) + M3 Expressive (2025)
> **URL**: m3.material.io
> **Study Date**: 2026-02-18
> **Source**: Official M3 documentation, Material Web docs, Android developer guides

---

## Design Philosophy (设计哲学)

### Material You: Personal, Adaptive, Expressive Design (个人化、自适应、表达性设计)

Material Design 3 (also known as "Material You") represents a fundamental philosophical shift from
its predecessor. Where M2 prioritized **consistency and standardization**, M3 centers on **user
authenticity and personalization** — adapting to individual preferences, devices, and accessibility
needs.

Core tenets (核心原则):

1. **Personal (个人化)** — Design adapts to the individual user through dynamic color extraction
   from wallpapers, personal preferences, and device context
2. **Adaptive (自适应)** — Layouts, components, and interactions fluidly respond to different screen
   sizes, input modalities, and platform conventions
3. **Expressive (表达性)** — Design supports emotional resonance through vibrant color, contrasting
   shapes, fluid motion, and flexible typography

### M3 Expressive (2025 Update) (表达性更新)

The latest evolution of M3, announced at Google I/O 2025, emphasizes **emotion-driven UX**:

- **Vibrant colors**: Expanded color expression with richer tonal palettes
- **Intuitive motion**: New physics-based motion system with spring dynamics
- **Adaptive components**: 14 new and updated components (toolbars, split buttons, button groups,
  loading indicators, etc.)
- **Contrasting shapes**: Expanded library of 35 decorative shapes with shape morph motion
- **Flexible typography**: More typographic freedom for brand expression

The philosophy is that "expressiveness can mean quiet, and it can also mean loud" — allowing
designers to choose their level of visual intensity while maintaining usability and accessibility.

### Design Principles Summary (设计原则总结)

| Principle | M2 Approach | M3 Approach |
|-----------|-------------|-------------|
| Color | Fixed palette, manual selection | Dynamic, algorithmic, personalized |
| Shape | Rectangular, sharp corners | Rounded, soft, expressive corners |
| Layout | Fixed grid, preset themes | Adaptive, fluid, responsive |
| Accessibility | Manual compliance | Natively built into every element |
| Motion | Utility-based animations | Purposeful, expressive, physics-based |
| Customization | Minimal | Deep brand and user personalization |

---

## Design Tokens (设计令牌)

Design tokens are the foundational building blocks of M3's visual language. They store style values
(colors, fonts, shapes, spacing, elevation) so the same values can be used consistently across
designs, code, tools, and platforms.

M3 tokens follow a three-tier hierarchy (三层令牌层级):

1. **Reference tokens (ref)** — Raw, context-free values (e.g., `--md-ref-palette-primary40`)
2. **System tokens (sys)** — Contextual, semantic values (e.g., `--md-sys-color-primary`)
3. **Component tokens (comp)** — Component-specific applications (e.g., `--md-filled-button-container-color`)

### Color System (色彩系统)

#### HCT Color Space (HCT 色彩空间)

M3 introduces a revolutionary color space called **HCT (Hue, Chroma, Tone)** that combines:
- **CAM16** — for perceptually accurate hue and chroma
- **CIE-Lab L*** — for perceptually accurate lightness (tone)

HCT enables guaranteed accessibility:
- Tone difference of **40** → contrast ratio ≥ 3.0
- Tone difference of **50** → contrast ratio ≥ 4.5
- M3 uses a minimum tone difference of **60** for excellent readability

#### Dynamic Color (动态色彩)

Dynamic Color is M3's signature innovation, powered by the **Monet** color system:

1. **Source extraction** — Colors are automatically extracted from user wallpapers, content images,
   or a brand-defined seed color
2. **Tonal palette generation** — A single seed color generates 5 complete tonal palettes using
   HCT color science, each containing 13 tonal values (0–100)
3. **Scheme assignment** — Tonal values are mapped to semantic color roles for both light and dark
   themes

Sources for dynamic color (动态色彩来源):
- User wallpaper (Android 12+)
- Content-based (from images in the UI)
- Brand color (fixed seed color)

#### Color Scheme / Roles (色彩方案 / 角色)

M3 organizes colors into **5 key color groups**, each generating a tonal palette:

| Group | Purpose (用途) |
|-------|----------------|
| **Primary** | Key components, prominent buttons, FABs, active states |
| **Secondary** | Less prominent components like filter chips, expanding expression |
| **Tertiary** | Contrasting accents, balancing primary/secondary, highlighting elements |
| **Neutral** | Surfaces, backgrounds, high-emphasis text and icons |
| **Neutral Variant** | Medium-emphasis text, outline variants |

Each group generates multiple **color roles** (色彩角色):

```
Primary         → primary, onPrimary, primaryContainer, onPrimaryContainer
Secondary       → secondary, onSecondary, secondaryContainer, onSecondaryContainer
Tertiary        → tertiary, onTertiary, tertiaryContainer, onTertiaryContainer
Error           → error, onError, errorContainer, onErrorContainer
Surface         → surface, onSurface, surfaceVariant, onSurfaceVariant
                → surfaceDim, surfaceBright
                → surfaceContainerLowest, surfaceContainerLow
                → surfaceContainer, surfaceContainerHigh, surfaceContainerHighest
Outline         → outline, outlineVariant
Fixed           → primaryFixed, primaryFixedDim, onPrimaryFixed, onPrimaryFixedVariant
                → secondaryFixed, secondaryFixedDim, tertiaryFixed, tertiaryFixedDim
Other           → shadow, scrim, inverseSurface, inverseOnSurface, inversePrimary
```

Key terminology (关键术语):
- **On-colors (前景色)** — Text/icons placed on parent colors (e.g., `onPrimary` on `primary`);
  guarantee ≥ 4.5:1 contrast
- **Container (容器色)** — Fill colors for foreground elements like buttons (not for text/icons)
- **Variant (变体)** — Lower-emphasis alternatives (e.g., `outlineVariant`)
- **Fixed / Fixed-Dim** — Colors that remain consistent across light and dark themes
- **Inverse** — Colors for reverse-contrast contexts (e.g., snackbars)

#### Tonal Palettes (色调调色板)

Each key color generates a tonal palette with **13 tones**:
`0, 10, 20, 25, 30, 35, 40, 50, 60, 70, 80, 90, 95, 98, 99, 100`

- Tone 0 = pure black; Tone 100 = pure white
- Light theme typically uses tones 10–40 for foreground, 80–99 for backgrounds
- Dark theme reverses the mapping

#### Material Theme Builder (主题构建工具)

Official tool for creating custom M3 themes:
- Generate accessible light/dark schemes from a seed color or source image
- HCT color picker with hue, chroma, and tone controls
- Brand color harmonization
- Code export for Android, Flutter, Web, and Figma
- URL: material-foundation.github.io/material-theme-builder

### Typography System (排版系统)

#### Type Scale (字体比例尺)

M3 defines 5 typographic roles, each with 3 sizes (small, medium, large) = **15 type styles**:

| Role | Purpose (用途) | Default Sizes |
|------|----------------|---------------|
| **Display** | Largest, most prominent; hero text, splash screens | L: 57px, M: 45px, S: 36px |
| **Headline** | Major section headings; high-emphasis text | L: 32px, M: 28px, S: 24px |
| **Title** | Secondary headings; subsections, card titles | L: 22px, M: 16px, S: 14px |
| **Body** | Main content text; paragraphs, descriptions | L: 16px, M: 14px, S: 12px |
| **Label** | UI labels; buttons, tabs, navigation, captions | L: 14px, M: 12px, S: 11px |

Each type style specifies 4 properties (每种样式包含4个属性):
1. **Font family** (字体族) — `--md-sys-typescale-[role]-[size]-font`
2. **Font size** (字号) — `--md-sys-typescale-[role]-[size]-size`
3. **Line height** (行高) — `--md-sys-typescale-[role]-[size]-line-height`
4. **Font weight** (字重) — `--md-sys-typescale-[role]-[size]-weight`

#### Typefaces (字体)

M3 distinguishes two typeface categories:
- **Brand typeface** (`--md-ref-typeface-brand`) — Used for Display, Headline roles; expresses
  brand personality
- **Plain typeface** (`--md-ref-typeface-plain`) — Used for Body, Label, Title roles; optimized
  for readability

Default: **Roboto** with weights 400 (Regular), 500 (Medium), 700 (Bold).

#### Applying Type (排版应用)

CSS class convention: `.md-typescale-[role]-[size]`
```css
/* Example: applying body medium type style */
.md-typescale-body-medium {
  font-family: var(--md-sys-typescale-body-medium-font);
  font-size: var(--md-sys-typescale-body-medium-size);
  line-height: var(--md-sys-typescale-body-medium-line-height);
  font-weight: var(--md-sys-typescale-body-medium-weight);
}
```

### Shape System (形状系统)

#### Corner Radius Scale (圆角比例尺)

M3 defines a systematic corner radius scale with semantic shape tokens:

| Token | Value | Usage (用途) |
|-------|-------|--------------|
| `none` | 0px | Square corners; full-bleed elements |
| `extra-small` | 4px | Small elements; chips, checkboxes |
| `small` | 8px | Buttons, text fields |
| `medium` | 12px | Cards, dialogs |
| `large` | 16px | FABs, navigation drawers |
| `large-increased` | 20px | Enhanced large shape |
| `extra-large` | 28px | Bottom sheets, large surfaces |
| `extra-large-increased` | 32px | Enhanced extra-large shape |
| `extra-extra-large` | 48px | Very large rounded elements |
| `full` | 9999px | Fully rounded; pills, circular |

CSS token: `--md-sys-shape-corner-[size]`

#### M3 Expressive Shape Library (表达性形状库)

The Expressive update adds **35 decorative shapes** beyond simple rounded rectangles:
- Organic shapes (squircles, cloud-like forms)
- Geometric shapes (hexagons, cut corners)
- **Shape morph motion** — Animated transitions between shapes (used in loading indicators)

#### Shape Orientation (形状方向)

Corners can be applied with different orientations:
- Top (`top-start`, `top-end`)
- Bottom (`bottom-start`, `bottom-end`)
- Left / Right combinations

### Spacing & Layout (间距与布局)

#### Grid System (网格系统)

M3 uses a responsive **column-based grid** that adapts across breakpoints:

| Screen Size | Columns | Margins | Gutters |
|-------------|---------|---------|---------|
| Compact (< 600dp) | 4 columns | 16dp | 8dp |
| Medium (600–839dp) | 8 columns | 24dp | 16dp |
| Expanded (840dp+) | 12 columns | 24dp | 24dp |

Baseline grid: **4dp** increment grid (all dimensions should be multiples of 4dp).
Common spacing values: 4, 8, 12, 16, 24, 32, 48dp.

#### Window Size Classes (窗口尺寸类别)

M3 defines size classes for responsive design:

| Class | Width Range | Typical Devices |
|-------|-------------|-----------------|
| **Compact** | 0–599dp | Phones (portrait) |
| **Medium** | 600–839dp | Tablets (portrait), foldables |
| **Expanded** | 840–1199dp | Tablets (landscape), small desktops |
| **Large** | 1200–1599dp | Standard desktops |
| **Extra-large** | 1600dp+ | Ultra-wide, multi-monitor |

#### Canonical Layouts (规范布局)

M3 provides proven, adaptive layout patterns:

1. **List-Detail (列表-详情)** — Two-pane layout; shows list and detail side-by-side on expanded
   screens, single-pane on compact. Ideal for: messaging, email, contacts.
2. **Supporting Pane (辅助面板)** — Main content with supplementary panel. Ideal for: document
   editing, settings with preview.
3. **Feed (信息流)** — Scrollable content stream that adapts grid columns by screen width.
   Ideal for: social media, news, galleries.

Behavior by screen size (按屏幕尺寸的行为):
- **Compact**: Single-pane, full-width content
- **Medium**: Optional side panel or bottom sheet
- **Expanded**: Multi-pane layouts with persistent navigation

### Elevation System (层级系统)

#### Elevation Levels (层级等级)

M3 defines **6 elevation levels** (0 through +5):

| Level | dp Value | Rest/Interactive | Usage (用途) |
|-------|----------|------------------|--------------|
| 0 | 0dp | Rest | Flat surfaces, backgrounds |
| +1 | 1dp | Rest | Cards, slight lift |
| +2 | 3dp | Rest | Raised surfaces, app bars |
| +3 | 6dp | Rest | Navigation drawers, modals |
| +4 | 8dp | Interactive only | Hover state elevation |
| +5 | 12dp | Interactive only | Dragged state elevation |

- Levels 0–3: Available for elements at rest
- Levels 4–5: Reserved for user interaction states (hover, drag)

#### Shadow vs. Tonal Elevation (阴影 vs 色调层级)

M3 introduces a dual elevation strategy:

- **Shadow elevation** — Traditional drop shadows; used sparingly, mainly for elevated surfaces
  that need clear separation from backgrounds
- **Tonal elevation** — Surface tint color overlaid at varying opacity based on elevation level;
  provides subtle depth without heavy shadows. This is M3's preferred approach.

`surfaceColorAtElevation()` computes surface tonal colors at different levels by overlaying the
surface tint color on the base surface color with varying alpha.

CSS token: `--md-elevation-level: [0-5]`
Shadow color token: `--md-sys-color-shadow`

---

## Key Components (核心组件)

M3 organizes its component library into functional categories:

### Buttons / Actions (按钮 / 操作)

| Component | Description (描述) | Key Usage |
|-----------|--------------------|-----------|
| **Filled Button** | High-emphasis; solid background | Primary actions, CTAs |
| **Outlined Button** | Medium-emphasis; border only | Secondary actions |
| **Text Button** | Low-emphasis; no container | Tertiary actions, inline links |
| **Elevated Button** | Medium-emphasis with shadow | Actions needing separation from surface |
| **Tonal Button** | Medium-emphasis; tonal fill | Actions between filled and outlined |
| **FAB** | Floating action button; circular | Primary screen action |
| **Extended FAB** | FAB with text label | Primary action with clear label |
| **FAB Menu** | Opens multiple actions from FAB | Related primary actions |
| **Icon Button** | Icon-only; 4 variants | Compact actions (favorites, share) |
| **Segmented Button** | Toggle between 2–5 options | View switching, filtering |
| **Split Button** *(new)* | Button + connected menu dropdown | Action with related options |
| **Button Groups** *(new)* | Related buttons that interact | Grouped related actions |
| **Toolbars** *(new)* | Flexible action containers | Frequently used actions |

### Communication (沟通)

| Component | Description (描述) |
|-----------|-------------------|
| **Badges** | Notification counts/status on icons |
| **Progress Indicators** | Linear/circular progress (now with wave effect) |
| **Loading Indicator** *(new)* | Shape-morphing short-wait indicator (< 5 seconds) |
| **Snackbar** | Brief feedback messages at bottom of screen |
| **Tooltips** | Brief descriptive labels on hover/long-press |

### Containment (容器)

| Component | Description (描述) |
|-----------|-------------------|
| **Cards** | Content containers with 3 variants: elevated, filled, outlined |
| **Carousel** | Horizontally scrollable collection of items |
| **Dialogs** | Important prompts interrupting user flow |
| **Bottom Sheets** | Secondary content anchored to bottom |
| **Side Sheets** | Secondary content anchored to side |
| **Dividers** | Thin lines grouping content in lists/containers |
| **Lists** | Continuous vertical indexes of text and images |

### Navigation (导航)

| Component | Screen Size | Description (描述) |
|-----------|-------------|-------------------|
| **Navigation Bar** | Compact | Bottom bar with 3–5 top-level destinations |
| **Navigation Rail** | Medium | Vertical side rail for 3–7 destinations |
| **Navigation Drawer** | Expanded | Full side panel; standard or modal |
| **Tabs** | All sizes | Horizontal content organization (primary/secondary) |
| **Top App Bar** | All sizes | Screen title, navigation, actions |

Navigation selection by device (按设备选择导航):
- **Phone**: Navigation Bar (bottom)
- **Tablet**: Navigation Rail (side)
- **Desktop/Large**: Navigation Drawer (side panel)

### Selection (选择)

| Component | Description (描述) |
|-----------|-------------------|
| **Checkbox** | Select one or more items; includes indeterminate state |
| **Radio Button** | Select one option from a set |
| **Switch** | Toggle on/off for a single item |
| **Chips** | 4 types: assist, filter, input, suggestion |
| **Sliders** | Select from a continuous or discrete range |
| **Date Pickers** | Calendar or input-based date selection |
| **Time Pickers** | Clock or input-based time selection |
| **Menus** | Temporary list of choices on a surface |

### Text Input (文本输入)

| Component | Description (描述) |
|-----------|-------------------|
| **Text Fields** | 2 variants: filled (default), outlined |
| **Search** | Search input with suggestions and filtering |

---

## Interaction Patterns (交互模式)

### States (状态)

M3 defines **6 interaction states** for all interactive elements:

| State | Visual Treatment | Opacity |
|-------|------------------|---------|
| **Enabled (启用)** | Default appearance; no overlay | — |
| **Disabled (禁用)** | Reduced opacity (38%); non-interactive | 38% content opacity |
| **Hovered (悬停)** | State layer overlay on cursor hover | 8% opacity |
| **Focused (聚焦)** | State layer overlay on keyboard focus | 10% opacity |
| **Pressed (按下)** | State layer overlay + ripple on press | 10% opacity |
| **Dragged (拖拽)** | State layer overlay while dragging | 16% opacity |

#### State Layers (状态层)

State layers are **semi-transparent overlays** that indicate interactive state:
- Color matches the content color (e.g., primary content → primary state layer)
- Only **one state layer** active at a time
- Applied to entire element or as a circular ripple
- State layers stack with the component's container color

#### Ripple Effect (涟漪效果)

The signature M3 visual feedback:
- Displays on hover and press interactions
- Can attach to parent element, referenced element, or imperatively
- Supports Material theming via color tokens
- Provides universal feedback for touch and pointer interactions

### Motion (动效)

#### Motion Philosophy (动效哲学)

M3 motion serves three purposes:
1. **Guide** — Help users navigate by showing spatial relationships
2. **Express** — Reinforce brand personality and emotional tone
3. **Delight** — Create engaging, satisfying micro-interactions

#### Easing Curves (缓动曲线)

| Curve | Purpose (用途) | CSS Value |
|-------|----------------|-----------|
| **Emphasized** | Default; most transitions | `cubic-bezier(0.2, 0, 0, 1)` |
| **Emphasized Decelerate** | Elements entering screen | `cubic-bezier(0.05, 0.7, 0.1, 1)` |
| **Emphasized Accelerate** | Elements exiting screen | `cubic-bezier(0.3, 0, 0.8, 0.15)` |
| **Standard** | Property changes, resizing | `cubic-bezier(0.2, 0, 0, 1)` |
| **Standard Decelerate** | Entering at peak velocity | `cubic-bezier(0, 0, 0, 1)` |
| **Standard Accelerate** | Permanently leaving | `cubic-bezier(0.3, 0, 1, 1)` |

#### Duration Tokens (持续时间令牌)

Durations vary by platform to account for viewing distance and screen travel:

| Platform | Typical Duration | Range |
|----------|------------------|-------|
| **Mobile** | 300ms | 195ms (exit) – 375ms (complex) |
| **Tablet** | ~390ms | ~30% longer than mobile |
| **Desktop** | 150–200ms | Faster, simpler than mobile |
| **Wearable** | ~210ms | ~30% shorter than mobile |

Rule: Transitions exceeding **400ms** feel too slow. Keep motion short enough to avoid waiting
but long enough for comprehension.

#### M3 Expressive Motion Physics (表达性动效物理)

The Expressive update introduces **spring-based physics** as the default motion model:
- Parameters: **damping**, **mass**, **stiffness**, **bounce**
- Easing and duration are treated as **matched pairs** (not independent values)
- Token-driven: `M3Motion.emphasized.duration` + `M3Motion.emphasized.curve` used together
- Visual duration separates the main animation from the "bouncy" settling phase

#### Transition Types (过渡类型)

| Transition | Use Case (使用场景) |
|------------|---------------------|
| **Container transform** | Element expanding into a new surface (card → detail) |
| **Shared axis** | Navigation between related pages (forward/backward) |
| **Fade through** | Switching between unrelated content |
| **Fade** | Simple appear/disappear |

### Touch Targets (触摸目标)

Minimum touch target specifications:

| Property | Value |
|----------|-------|
| Minimum size | **48 × 48 dp** (~9mm physical) |
| Minimum spacing | **8dp** between targets |
| Physical recommendation | **7–10mm** range |

M3 components (Checkbox, Switch, RadioButton, etc.) automatically include padding to meet the 48dp
minimum, even if the visual element is smaller.

### Adaptive Layouts (自适应布局)

M3's adaptive design system responds to:

1. **Window size class** — Compact / Medium / Expanded / Large / Extra-large
2. **Device posture** — Flat, half-open (foldables), tabletop mode
3. **Input modality** — Touch, stylus, keyboard, mouse
4. **Orientation** — Portrait, landscape

Adaptation strategies (适应策略):
- **Reflow**: Rearrange elements for different widths
- **Reveal**: Show/hide supplementary content at breakpoints
- **Transform**: Change component type (e.g., bottom bar → rail → drawer)
- **Expand/Collapse**: Grow or shrink elements proportionally

---

## Material You: Personalization (个性化)

### Dynamic Color Extraction (动态色彩提取)

The personalization pipeline:

1. **Quantization** — Wallpaper/image pixels are reduced to representative colors using clustering
   algorithms
2. **Scoring** — Candidate colors are evaluated for chroma, coverage, and distinctiveness
3. **Seed selection** — The best candidate becomes the seed color
4. **Palette generation** — HCT color science generates 5 tonal palettes from the seed
5. **Scheme mapping** — Tones are assigned to 29+ color roles for light and dark themes

#### Material Color Utilities (MCU) (色彩工具库)

The official open-source library powering dynamic color:
- Repository: `material-foundation/material-color-utilities`
- Available in: TypeScript, Java, Kotlin, Dart, Swift, C++
- Capabilities: color blending, quantization, image extraction, scheme generation

### User Customization Philosophy (用户定制理念)

M3's personalization philosophy (个性化哲学):

- **System-level**: OS-wide dynamic color from wallpaper (Android 12+)
- **App-level**: Apps can adopt system colors or define brand seeds
- **Content-level**: Colors can derive from in-app content (album art, product images)
- **User choice**: Preset color themes, manual color selection, contrast preferences

Personalization is not decoration — it builds **emotional connection** between user and device,
increasing engagement and satisfaction.

---

## Platform Guidelines (平台指南)

### Android (安卓)

- **Dynamic Color**: Natively supported on Android 12+ via `DynamicColors` API
- **Material Components for Android**: Full M3 component library via `com.google.android.material`
- **Jetpack Compose**: First-class M3 support via `androidx.compose.material3`
- **Window Size Classes**: `WindowSizeClass` API for adaptive layouts
- **Canonical Layouts**: Compose APIs for list-detail, supporting pane, feed patterns
- M3 is the **default** design system for new Android apps

### Web (网页)

- **Material Web Components**: Custom elements for web (`@material/web`)
- CSS custom property tokens for theming: `--md-sys-color-*`, `--md-sys-typescale-*`, etc.
- **Current status**: Material Web is in maintenance mode; M3 Expressive not yet implemented for Web
- Alternative: Community frameworks (Vuetify, Angular Material, MUI) provide M3-inspired components

### Flutter

- **Material 3** is the **default** theme in Flutter 3.16+
- `useMaterial3: true` in `ThemeData` (now default)
- `ColorScheme.fromSeed()` generates M3 color schemes from a single seed color
- `DynamicColorPlugin` for platform-native dynamic color on Android
- Full component parity with Android Material Components

### iOS / Cross-Platform (跨平台)

- M3 can be applied on iOS via Flutter or custom implementations
- Designers should balance M3 patterns with iOS-native conventions (navigation, gestures)
- Dynamic Color is Android-specific; iOS apps typically use brand-defined seeds

---

## Accessibility (无障碍)

### Core Principles (核心原则)

M3 embeds accessibility into every layer of the design system:

1. **Color contrast** — All color role pairings guarantee WCAG-compliant contrast ratios
   - Small text: minimum **4.5:1** contrast ratio
   - Large text (14pt bold or 18pt+): minimum **3:1** contrast ratio
   - HCT tone differences ensure mathematical contrast guarantees

2. **Touch targets** — Minimum 48 × 48dp with 8dp spacing; components include automatic padding

3. **State indication** — Visual states (hover, focus, press, disabled) provide clear feedback
   for all input modalities including keyboard and switch access

4. **Content hierarchy** — Type scale creates clear reading order; semantic HTML/roles for
   screen readers

5. **Motion sensitivity** — Respect `prefers-reduced-motion`; ensure functionality without
   animation; keep transitions under 400ms

6. **Color independence** — Never rely on color alone to convey information; use text labels,
   icons, and patterns as supplements

### WCAG Alignment (WCAG 对齐)

| WCAG Criterion | M3 Support |
|----------------|------------|
| 1.4.3 Contrast (Minimum) | Built into color role system via HCT |
| 1.4.11 Non-text Contrast | Component outlines and state layers |
| 2.1.1 Keyboard | Focus states and keyboard navigation |
| 2.4.7 Focus Visible | Focus state layers (10% opacity) |
| 2.5.5 Target Size | 48dp minimum touch targets |

---

## M3 vs M2: Key Differences (M3 vs M2 关键区别)

| Aspect | Material Design 2 | Material Design 3 |
|--------|-------------------|-------------------|
| **Color** | Fixed palette; manual primary/secondary | Dynamic color; HCT; 5 key colors + tonal palettes |
| **Shape** | Mostly rectangular; sharp or slightly rounded | Expressive rounded corners; 35+ decorative shapes |
| **Typography** | 13 styles; fixed scale | 15 styles (5 roles × 3 sizes); brand/plain typefaces |
| **Elevation** | Shadow-based (24 levels) | Tonal + shadow (6 levels); surface tint preferred |
| **Components** | Rigid layouts; fixed states | Adaptive; more variants; expressive interactions |
| **Navigation** | Bottom nav + drawer | Bottom bar + rail + drawer (adaptive by screen) |
| **Theming** | Limited; primary/secondary override | Deep customization; design tokens throughout |
| **Accessibility** | Manual compliance required | Natively built into tokens, components, and color |
| **Motion** | Duration + easing (independent) | Physics-based; matched easing/duration pairs |
| **Personalization** | None | Dynamic color from wallpaper; user customization |
| **Surface** | `surface` + opacity overlay | `surfaceContainer` hierarchy (Lowest → Highest) |
| **Default framework** | Android < 12, Flutter < 3.16 | Android 12+, Flutter 3.16+ |

---

## Practical Application Guide (实践应用指南)

### When to Choose M3 (何时选择 M3)

- Building for Android ecosystem (primary target)
- Cross-platform apps via Flutter
- Apps requiring strong personalization and dynamic theming
- Products that benefit from Google's design language and ecosystem
- Projects where expressive, emotion-driven design supports the brand

### Implementation Checklist (实施清单)

1. **Define brand colors** — Choose a seed color; use Material Theme Builder to generate schemes
2. **Set up design tokens** — Implement color, type, shape, and elevation tokens in your framework
3. **Select typography** — Choose brand and plain typefaces; customize type scale if needed
4. **Configure shape** — Set corner radius scale to match brand personality
5. **Implement responsive layout** — Use window size classes and canonical layouts
6. **Build component library** — Use official M3 components; customize via tokens
7. **Add motion** — Apply transition tokens; use matched easing/duration pairs
8. **Test accessibility** — Verify contrast ratios, touch targets, keyboard nav, screen readers
9. **Enable dynamic color** — Opt in to wallpaper-based theming (Android) or content-based theming
10. **Test adaptive layouts** — Verify behavior across compact, medium, expanded, large screens

### Design Token Naming Conventions (令牌命名规范)

```
Reference:   --md-ref-palette-primary40
             --md-ref-typeface-brand
System:      --md-sys-color-primary
             --md-sys-typescale-body-medium-size
             --md-sys-shape-corner-medium
             --md-sys-elevation-level3
Component:   --md-filled-button-container-color
             --md-outlined-text-field-container-shape
```

### Common Patterns (常见模式)

| Pattern | Implementation |
|---------|----------------|
| **Dark mode** | Swap light/dark color scheme; surface containers auto-adapt |
| **Brand theming** | Override seed color → entire scheme regenerates |
| **Density** | Reduce padding/spacing for data-dense UIs (e.g., tables) |
| **Navigation** | Use NavigationBar < 600dp, Rail 600–1200dp, Drawer > 1200dp |
| **Error handling** | Use error color roles + errorContainer for validation |
| **Loading** | Progress indicator for known duration; loading indicator for short waits |

---

## Cross-References (交叉参考)

### Comparison with Apple HIG (与 Apple HIG 比较)

| Aspect | Material Design 3 | Apple HIG |
|--------|-------------------|-----------|
| Philosophy | Expressive, personalized | Clarity, deference, depth |
| Color | Dynamic, algorithmic | System colors, vibrancy |
| Typography | 5 roles × 3 sizes (Roboto) | Dynamic Type (SF Pro) |
| Shape | Rounded corners, 35+ shapes | Continuous corners (squircle) |
| Navigation | Bottom bar / rail / drawer | Tab bar / sidebar |
| Motion | Spring physics, shape morph | Spring animations, fluid gestures |
| Elevation | Tonal + shadow | Materials (blur, vibrancy) |
| Personalization | Dynamic color from wallpaper | Accent color selection |
| Platform | Android-first, cross-platform | Apple ecosystem only |

### Connections to Ant Design (与 Ant Design 联系)

- Both use **design token** systems for systematic theming
- Ant Design's token hierarchy (seed → map → alias) mirrors M3's (ref → sys → comp)
- Both support **dynamic theming** and dark mode via token swapping
- Ant Design is enterprise-focused; M3 is consumer-focused
- Ant Design provides more data-dense components (Tables, TreeSelect, Transfer)

### Connections to Design Theory Books (与设计理论书籍联系)

| Book / Author | Connection to M3 |
|---------------|------------------|
| **Don Norman — The Design of Everyday Things** | M3's state layers and interaction feedback embody Norman's "visibility of system status" and "feedback" principles. Affordances in buttons, switches, and sliders follow Norman's mental model theory. |
| **Steve Krug — Don't Make Me Think** | M3's canonical layouts, clear navigation hierarchy, and state indicators reduce cognitive load. The adaptive layout system ensures "obvious" is always the priority. |
| **Alan Cooper — About Face** | M3's persona-driven approach (Material You personalization) aligns with Cooper's goal-directed design. Interaction states map to Cooper's concept of visual feedback for every action. |
| **Jesse James Garrett — Elements of UX** | M3 maps to Garrett's five planes: Strategy (personalization), Scope (component library), Structure (navigation patterns), Skeleton (layout/grid), Surface (color/type/shape tokens). |
| **Susan Weinschenk — 100 Things Every Designer Should Know** | M3's touch target sizes (48dp), color contrast requirements, and progressive disclosure in navigation align with cognitive psychology principles Weinschenk documents. |

---

## Resources (资源)

| Resource | URL |
|----------|-----|
| Official M3 Site | m3.material.io |
| Material Theme Builder | material-foundation.github.io/material-theme-builder |
| Material Color Utilities | github.com/material-foundation/material-color-utilities |
| Material Web Components | material-web.dev |
| Figma M3 Design Kit | figma.com/community/file/1035203688168086460 |
| Android M3 Guide | developer.android.com/develop/ui/compose/designsystems/material3 |
| Flutter M3 Guide | docs.flutter.dev/release/breaking-changes/material-3-migration |
| M3 Expressive Blog | m3.material.io/blog/building-with-m3-expressive |
| Material Icons | fonts.google.com/icons |
| Google Design | design.google |
