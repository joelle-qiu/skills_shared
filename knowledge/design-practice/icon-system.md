# Icon System Design Best Practices
# 图标系统设计最佳实践

## Metadata / 元数据

| Field | Value |
|-------|-------|
| **Category** | Design Practice — Iconography (设计实践 — 图标学) |
| **Study Date** | 2026-02-18 |
| **Sources** | NN/g, IBM Design Language, GitHub Primer/Octicons, Adobe Spectrum, Google Material, Apple HIG, designsystems.com, Phosphor, Lucide, Heroicons |
| **Difficulty** | Intermediate to Advanced (中级到高级) |

---

## 1. Core Philosophy: Icons as Visual Language
## 1. 核心理念：图标作为视觉语言

### 1.1 What Icons Are / 图标的本质

Icons are **visual metaphors** (视觉隐喻) — compact, symbolic representations of objects, actions, or
ideas. They function as a **parallel language** alongside text, enabling faster scanning, cross-lingual
communication, and space-efficient interfaces.

> "A word is worth a thousand pictures." — Bruce Tognazzini
> 文字标签与图标同样重要，甚至更重要。图标的含义依赖于用户的先前经验。

### 1.2 When Icons Add Value / 图标何时有价值

Icons provide value when they:
- **Accelerate recognition** (加速识别): Well-known icons (home, search, print) are recognized at a glance
- **Save space** (节省空间): Toolbars, mobile navbars, and dense UIs benefit from compact symbols
- **Support internationalization** (支持国际化): Icons transcend language barriers (if culturally neutral)
- **Reinforce brand** (强化品牌): Consistent icon style builds product family identity
- **Create good touch targets** (创建触摸目标): Icons are naturally sized for finger interaction

### 1.3 When Icons Add Noise / 图标何时增加噪音

Icons become harmful when they:
- **Are ambiguous** (含义模糊): If the user has to guess what the icon means, it fails
- **Lack labels** (缺少标签): Unlabeled icons force users to rely on memory, not recognition
- **Are decorative clutter** (装饰性杂乱): Icons placed just to "fill space" add cognitive load
- **Mix styles** (混合风格): Inconsistent stroke, fill, and style breaks visual coherence
- **Override conventions** (违反惯例): Using a clock icon for "history" instead of navigation confuses users

### 1.4 The 5-Second Rule / 5秒规则

> If it takes more than 5 seconds to think of an appropriate icon for a concept, an icon probably
> cannot effectively communicate that meaning. Use text instead. — NN/g
>
> 如果你需要超过5秒才能想到一个合适的图标，那说明图标无法有效传达该含义。请用文字。

---

## 2. Icon Need Decision Framework
## 2. 图标需求决策框架

Use this decision tree (决策树) before adding any icon:

```
Is the concept universally recognizable as an icon?
├── YES → Icon alone MAY work (但仍建议加标签)
│         Examples: Search (🔍), Home (🏠), Close (✕)
│
└── NO → Does the UI have space constraints?
    ├── YES → Icon replaces text (toolbar, mobile nav)
    │         MUST use tooltip or accessible label
    │
    └── NO → Would an icon aid comprehension?
        ├── YES → Use icon + text combo (最佳组合)
        │         Label provides clarity; icon provides scannability
        │
        └── NO → Text is sufficient (纯文字即可)
                  Don't add an icon just because you can
```

### Decision Categories / 决策分类

| Scenario | Recommendation | Example |
|----------|---------------|---------|
| **Text sufficient** (文字足够) | No icon needed | Long-form settings, legal text |
| **Space constrained** (空间受限) | Icon replaces text | Toolbar actions, mobile tab bar |
| **Aid comprehension** (辅助理解) | Icon + text combo | Navigation menu, feature cards |
| **Decorative** (装饰性) | Use sparingly | Section headers, empty states |

### Icon + Text is Almost Always Best / 图标+文字几乎总是最优

Research from NN/g consistently shows that **icon + text labels** outperform either alone:
- Text labels clarify meaning that icons alone cannot convey (文字标签消除歧义)
- Labels should be **visible at all times**, not hidden behind hover (标签应始终可见)
- Don't rely on tooltips as the primary labeling mechanism (不要依赖工具提示作为主要标签)

---

## 3. Icon Style Selection
## 3. 图标风格选择

### 3.1 Line / Outlined Icons (线性/描边图标)

**Appearance**: Thin, unfilled shapes defined by strokes
**外观**: 纤细、无填充、由线条轮廓定义的形状

**Best for** (最适合):
- Modern, minimalist interfaces (现代极简界面)
- Desktop applications with sufficient space (桌面应用)
- Design systems emphasizing elegance and lightness (优雅轻盈的设计系统)
- Default/unselected states (默认/未选中状态)

**Characteristics** (特征):
- Support variable line weights for consistency
- Allow fine details within shapes (允许细节表达)
- Appear lighter; may lose clarity below 10px (过小时不清晰)
- Spacing between strokes should not be thinner than stroke weight (线间距不小于线宽)

**Tone match** (风格匹配): Professional, clean, tech-forward, editorial

### 3.2 Filled / Solid Icons (填充/实心图标)

**Appearance**: Bold, filled silhouettes with high contrast
**外观**: 粗体、填充轮廓、高对比度

**Best for** (最适合):
- Mobile interfaces where contrast matters (移动界面)
- Selected/active states (选中/激活状态)
- Dense dashboards and data-heavy layouts (密集仪表板)
- Small sizes where line icons lose clarity (小尺寸使用)

**Characteristics** (特征):
- Higher recognizability than line icons (识别度更高)
- Work like shadows — simplified forms, not inverted line icons
- Easier to spot at smaller sizes due to solid mass (小尺寸更易辨认)

**Tone match** (风格匹配): Bold, confident, mobile-first, utilitarian

### 3.3 Duotone Icons (双色图标)

**Appearance**: Two layers with different opacities or colors
**外观**: 双层结构，一层主色一层辅助色（通常40%不透明度）

**Best for** (最适合):
- Brand expression and marketing (品牌表达和市场营销)
- Adding visual richness without full illustration (增加视觉丰富度)
- Modern interfaces that want depth beyond flat design (追求层次感的现代界面)
- Light and dark mode compatible designs (兼容亮色和暗色模式)

**Characteristics** (特征):
- Primary layer at 100%, secondary at ~40% opacity (主层100%，辅层~40%)
- Layer opacity can be customized or swapped (图层透明度可定制)
- Works on both light and dark backgrounds (亮暗背景皆适用)
- More visually complex — use consistently or not at all (视觉更复杂，要么统一使用要么不用)

**Tone match** (风格匹配): Modern, playful, branded, illustrative

### 3.4 Style-to-Project Tone Matrix / 风格与项目调性匹配

| Project Tone | Recommended Style | Reasoning |
|-------------|------------------|-----------|
| **Minimal** (极简) | Line/Outlined | Clean, uncluttered, emphasizes content |
| **Playful** (活泼) | Duotone or Rounded Filled | Adds personality, warmth, visual interest |
| **Corporate** (企业级) | Line with consistent weight | Professional, serious, trustworthy |
| **Tech/Developer** (技术/开发者) | Line (monoline) | Precise, systematic, code-friendly |
| **Consumer Mobile** (消费者移动端) | Filled for nav, Line for content | Fills aid thumb navigation; lines keep content light |
| **Creative/Design** (创意/设计) | Duotone or custom multi-weight | Expressive, brand-forward, distinctive |

### 3.5 Key Rule: Never Mix Styles / 关键规则：绝不混合风格

> Nothing looks more unprofessional than two icons side by side where one is filled and the other
> is stroked. — Bonnie Kate Wolf, designsystems.com
>
> 同一界面中混合线性和填充风格看起来非常不专业。

Exception: Using filled variants for **selected states** alongside outlined variants for **default states**
is an accepted pattern (例外：用填充表示"已选中"，线性表示"未选中"是公认的模式).

---

## 4. Icon Grid and Sizing System
## 4. 图标网格与尺寸系统

### 4.1 The Pixel Grid / 像素网格

The pixel grid is the fundamental alignment system. All icon elements should snap to pixel
boundaries (所有图标元素应对齐像素边界):

- **Straight lines**: Must align to pixel grid for crisp rendering (直线必须对齐像素网格)
- **Curves and diagonals**: Position anchor points on-pixel where possible (曲线和对角线的锚点尽量落在像素上)
- **Off-pixel elements**: Result in blurry, anti-aliased rendering (偏离像素的元素会导致模糊渲染)

### 4.2 Icon Grid (Design Grid) / 图标设计网格

The icon design grid lives inside the pixel grid and defines the drawing area:

```
┌─────────────────────────┐
│  padding (留白)          │
│  ┌───────────────────┐  │
│  │                   │  │
│  │   Drawing Area    │  │
│  │   (绘制区域)       │  │
│  │                   │  │
│  └───────────────────┘  │
│                         │
└─────────────────────────┘
```

**Padding**: Typically equal to stroke weight or double for 1px stroke (通常等于线宽，或1px线宽时为2倍)
- IBM: 2px padding on 32×32 grid
- GitHub Octicons: Padding built into 16×16 and 24×24 grids
- Font Awesome: Inherent padding in 16×16 grid

### 4.3 Keyline Shapes / 关键线形状

Keyline shapes ensure **optical volume** consistency (关键线形状确保视觉体积一致性).
Different shapes occupy different amounts of visual space at the same dimensions:

| Shape | Grid Coverage | Notes |
|-------|--------------|-------|
| **Circle** (圆形) | Extends to grid edges | Appears smaller than square at same size |
| **Square** (正方形) | Slightly inset from edges | Reference baseline for visual weight |
| **Horizontal Rectangle** (横向矩形) | Full width, reduced height | For landscape-oriented metaphors |
| **Vertical Rectangle** (纵向矩形) | Full height, reduced width | For portrait-oriented metaphors |

### 4.4 Optical Sizing Adjustments / 视觉尺寸校正

**Why circles appear smaller than squares** (为什么圆形看起来比正方形小):

A circle inscribed in a square only fills ~78.5% of the area (πr²/4r²). The human eye perceives
overall mass, not mathematical dimensions. To compensate:

- **Circles and triangles** should extend slightly beyond the keyline (圆形和三角形应略微超出关键线)
- **Complex shapes** may need manual optical centering (复杂形状可能需要手动视觉居中)
- The **dominant object** should be centered both vertically and horizontally (主要对象应在视觉上居中)

### 4.5 Standard Icon Sizes / 标准图标尺寸

| Size (px) | Common Use Case | Notes |
|-----------|----------------|-------|
| **12** | Micro indicators, status dots | Very limited detail; GitHub uses sparingly |
| **16** | Inline text icons, table actions | Minimum for readable line icons |
| **20** | Action buttons, form elements | Common in compact UIs |
| **24** | Navigation, primary actions | Most common base size (最常用的基础尺寸) |
| **32** | Prominent actions, card headers | IBM's base grid size |
| **48** | Feature highlights, onboarding | Allows moderate detail |
| **64** | Marketing, empty states | Requires added complexity |
| **80-120** | Illustrations, hero sections | Essentially spot illustrations |

### 4.6 Size-to-Context Mapping / 尺寸与上下文映射

| Context | Recommended Size | Reasoning |
|---------|-----------------|-----------|
| **Inline with text** (内联文字) | 16px | Matches x-height of body text |
| **Navigation bar** (导航栏) | 24px | Standard nav icon size |
| **Action button** (操作按钮) | 20-24px | Balanced visibility and tap target |
| **Toolbar** (工具栏) | 20px | Dense layout needs compact icons |
| **Tab bar (mobile)** (移动标签栏) | 24-28px | Clear at thumb distance |
| **Card / Feature** (卡片/功能) | 32-48px | Visual anchor for content blocks |
| **Empty state** (空状态) | 64-120px | Emotional impact, illustration-like |
| **Marketing / Hero** (营销/主视觉) | 80-120px | Brand expression, add detail at size |

### 4.7 Touch Target Minimums / 触摸目标最小尺寸

The icon's visual size is NOT the touch target — the touchable area must be larger:

| Platform | Minimum Touch Target | Source |
|----------|---------------------|--------|
| **iOS** | 44 × 44 pt | Apple HIG |
| **Android** | 48 × 48 dp | Material Design |
| **Web (WCAG)** | 44 × 44 CSS px | WCAG 2.5.5 (AAA), 24×24 minimum (AA) |

A 24px icon inside a 48dp touch target has 12dp of invisible padding on each side
(24px的图标在48dp的触摸目标中，每侧有12dp的不可见内边距).

---

## 5. Visual Consistency Rules
## 5. 视觉一致性规则

### 5.1 Uniform Stroke Width / 统一线宽

All icons in a set must share the same stroke width (同一套图标必须使用相同的线宽):

| Grid Size | Recommended Stroke | Detail Stroke | Source |
|-----------|-------------------|---------------|--------|
| 16×16 | 1.5px | — | GitHub Octicons |
| 16×16 | 2px (foundation), 1px (detail) | 1px | Firefox Photon |
| 24×24 | 1.5px | — | GitHub Octicons |
| 24×24 | 2px | — | Lucide |
| 24×24 | 3px (foundation), 2px (detail) | 2px | Firefox iOS |
| 32×32 | 2px | — | IBM Carbon |

**Rule**: No icon should appear heavier or lighter than another. A single icon should never
contain mixed stroke weights (没有图标应该比其他图标看起来更重或更轻).

### 5.2 Consistent Corner Radius / 一致的圆角半径

| System | Corner Radius | Notes |
|--------|--------------|-------|
| GitHub Octicons | 1px | Exceptions for recognizability |
| IBM Carbon | 2px | Can increase by multiples of 2 |
| Firefox Photon | 1px inner, 3px outer | Concentric corners: outer > inner |

**Concentric corner rule** (同心圆角规则): When two rounded corners run parallel, the outer
corner should have a larger radius than the inner corner to maintain visual harmony.

### 5.3 Consistent Visual Weight / 一致的视觉重量

Visual weight (视觉重量) is the perceived "heaviness" of an icon. Maintain consistency by:

- Using the same stroke width across all icons (统一线宽)
- Aligning to keyline shapes for proportional mass (对齐关键线形状)
- Testing icons side-by-side at actual usage size (在实际使用尺寸下并排测试)
- Avoiding overly complex icons next to simple ones (避免复杂图标与简单图标并列)

### 5.4 No Mixing Line and Fill Styles / 不混合线性和填充风格

Within a single context (toolbar, navigation, or feature set), all icons must use the same style.
(在同一上下文中，所有图标必须使用相同的风格)

**Acceptable exception** (可接受的例外):
- Line → Fill transition for selected/active states (线性→填充过渡表示选中/激活)
- This is an intentional state indicator, not style inconsistency (这是有意的状态指示)

### 5.5 Uniform Spacing / 统一间距

| Spacing Type | Recommended Value | Notes |
|-------------|------------------|-------|
| **Icon-to-text** (图标与文字间距) | 4px or 8px | Follow your 4px/8px grid |
| **Icon-to-icon** (图标与图标间距) | 8px minimum | Prevents visual crowding |
| **Icon-to-edge** (图标与边缘间距) | Follow container padding | Consistent with layout grid |
| **Internal gaps** (内部间隙) | 1px (overlapping shapes) | GitHub Octicons standard |
| **Modifier gaps** (修饰元素间隙) | 1.5px | Space around badges, arrows |

### 5.6 Color Consistency / 颜色一致性

- **Product icons**: Use single color (monochrome), typically matching text color (产品图标使用单色)
- **Functional areas**: Icons within the same section share the same color (同功能区域颜色一致)
- **State colors**: Use consistent colors for states — e.g., red for destructive, green for success (状态颜色一致)
- **Never use color as the only differentiator** (永远不要仅依靠颜色区分含义) — violates WCAG

### 5.7 Caps and Joins / 端帽和连接

| Element | Recommendation | Source |
|---------|---------------|--------|
| **End caps** (端帽) | Round caps or square caps — pick one, be consistent | GitHub, IBM |
| **Line joins** (线连接) | Round joins for friendly feel; mitered for precise feel | Firefox Photon |
| **Arrowheads** (箭头) | Line arrowheads preferred; filled when space is tight | GitHub Octicons |

### 5.8 Perspective / 透视

- **Default**: 2D flat perspective (默认使用2D平面透视)
- **Exception**: Use depth only when it improves recognizability (仅当深度提高可识别性时使用)
- **Never**: Mix 2D and 3D icons in the same set (永远不要混合2D和3D)
- IBM: "Avoid dimensional or perspective-based representations. Use straight-on or profile views."

### 5.9 Angles / 角度

- Prefer **45° angles** for clean anti-aliasing (优先使用45°角以获得干净的抗锯齿)
- Use **15° increments** for other angles (其他角度使用15°增量)
- Consistent angles across the icon set create harmony (统一的角度创造和谐感)

---

## 6. Semantic Accuracy
## 6. 语义准确性

### 6.1 Universal Icon Meanings / 通用图标含义

Only a handful of icons achieve near-universal recognition (只有少数图标实现了近乎普遍的认知):

| Icon | Meaning | Confidence Level |
|------|---------|-----------------|
| 🏠 **House** | Home / Homepage | ★★★★★ Very High |
| 🔍 **Magnifying Glass** | Search | ★★★★★ Very High |
| 🖨️ **Printer** | Print | ★★★★★ Very High |
| ⚙️ **Gear / Cog** | Settings / Preferences | ★★★★☆ High |
| 🔔 **Bell** | Notifications | ★★★★☆ High |
| 🗑️ **Trash Can** | Delete / Remove | ★★★★☆ High |
| ✏️ **Pencil** | Edit | ★★★★☆ High |
| ➕ **Plus** | Add / Create / New | ★★★★☆ High |
| ✕ **X / Cross** | Close / Dismiss | ★★★★☆ High |
| ✉️ **Envelope** | Email / Message | ★★★★☆ High |
| ☰ **Hamburger** (3 lines) | Menu / Navigation | ★★★☆☆ Moderate |
| ↩️ **Curved Arrow** | Undo / Reply | ★★★☆☆ Moderate |

### 6.2 Commonly Misused Icons / 常见误用图标

| Icon | Assumed Meaning | Actual Usage Varies | Risk |
|------|----------------|--------------------|----|
| ❤️ **Heart** | Love / Like | Also: Health, Favorites, Wishlist | Medium — not equivalent to "health" in all contexts (不等同于"健康") |
| ⭐ **Star** | Favorite / Rating | Also: Important, Premium, Featured | Medium — "importance" meaning is culture-specific |
| ⚡ **Lightning** | Speed / Power | Also: Flash, Energy, Danger, New | High — semantically ambiguous (语义模糊) |
| 🔗 **Chain Link** | Link / URL | Also: Connection, Attachment | Low-Medium |
| 📌 **Pin** | Pin / Save | Also: Location, Attachment | Medium |
| 🏷️ **Tag** | Label / Category | Also: Sale, Discount, Price | Medium |

### 6.3 Cultural Considerations / 文化因素

Icons can carry different meanings across cultures (图标在不同文化中可能有不同含义):

- **Mailbox**: Varies dramatically by country → use **envelope** instead (邮箱外观各国不同，用信封代替)
- **Hand gestures**: Thumbs up is offensive in some Middle Eastern cultures (竖起大拇指在某些中东文化中是冒犯性的)
- **Color associations**: Red means danger in the West but luck/prosperity in China (红色在西方表示危险，在中国表示吉祥)
- **Religious symbols**: Cross, star, crescent can be exclusionary (宗教符号可能造成排斥感)
- **Animal symbols**: Owl means wisdom in the West but bad luck in some Asian cultures (猫头鹰在西方代表智慧，在某些亚洲文化中代表厄运)
- **Currency**: Draw currency symbols manually rather than using a typeface (手绘货币符号而非使用字体)

### 6.4 When to Use Labels Alongside Icons / 何时在图标旁使用标签

**Always use labels when** (总是使用标签，当):
- The icon is not among the universally recognized few (图标不属于少数通用图标)
- The icon has multiple possible interpretations (图标有多种可能的解释)
- The interface is used by first-time or infrequent users (界面面向新手或不频繁用户)
- The icon is used for navigation (图标用于导航)
- Error cost is high (错误操作代价高)

**Labels may be omitted when** (可以省略标签，当):
- Icon is universally recognized (search, home, close) (图标是通用认知的)
- Space is severely constrained AND tooltip/aria-label is provided (空间极度受限且提供了提示)
- User is an expert with high frequency usage (用户是高频专家用户)
- Icon is redundant to adjacent text (图标与相邻文字信息冗余)

### 6.5 Recognition vs Recall / 识别 vs 回忆

This distinction comes from usability heuristics (这一区分来自可用性启发式):

- **Recognition** (识别): User sees the icon and immediately knows what it does — low cognitive effort
- **Recall** (回忆): User must remember what the icon means from previous experience — high cognitive effort

**Design for recognition, not recall** (为识别而设计，而非回忆):
- Use icons that look like the objects they represent (使用看起来像其所代表对象的图标)
- Provide text labels to trigger recognition (提供文字标签触发识别)
- Test: Can users correctly identify the icon's meaning without prior explanation?
  (测试：用户能否在没有事先说明的情况下正确识别图标含义？)

---

## 7. Icon Libraries Comparison
## 7. 图标库对比

### 7.1 Phosphor Icons

| Attribute | Details |
|-----------|---------|
| **Icon Count** | 6,000+ icons (6000+图标) |
| **Styles** | 6 weights: Thin, Light, Regular, Bold, Fill, Duotone (6种权重) |
| **License** | MIT |
| **Framework Support** | React, Vue, Svelte, Elm, Flutter, Web Components |
| **Format** | SVG, Web Font, Icon Font |
| **Customization** | Size, color, weight, mirroring per icon (每个图标可自定义) |
| **Best For** | Design systems needing multiple weight variants; projects requiring duotone; maximum flexibility (需要多种权重变体的设计系统) |
| **Strengths** | Largest open-source set with style variants; consistent design language across all weights |
| **Weaknesses** | Large bundle if not tree-shaken; less opinionated style may need brand customization |

### 7.2 Lucide Icons (Feather Fork)

| Attribute | Details |
|-----------|---------|
| **Icon Count** | 1,500+ icons (1500+图标) |
| **Styles** | Outline only (1.5-2px stroke) (仅描边) |
| **License** | ISC (similar to MIT) |
| **Framework Support** | React, Vue, Svelte, Angular, Preact, Solid |
| **Format** | SVG, tree-shakable packages |
| **Customization** | Size, color, stroke width (尺寸、颜色、线宽) |
| **Best For** | Modern UIs, dashboards, marketing sites; projects that want a clean, consistent line style (现代UI、仪表板、营销网站) |
| **Strengths** | Active community; regular updates; clean aesthetic; excellent tree-shaking |
| **Weaknesses** | Outline-only — no fill or duotone variants; smaller set than Phosphor |

### 7.3 Heroicons (by Tailwind Labs)

| Attribute | Details |
|-----------|---------|
| **Icon Count** | 300+ icons (300+图标) |
| **Styles** | Outline (24px), Solid (24px), Mini (20px) (三种变体) |
| **License** | MIT |
| **Framework Support** | React, Vue (official); community packages for others |
| **Format** | SVG, JSX components |
| **Customization** | Size, color via Tailwind classes (通过Tailwind类定制) |
| **Best For** | Tailwind CSS projects; SaaS apps; admin panels (Tailwind项目、SaaS应用) |
| **Strengths** | Designed by Tailwind team; perfect Tailwind integration; curated quality |
| **Weaknesses** | Smallest set — may need supplementing; tightly coupled with Tailwind ecosystem |

### 7.4 Material Symbols (Google)

| Attribute | Details |
|-----------|---------|
| **Icon Count** | 2,500+ icons (2500+图标) |
| **Styles** | Outlined, Rounded, Sharp (三种风格) |
| **License** | Apache 2.0 |
| **Framework Support** | Web (variable font), Android, iOS; Flutter (planned) |
| **Format** | Variable font, SVG, PNG |
| **Customization** | 4 variable axes: Fill (0-1), Weight (100-700), Grade (-25 to 200), Optical Size (20-48dp) (4个可变轴) |
| **Best For** | Material Design apps; projects needing fine-grained weight control; cross-platform consistency (Material Design应用、需要精细权重控制的项目) |
| **Strengths** | Variable font axes enable infinite customization; optical sizing auto-adjusts stroke at different sizes; massive ecosystem |
| **Weaknesses** | Variable font file is large; Material aesthetic may not fit all brands |

### 7.5 SF Symbols (Apple)

| Attribute | Details |
|-----------|---------|
| **Icon Count** | 6,900+ symbols (6900+符号) |
| **Styles** | 9 weights × 3 scales; 4 rendering modes (Monochrome, Hierarchical, Palette, Multicolor) |
| **License** | Free for Apple platforms only (仅限Apple平台免费使用) |
| **Framework Support** | SwiftUI, UIKit, AppKit |
| **Format** | Native system symbols |
| **Customization** | Weight, scale, rendering mode, Draw animations (SF Symbols 7) |
| **Best For** | Apple ecosystem apps (iOS, macOS, watchOS, tvOS, visionOS) (Apple生态应用) |
| **Strengths** | Tightest OS integration; automatically adapts to Dynamic Type; built-in animations; variable color for progress; localized variants for 12+ writing systems |
| **Weaknesses** | Apple-only; cannot be used outside Apple platforms; requires SF Symbols app for custom symbols |

### 7.6 Selection Criteria Table / 选择标准表

| Criteria | Phosphor | Lucide | Heroicons | Material | SF Symbols |
|----------|----------|--------|-----------|----------|------------|
| **Icon count** | ★★★★★ | ★★★☆☆ | ★★☆☆☆ | ★★★★☆ | ★★★★★ |
| **Style variants** | ★★★★★ | ★★☆☆☆ | ★★★☆☆ | ★★★★★ | ★★★★★ |
| **Bundle size** | ★★★☆☆ | ★★★★★ | ★★★★★ | ★★★☆☆ | N/A |
| **Customization** | ★★★★☆ | ★★★☆☆ | ★★★☆☆ | ★★★★★ | ★★★★★ |
| **Cross-platform** | ★★★★★ | ★★★★★ | ★★★★☆ | ★★★★☆ | ★☆☆☆☆ |
| **Community** | ★★★★☆ | ★★★★★ | ★★★★☆ | ★★★★★ | ★★★☆☆ |
| **Tailwind fit** | ★★★☆☆ | ★★★★☆ | ★★★★★ | ★★★☆☆ | ★☆☆☆☆ |
| **Design system** | ★★★★★ | ★★★★☆ | ★★★☆☆ | ★★★★★ | ★★★★★ |

### 7.7 Decision Guide / 决策指南

```
What is your primary platform?
├── Apple only → SF Symbols (无需犹豫)
├── Android / Material Design → Material Symbols
├── Tailwind CSS project → Heroicons (+ Lucide for gaps)
├── Cross-platform web app → Phosphor (most flexible) or Lucide (most minimal)
└── Design system with weight variants → Phosphor
```

---

## 8. Animated Icons and Micro-interactions
## 8. 动画图标与微交互

### 8.1 When to Animate Icons / 何时为图标添加动画

Animated icons should serve clear purposes — never animate for decoration alone
(动画图标应有明确目的，绝不仅为装饰而动画):

| Purpose | Example | Timing |
|---------|---------|--------|
| **Visual feedback** (视觉反馈) | Button press confirmation, toggle state | 200-300ms |
| **State transition** (状态过渡) | Loading → Success → Error | 300-500ms |
| **Attention** (引导注意力) | New notification badge pulse | 500ms, then stop |
| **Onboarding** (引导使用) | First-time feature highlight | 400-600ms |
| **Delight** (愉悦感) | Success checkmark draw-on | 400-500ms |

### 8.2 Loading States / 加载状态

| Wait Duration | Approach | Notes |
|--------------|----------|-------|
| **< 1 second** | No loading indicator | Indicator would be more distracting than waiting (指示器比等待更分散注意力) |
| **1-3 seconds** | Indeterminate spinner or skeleton | Simple, continuous animation (简单持续动画) |
| **3+ seconds** | Determinate progress bar/ring | Show percentage or step progress (显示百分比或步骤进度) |

### 8.3 Success / Error Transitions / 成功/错误过渡

- **Success**: Morphing transition (e.g., loading spinner → checkmark) — 300-400ms
  (成功：变形过渡，如加载旋转→勾选标记)
- **Error**: Shake animation or morph to X — 200-300ms with color change to red
  (错误：抖动动画或变形为X，200-300ms，颜色变红)
- **Warning**: Subtle pulse or color shift — 400ms
  (警告：轻微脉冲或颜色变化)

### 8.4 Hover Effects / 悬停效果

- Keep hover animations **subtle**: slight scale (1.05-1.1x), color shift, or stroke weight change
  (悬停动画保持微妙：轻微缩放、颜色变化或线宽变化)
- Duration: 150-200ms ease transition (持续时间：150-200ms缓动过渡)
- Don't animate on hover if the icon is purely informational (信息性图标不需要悬停动画)
- Filled icon can appear on hover over an outlined icon to signal interactivity
  (线性图标悬停时可显示填充版本以表示可交互)

### 8.5 Animation Performance / 动画性能

- Prefer **CSS transitions and SVG animations** over JavaScript-driven animation
  (优先使用CSS过渡和SVG动画，而非JavaScript驱动)
- Use `transform` and `opacity` for GPU-accelerated properties
  (使用transform和opacity以利用GPU加速)
- Support `prefers-reduced-motion` media query for accessibility
  (支持prefers-reduced-motion媒体查询以确保可访问性)
- Test on low-power devices to ensure smooth performance (在低性能设备上测试)

### 8.6 SF Symbols Animation (Apple) / SF Symbols动画

SF Symbols 7 introduces advanced animation presets:
- **Draw On / Draw Off**: Handwriting-inspired symbol drawing (手写风格符号绘制)
- **Playback modes**: Whole Symbol, By Layer, Individually (整体、按层、逐一)
- **Variable Draw**: Progress indicators with layer-level control (层级进度指示)
- **Magic Replace**: Smooth transitions between related symbols (相关符号间平滑过渡)

---

## 9. Accessibility
## 9. 可访问性

### 9.1 Decorative vs Informational Icons / 装饰性 vs 信息性图标

The first decision is whether an icon is **decorative** or **informational**
(首先决定图标是装饰性的还是信息性的):

| Type | Definition | Accessibility Treatment |
|------|-----------|------------------------|
| **Decorative** (装饰性) | Adds visual interest but no unique information | Hide from screen readers (对屏幕阅读器隐藏) |
| **Informational** (信息性) | Conveys meaning or indicates functionality | Provide text alternative (提供文字替代) |

### 9.2 Implementation Patterns / 实现模式

**Decorative icon (装饰性图标):**

```html
<!-- img element -->
<img src="star.svg" alt="" />

<!-- SVG element -->
<svg aria-hidden="true" focusable="false">...</svg>

<!-- Icon font -->
<span class="icon-star" aria-hidden="true"></span>
```

**Informational icon — standalone (独立信息性图标):**

```html
<!-- SVG with title -->
<svg role="img" aria-labelledby="search-title">
  <title id="search-title">Search</title>
  ...
</svg>

<!-- Icon button -->
<button aria-label="Delete item">
  <svg aria-hidden="true">...</svg>
</button>
```

**Informational icon — with visible text (带可见文字的信息性图标):**

```html
<!-- Icon is redundant to text — hide it -->
<a href="/settings">
  <svg aria-hidden="true">...</svg>
  Settings
</a>
```

### 9.3 Key Accessibility Rules / 关键可访问性规则

1. **Alt text describes function, not appearance** (替代文字描述功能而非外观):
   - Good: `aria-label="Search"` (好)
   - Bad: `aria-label="Magnifying glass"` (差)

2. **Touch targets meet minimum sizes** (触摸目标满足最小尺寸):
   - iOS: 44×44 pt / Android: 48×48 dp / WCAG AAA: 44×44 CSS px
   - Small icons must have padding to expand the tappable area (小图标必须有内边距扩大可点击区域)

3. **Color is never the only indicator** (颜色不是唯一的指示方式):
   - A red "error" icon must also change shape or have text (红色"错误"图标还必须改变形状或有文字)
   - Don't rely on color alone to distinguish icon states (不要仅依靠颜色区分图标状态)

4. **Support reduced motion** (支持减少动画):
   ```css
   @media (prefers-reduced-motion: reduce) {
     .icon-animated { animation: none; }
   }
   ```

5. **Focus indicators for interactive icons** (交互式图标的焦点指示器):
   - Icon buttons must have visible focus rings for keyboard users
     (图标按钮必须为键盘用户提供可见的焦点环)
   - Don't remove outline; style it to match your design system

6. **Sufficient contrast** (足够的对比度):
   - Icons must meet WCAG 1.4.11 Non-text Contrast: 3:1 ratio minimum
     (图标必须满足WCAG非文本对比度：最低3:1比率)

---

## 10. Common Anti-patterns
## 10. 常见反模式

### 10.1 Anti-pattern Catalog / 反模式目录

| Anti-pattern | Problem | Fix |
|-------------|---------|-----|
| **Mixed icon styles** (混合图标风格) | Line icons next to filled icons look unplanned | Choose one style; use fill only for state indication (选择一种风格) |
| **Wrong semantics** (错误语义) | Clock icon for "navigation history" — no user understood it (NN/g case study) | Use conventional mappings; test with users (使用常规映射；用户测试) |
| **Over-decoration** (过度装饰) | Icons on every menu item, button, and label overwhelm users | Apply icons selectively where they add meaning (有选择地使用图标) |
| **Tiny touch targets** (过小的触摸目标) | 24px icon with no padding = missed taps on mobile | Ensure 44pt/48dp minimum touchable area (确保最小可触摸区域) |
| **Hidden labels** (隐藏标签) | Desktop icons without text labels, relying on hover tooltips | Make labels visible by default (标签默认可见) |
| **Inconsistent sizing** (不一致的尺寸) | Icons of varying sizes in the same toolbar or nav | Standardize to grid-based sizes (标准化到网格尺寸) |
| **Off-pixel rendering** (像素偏移渲染) | Icons appear blurry because elements don't align to pixel grid | Snap all points and strokes to pixel grid (对齐像素网格) |
| **Icon-only navigation** (仅图标导航) | Users cannot find features because there are no text clues | Add persistent text labels to all nav icons (为所有导航图标添加文字标签) |
| **Color-only meaning** (仅颜色表意) | Red vs green icons with no shape difference | Add shape differentiation (cross vs checkmark) (添加形状差异) |
| **Excessive animation** (过度动画) | Every icon bounces, spins, or pulses continuously | Animate only on interaction or state change (仅在交互或状态变化时动画) |
| **Cultural blindness** (文化盲区) | Using mailbox icon for email (varies by country) | Use culturally neutral symbols (envelope) (使用文化中性符号) |
| **Missing accessibility** (缺失可访问性) | No alt text, no aria-labels, no focus indicators | Audit all icons for WCAG compliance (审计所有图标的WCAG合规性) |

### 10.2 The "Icon Tax" / "图标税"

Every icon you add costs:
- **Design time**: Creating, reviewing, and maintaining the icon (设计时间)
- **Cognitive load**: Users must process one more visual element (认知负载)
- **Consistency burden**: Every icon must match the set's style rules (一致性负担)
- **Accessibility work**: Every icon needs proper ARIA treatment (可访问性工作)

> Ask: "Does removing this icon make the interface worse?" If the answer is no, remove it.
> 问自己："移除这个图标是否会让界面变差？"如果答案是否定的，就移除它。

---

## 11. Quick Reference Checklist
## 11. 快速参考清单

Use this checklist when reviewing your icon system (使用此清单审查你的图标系统):

### Foundation / 基础

- [ ] **Grid defined**: Base size established (16/24/32px) on 8px grid (网格已定义)
- [ ] **Keyline shapes**: Circle, square, rectangle references created (关键线形状已创建)
- [ ] **Pixel alignment**: All elements snap to pixel grid (像素对齐)
- [ ] **Padding**: Consistent internal padding defined (内边距一致)

### Style / 风格

- [ ] **Single style chosen**: Line, filled, or duotone — consistently applied (已选择单一风格)
- [ ] **Stroke width**: Uniform across all icons (线宽统一)
- [ ] **Corner radius**: Consistent rules with documented exceptions (圆角半径一致)
- [ ] **Caps and joins**: Round or square — consistent choice (端帽和连接一致)
- [ ] **Perspective**: 2D default with documented exceptions (2D默认)
- [ ] **Angles**: Using 45° or 15° increments (角度使用45°或15°增量)

### Semantics / 语义

- [ ] **Conventional mappings**: Universal icons used correctly (通用图标正确使用)
- [ ] **Ambiguity tested**: Icons tested with real users for recognition (图标已进行用户识别测试)
- [ ] **Labels present**: Text labels visible alongside non-universal icons (文字标签可见)
- [ ] **Cultural review**: Icons checked for cultural sensitivity (文化敏感性审查)

### Sizing / 尺寸

- [ ] **Size variants**: Icons designed for each needed size (multiple sizes if detail varies) (尺寸变体已设计)
- [ ] **Touch targets**: Meet platform minimums (44pt iOS, 48dp Android) (触摸目标满足最小值)
- [ ] **Context mapping**: Right size for right context (nav=24, inline=16, etc.) (上下文映射正确)

### Accessibility / 可访问性

- [ ] **Decorative icons**: Hidden with `aria-hidden="true"` (装饰性图标已隐藏)
- [ ] **Informational icons**: Have `aria-label` or `<title>` (信息性图标有替代文字)
- [ ] **Color independence**: Meaning not conveyed by color alone (不仅靠颜色传达含义)
- [ ] **Contrast ratio**: Meets 3:1 for non-text elements (WCAG 1.4.11) (对比度3:1)
- [ ] **Reduced motion**: `prefers-reduced-motion` respected (尊重减少动画偏好)
- [ ] **Focus indicators**: Interactive icons have visible focus rings (交互图标有焦点环)

### System / 系统

- [ ] **Naming convention**: Named by appearance, not concept (按外观命名)
- [ ] **Tagging**: Search tags added for discoverability (搜索标签已添加)
- [ ] **File format**: SVG for web/engineering, PNG for external partners (文件格式正确)
- [ ] **Single source of truth**: One master library, instances for usage (单一真实来源)
- [ ] **Documentation**: Guidelines documented for new icon creation (文档已编写)
- [ ] **Deprecation process**: Method for retiring outdated icons (废弃流程已建立)

---

## 12. Cross-references
## 12. 交叉引用

### Related Design Knowledge / 相关设计知识

| Topic | Connection to Icons |
|-------|-------------------|
| **Design Systems** (设计系统) | Icons are a core primitive of any design system — foundational alongside color, typography, and spacing. See design system foundations. |
| **Don Norman — Signifiers** (唐·诺曼——能指) | Icons function as **signifiers** (能指) — visible cues that indicate what actions are possible. A well-designed icon signals affordance; a poorly designed one provides false signifiers. (The Design of Everyday Things, 2013) |
| **Steve Krug — Conventions** (史蒂夫·克鲁格——惯例) | "Don't Make Me Think": Users rely on learned conventions. Standard icons (gear=settings, magnifier=search) leverage convention; non-standard icons force thinking. (Don't Make Me Think, 2014) |
| **Gestalt Principles** (格式塔原则) | Icons rely on closure (we see a "house" from minimal lines), similarity (consistent style groups icons), and figure-ground (icon vs background separation). |
| **Visual Hierarchy** (视觉层级) | Icon size, weight, and color establish hierarchy. Larger/filled icons draw more attention. Use hierarchy intentionally. |
| **Fitts's Law** (菲茨定律) | Touch target size and distance affect interaction speed. Larger touch targets (not just larger icons) improve usability. |
| **Hick's Law** (希克定律) | More icons = more choices = slower decisions. Curate icon usage; don't overwhelm toolbars. |
| **Color Theory** (色彩理论) | Icon color should follow the product's color system. State colors (red=destructive, green=success) must be consistent. |
| **Typography** (排版) | Icons should harmonize with the typeface — matching stroke weight, proportions, and personality. Adobe Spectrum pairs icons with IBM Plex. |
| **Motion Design** (动效设计) | Icon animations follow the same timing and easing principles as all UI animation. See micro-interaction guidelines. |

### Key Sources / 主要来源

| Source | Key Contribution |
|--------|-----------------|
| **NN/g (Nielsen Norman Group)** | "Universal" icons are rare; always use text labels; 5-second rule for icon conceptualization |
| **IBM Design Language** | 32px grid system; 2px stroke standard; angle and corner guidelines; perspective rules |
| **GitHub Primer/Octicons** | 16px and 24px dual-size system; 1.5px stroke; reference shapes for optical volume; gap standards |
| **Adobe Spectrum** | Three-phase icon system process; naming logic; tagging for search; customization framework; duo-tone expressions |
| **Google Material Symbols** | Variable font axes (Fill, Weight, Grade, Optical Size); scalable icon system via font technology |
| **Apple SF Symbols** | 6,900+ symbols; 9 weights × 3 scales; 4 rendering modes; Draw animations; localized variants |
| **designsystems.com (Bonnie Kate Wolf)** | Practical guide: optical grid, strokes vs fills, naming, file organization, boolean operations |
| **Font Awesome** | 16px grid; keyline shapes (14×14 square, 15px circle); icon design guidelines |

---

## Appendix A: Icon Naming Best Practices
## 附录A：图标命名最佳实践

### Naming Rules / 命名规则

1. **Name by what it shows, not what it represents** (按外观命名，而非按概念命名):
   - Good: `stopwatch` / Bad: `speed`
   - Good: `lightbulb` / Bad: `idea`

2. **Keep names short** (名称简短): Prefer single words; use dashes for compounds (`chef-hat`)

3. **Variant naming** (变体命名):
   - Size variants: Separate pages/directories (`16/`, `24/`)
   - Style variants: Suffix with slash (`coffee/stroked`, `coffee/filled`)
   - Thematic variants: Suffix with detail (`shield/dollar`, `shield/euro`)

4. **Tagging for search** (搜索标签):
   - Add synonyms, functions, and descriptions as metadata
   - A pen icon: tags = "draw, write, vector, edit, pencil, pen"
   - Tags accommodate different mental models for finding the same icon

### Naming Convention Example / 命名惯例示例

```
[Category]/[IconName]/[Variant]

navigation/chevron-right/outlined
action/trash/filled
status/check-circle/duotone
file/document/outlined
```

---

## Appendix B: Icon System Setup Workflow
## 附录B：图标系统建立流程

### Phase 1: Foundation (基础阶段)
1. Define grid system (8px base → icon sizes 16/24/32)
2. Choose primary style (line, fill, or duotone)
3. Set stroke width, corner radius, cap style
4. Create keyline shape templates
5. Build 10-15 core icons to validate rules

### Phase 2: Expansion (扩展阶段)
6. Start with complex icons to stress-test rules
7. Add simpler icons using established patterns
8. Create variant styles if needed (outline ↔ fill)
9. User-test icons for recognition and clarity
10. Iterate based on feedback

### Phase 3: Systematization (系统化阶段)
11. Establish naming convention and tagging
12. Create single-source-of-truth component library
13. Write design guidelines documentation
14. Set up export workflow (SVG for dev, PNG for external)
15. Define process for adding, updating, and deprecating icons

### Phase 4: Maintenance (维护阶段)
16. Audit new icon submissions against guidelines
17. Test icon clarity periodically with users
18. Track usage to identify unused icons for deprecation
19. Version the icon library alongside the design system
20. Update guidelines as brand and platform evolve

---

*This knowledge file synthesizes research from NN/g, IBM Design Language, GitHub Primer,
Adobe Spectrum, Google Material, Apple HIG, designsystems.com, and industry best practices.
Last updated: 2026-02-18.*
