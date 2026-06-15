# UI Detail Refinement Best Practices
# UI 细节打磨最佳实践

## Metadata / 元数据

| Field | Value |
|-------|-------|
| Category | Design Practice / 设计实践 |
| Sub-category | Detail Refinement / 细节打磨 |
| Study Date | 2026-02-18 |
| Sources | Material Design, NN/g, SmoothUI, WCAG, Fluent 2, Designary |
| Cross-references | design-systems, color-system, layout-patterns, component-selection |

---

## 1. Core Philosophy / 核心理念

### Details Separate Good Design from Great Design
### 细节将好的设计与伟大的设计区分开来

> "The details are not the details. They make the design." — Charles Eames

Polish is not vanity — it's **trust**. Users subconsciously judge quality through visual
consistency, smooth transitions, and responsive feedback. A design with inconsistent spacing,
missing hover states, or jarring animations signals carelessness, even if the underlying
functionality is sound.

**Why detail refinement matters / 为什么细节打磨重要:**
- **Trust / 信任**: Polished UI signals competence and reliability to users
- **Perceived performance / 感知性能**: Smooth animations make interfaces feel faster
- **Reduced cognitive load / 降低认知负荷**: Consistent spacing and rhythm guide the eye
- **Competitive differentiation / 竞争差异化**: When features are similar, polish wins
- **Accessibility / 无障碍**: Proper states and focus indicators serve all users

**The refinement mindset / 打磨思维:**
- Every pixel serves a purpose / 每个像素都有存在的意义
- Consistency builds subconscious trust / 一致性构建潜意识的信任
- Feedback validates user actions / 反馈验证用户行为
- Delight comes from subtlety, not spectacle / 愉悦来自微妙，而非壮观

---

## 2. Spacing System / 间距系统

### 2.1 Base Unit Choice / 基础单位选择

**4px base (fine-grained / 精细控制):**
- Multiples: 4, 8, 12, 16, 20, 24, 28, 32, 36, 40, 48, 56, 64
- Best for: complex data-dense interfaces, icon alignment, fine typography
- Pros: more granular control, smoother visual progressions
- Cons: more choices can lead to inconsistency without discipline

**8px base (simpler / 更简洁):**
- Multiples: 8, 16, 24, 32, 40, 48, 56, 64, 80, 96
- Best for: clean marketing pages, mobile-first design, smaller teams
- Pros: fewer decisions, harder to go wrong, cleaner numbers
- Cons: can feel constraining for detail work

**Recommendation / 推荐:** Use **4px as the base unit with an 8px-centric scale**.
This gives fine-grained control (4px for icons, 12px for tight gaps) while keeping
most spacing at clean 8px multiples.

### 2.2 Spacing Scale / 间距阶梯

| Token | Value | Use Case / 使用场景 |
|-------|-------|---------------------|
| `space-xxs` | 2px | Inline icon-to-text micro gap / 图标与文字微间距 |
| `space-xs` | 4px | Icon padding, tight element gaps / 图标内边距、紧凑间距 |
| `space-sm` | 8px | Related element gaps within components / 组件内相关元素间距 |
| `space-md` | 12px | Component internal padding, list item gaps / 组件内部填充 |
| `space-base` | 16px | Default component padding, form gaps / 默认组件填充、表单间距 |
| `space-lg` | 24px | Section separation within a card / 卡片内区域分隔 |
| `space-xl` | 32px | Major section gaps, card margins / 主要区块间距 |
| `space-2xl` | 48px | Page section separation / 页面区块分隔 |
| `space-3xl` | 64px | Hero section margins, major dividers / 大区块外边距 |
| `space-4xl` | 96px | Full-page section breaks / 全页区块间断 |

### 2.3 When to Use Each Level / 各级间距使用时机

**Micro spacing (2-4px) / 微间距:**
- Gap between icon and adjacent text label
- Inner padding of small badges or tags
- Border/outline offset spacing

**Component internal spacing (8-16px) / 组件内部间距:**
- Padding inside buttons: typically 8px vertical, 16px horizontal
- Gap between form label and input: 4-8px
- List item internal padding: 12-16px
- Card internal padding: 16px (compact) to 24px (comfortable)

**Inter-component spacing (16-32px) / 组件间间距:**
- Gap between form fields: 16-24px
- Gap between cards in a grid: 16-24px
- Toolbar to content gap: 16-24px
- Sidebar to main content: 24-32px

**Section-level spacing (32-96px) / 区块级间距:**
- Between major page sections: 48-96px
- Header to first content section: 32-48px
- Footer top margin: 48-64px

### 2.4 Spacing Patterns / 间距模式

**Inner padding vs outer margin / 内填充 vs 外边距:**
- **Padding**: Use for space *inside* a container or component boundary
- **Margin**: Use for space *between* sibling elements
- **Rule of thumb / 经验法则**: Components own their padding, parent layouts own margins
- Avoid margin collapsing issues — use gap (flexbox/grid) over margins when possible

**Consistent rhythm / 一致的节奏:**
- Establish vertical rhythm by aligning text baselines to the 4px grid
- Use consistent gap values within repeating patterns (all card gaps = 16px)
- Scale spacing proportionally for responsive breakpoints

**Gestalt proximity principle / 格式塔接近原则:**
- Related items get smaller spacing (8px within a group)
- Unrelated items get larger spacing (24px between groups)
- This creates visual grouping without explicit borders or dividers

### 2.5 Naming Conventions / 命名约定

| Convention | Example | Best For |
|-----------|---------|----------|
| T-shirt sizes | `space-xs`, `space-sm`, `space-md` | Small to medium scales |
| Multiplier | `space-1x`, `space-2x`, `space-4x` | Math-friendly scales |
| Numeric | `space-100`, `space-200`, `space-400` | Large scales with room to expand |

**Recommendation / 推荐**: T-shirt sizes for most projects. Use numeric (100-900) for
large design systems where you may need to insert values between existing tokens.

### 2.6 Mobile vs Desktop Adaptation / 移动端 vs 桌面端适配

- Mobile: reduce section spacing by ~25-40% (48px → 32px)
- Desktop: allow generous whitespace for readability
- Component padding stays consistent — only layout spacing adapts
- Example: Uber uses 24px section spacing on mobile, same values used for
  inner-group spacing on desktop

---

## 3. Motion Design / 动效设计

### 3.1 Core Principles / 核心原则

Motion in UI serves four fundamental purposes:

| Purpose | Description | Example |
|---------|-------------|---------|
| **Feedback / 反馈** | Confirm user actions | Button press ripple, toggle snap |
| **Orientation / 方向感** | Show spatial relationships | Page slide direction, menu origin |
| **Continuity / 连续性** | Maintain context during transitions | Shared element transitions |
| **Delight / 愉悦** | Create memorable, branded moments | Confetti on task completion |

**Guiding rules / 指导规则:**
1. Motion should be **purposeful** — every animation answers "why"
2. Motion should be **brief** — users shouldn't wait for animation to complete
3. Motion should be **natural** — follow physics, not math
4. Motion should be **consistent** — same type of change = same animation
5. Motion should be **respectful** — honor reduced motion preferences

### 3.2 Duration Guidelines / 时长指南

| Category | Duration | Examples |
|----------|----------|---------|
| **Micro-interactions** | 100-200ms | Hover highlight, focus ring, color change, toggle |
| **Small transitions** | 200-300ms | Tooltip appear, dropdown open, button feedback |
| **Medium transitions** | 300-400ms | Modal open/close, sidebar slide, page transition |
| **Large/complex** | 400-500ms | Full-page transition, complex choreography |
| **Decorative/ambient** | Up to 1000ms | Background animations, loading illustrations |

**Critical rules / 关键规则:**
- **Never exceed 300ms for direct user interactions** — feels sluggish beyond this
- **Task-oriented UIs** should use faster animations (150-250ms)
- **Storytelling/branding UIs** can use slower animations (300-500ms)
- **Loading states** are exceptions — can be longer as they communicate waiting
- Test on low-end devices — animation that's smooth on MacBook Pro may jank on budget phones

### 3.3 Easing Curves / 缓动曲线

| Easing | When to Use | CSS Value | Feel |
|--------|-------------|-----------|------|
| **ease-out** | Elements appearing/entering | `cubic-bezier(0.23, 1, 0.32, 1)` | Fast start → gentle stop (有活力的进入) |
| **ease-in** | Elements exiting/disappearing | `cubic-bezier(0.4, 0.0, 1, 1)` | Gentle start → fast exit (快速退出) |
| **ease-in-out** | Elements moving/repositioning | `cubic-bezier(0.645, 0.045, 0.355, 1)` | Smooth acceleration/deceleration (平滑过渡) |
| **linear** | Progress bars, rotations only | `linear` | Constant speed, mechanical feel (匀速、机械感) |
| **spring** | Natural, physics-based motion | `type: "spring", bounce: 0.1` | Realistic, organic feel (自然、有机) |

**Easing anti-pattern / 缓动反模式:**
- **Never use ease-in for appearing elements** — starts slow, feels unresponsive
- **Never use linear for UI state changes** — feels robotic and unnatural
- **Avoid high bounce values** — bounce > 0.3 feels cartoonish in professional UIs

**Spring animation defaults (recommended) / 弹簧动画默认值（推荐）:**
```
Standard UI: { type: "spring", duration: 0.25, bounce: 0.1 }
Hover/tap:   { type: "spring", stiffness: 400, damping: 17 }
Enter/exit:  { duration: 0.2, ease: [0.23, 1, 0.32, 1] }
```

### 3.4 Common Animation Patterns / 常见动画模式

**Fade / 淡入淡出:**
- Simplest transition, universally applicable
- Use for: tooltips, toasts, overlay backgrounds
- Duration: 150-200ms

**Slide / 滑动:**
- Conveys directional relationship between states
- Use for: drawer menus, page transitions, tab switching
- Direction should match spatial logic (right panel slides from right)
- Duration: 200-300ms

**Scale / 缩放:**
- Draws attention, implies origin point
- Use for: modals (scale 0.95→1), popovers, image zoom
- Keep scale change subtle (0.95-1.0 range for UI elements)
- Duration: 200-300ms

**Expand/Collapse / 展开/折叠:**
- Reveals or hides content in place
- Use for: accordions, dropdown menus, expandable cards
- Animate max-height or use layout animation
- Duration: 200-400ms depending on content size

**Staggered lists / 错落列表:**
- Children animate sequentially with slight delay
- Use for: list loading, search results appearing
- Stagger delay: 30-80ms per item
- Cap total stagger time at ~500ms regardless of item count

### 3.5 Performance / 性能

**GPU-accelerated properties (safe to animate) / 可安全动画的属性:**
- `transform` (translate, scale, rotate)
- `opacity`

**Layout-triggering properties (avoid animating) / 避免动画的属性:**
- `width`, `height` → use `scale` instead
- `top`, `left`, `right`, `bottom` → use `transform: translate()` instead
- `margin`, `padding` → use `transform` with fixed dimensions
- `border-width`, `font-size` → avoid animating entirely

**`will-change` usage / will-change 使用:**
- Apply to elements that will animate: `will-change: transform, opacity`
- Remove after animation completes to free GPU memory
- Overuse causes excessive memory consumption

### 3.6 Reduced Motion Accessibility / 减少动效的无障碍

**`prefers-reduced-motion` is mandatory / 必须支持:**
```css
@media (prefers-reduced-motion: reduce) {
  *, *::before, *::after {
    animation-duration: 0.01ms !important;
    animation-iteration-count: 1 !important;
    transition-duration: 0.01ms !important;
  }
}
```

**Strategy / 策略:**
- Replace motion with instant opacity changes (fade only, no movement)
- Keep informational animations (progress bars) but simplify them
- Never remove animation entirely — maintain the state change, just make it instant
- Test with reduced motion enabled to ensure no information is lost

### 3.7 Motion Anti-patterns / 动效反模式

| Anti-pattern | Problem | Fix |
|-------------|---------|-----|
| Gratuitous animation / 过度动画 | Distracts, fatigues users | Animate only on user action or state change |
| Blocking animation / 阻塞动画 | Prevents interaction until complete | Allow interaction during animation |
| Inconsistent timing / 时长不一致 | Similar actions feel different | Use duration tokens from a scale |
| Too many simultaneous / 同时太多 | Visual chaos, no focal point | Limit to 2-3 concurrent animations |
| Infinite loops / 无限循环 | Drains battery, distracts | Provide pause controls or auto-stop |

---

## 4. Interaction States / 交互状态

### 4.1 Full State Matrix / 完整状态矩阵

Based on Material Design's state system, every interactive element should account for:

| State | Visual Treatment | Overlay Opacity | Notes |
|-------|-----------------|-----------------|-------|
| **Default/Rest** (默认) | Base styling, full contrast | 0% | Ready for interaction |
| **Hover** (悬停) | Subtle background shift, cursor:pointer | 4-8% | Desktop only, deemphasized |
| **Active/Pressed** (按下) | Deeper color change, ripple effect | 12-16% | High emphasis, immediate feedback |
| **Focused** (聚焦) | Visible outline ring (2px+) | 12-24% | High emphasis for keyboard nav |
| **Disabled** (禁用) | 38% opacity, no pointer events | N/A | Remove from tab order |
| **Loading** (加载中) | Skeleton / spinner / progress bar | N/A | Show progress if deterministic |
| **Error** (错误) | Red border, error message nearby | N/A | Clear message + recovery path |
| **Success** (成功) | Green accent, checkmark icon | N/A | Brief confirmation, then fade |
| **Empty** (空状态) | Illustration + guidance text + CTA | N/A | Help users take first action |
| **Selected** (选中) | Checkmark, background highlight | 8-16% | Medium emphasis, can multi-select |
| **Dragged** (拖拽) | Elevated shadow, slight opacity | 8-16% | Element follows cursor/finger |

### 4.2 State Design Guidelines / 状态设计指南

**Hover state / 悬停状态:**
- Use subtle background color change (4-8% overlay opacity)
- Change cursor to `pointer` for clickable elements
- May add slight elevation change (shadow increase)
- Can reveal additional actions (edit/delete icons on list rows)
- Transition: 150ms ease

**Active/Pressed state / 按下状态:**
- Deeper visual change than hover (darker shade or inset effect)
- Material Design uses ripple animation from press point
- Provide immediate visual feedback (< 100ms response)
- Scale down slightly (0.98) for physical "press" feel
- Transition: instant on press, 200ms to release

**Focused state / 聚焦状态:**
- WCAG 2.4.13 requires: 2px outline minimum, 3:1 contrast ratio
- Use `:focus-visible` to show only for keyboard navigation
- Ring should not be obscured by other elements (> 50% visible)
- Common pattern: 2px solid outline with 2px offset
- Color: use primary brand color or high-contrast alternative
- Never remove focus indicators — provide custom styled ones instead of hiding

**Disabled state / 禁用状态:**
- Reduce opacity to ~38% of enabled state
- Remove from keyboard tab order (`tabindex="-1"`)
- Use `aria-disabled="true"` for screen readers
- No hover/active/focus state changes
- Consider hiding disabled elements entirely if they add no informational value

**Loading state / 加载状态:**
- **Skeleton screens**: gray placeholder shapes matching content layout
- **Spinners**: for indeterminate wait times (< 5 seconds expected)
- **Progress bars**: for determinate processes (file upload, download)
- **Inline loading**: spinner replaces button text while processing
- Always show loading feedback if action takes > 300ms

**Error state / 错误状态:**
- Red (destructive) color for border/icon, not background fill
- Error message placed directly below the errored element
- Message should be specific: "Password must be 8+ characters" not "Invalid input"
- Use `aria-live="polite"` for dynamic error messages
- Provide clear recovery path (what to do to fix it)

**Success state / 成功状态:**
- Brief green confirmation (checkmark icon, success toast)
- Auto-dismiss after 3-5 seconds or on next interaction
- Don't block continued interaction with success messages

### 4.3 State Transitions / 状态转换

**Transition timing / 转换时长:**
- Default → Hover: 150ms ease
- Hover → Active: instant (< 50ms)
- Active → Default: 200ms ease-out
- Any → Focused: instant (keyboard triggered)
- Any → Disabled: 150ms ease (if dynamic)
- Any → Loading: instant state swap

**State combination rules / 状态叠加规则 (from Material Design):**
- States are **additive**: focused + selected shows both indicators
- Only one hover state exists at a time per layout
- Only one focused element exists at a time per layout
- Multiple selected states can coexist
- Pressed overrides hover visually while maintained

### 4.4 Platform Differences / 平台差异

| Behavior | Desktop | Mobile |
|----------|---------|--------|
| Hover state | Full support, essential | No true hover; use first-tap preview or skip |
| Right-click context menu | Standard | Long-press equivalent |
| Focus ring | Keyboard users need | On-screen keyboard may trigger |
| Touch ripple | Optional (Material uses it) | Essential feedback for taps |
| Drag interaction | Mouse drag | Touch-and-hold, then move |
| Tooltip on hover | Works naturally | Use tap-to-reveal or info icon |

---

## 5. Typography Refinement / 排版精细化

### 5.1 Line Height Rules / 行高规则

| Text Type | Line Height | Rationale |
|-----------|-------------|-----------|
| Display/Hero (36px+) | 1.1-1.2× | Large text needs tighter leading to avoid gaps |
| Headings (20-36px) | 1.2-1.3× | Balance between readability and compactness |
| Body text (14-18px) | 1.4-1.6× | Optimal reading comfort for paragraphs |
| Small/Caption (11-13px) | 1.3-1.5× | Slightly tighter than body, still readable |
| UI labels (12-14px) | 1.2-1.4× | Single-line labels can be tighter |

**Line height formula / 行高公式:**
- For body text: `line-height = font-size × 1.5` (safe default)
- For headings: `line-height = font-size + 8px` (practical approach)
- Design systems should define exact line-height per font-size step

### 5.2 Letter Spacing / 字间距

| Context | Letter Spacing | Reason |
|---------|---------------|--------|
| ALL CAPS text | +0.05-0.1em | Uppercase letters need more space to read |
| Large headings (32px+) | -0.01 to -0.02em | Tighten to prevent visual looseness |
| Body text | 0 (normal) | Default tracking is optimized for reading |
| Small text (< 12px) | +0.01-0.02em | Slight opening improves legibility |
| Button labels (uppercase) | +0.05-0.08em | Material Design standard for caps buttons |

**WCAG requirement / WCAG 要求:**
- Users must be able to increase letter spacing to 0.12× font size without content loss

### 5.3 Number Formatting / 数字格式化

**Tabular vs proportional figures / 等宽 vs 比例数字:**
- **Tabular (monospace)**: Use for tables, prices, data columns — digits align vertically
- **Proportional**: Use for inline text — natural reading flow
- CSS: `font-variant-numeric: tabular-nums` for tabular alignment

**Formatting rules / 格式化规则:**
| Type | Format | Example |
|------|--------|---------|
| Large numbers | Thousand separators | 1,234,567 or 1 234 567 |
| Currency | Symbol + 2 decimals | $1,299.00 or ¥1,299.00 |
| Percentages | 0-1 decimal place | 42.5% or 100% |
| Dates | Locale-appropriate | 2026-02-18 or Feb 18, 2026 |
| Phone numbers | Grouped digits | (555) 123-4567 |
| File sizes | Appropriate unit | 2.4 MB (not 2,457,600 bytes) |

### 5.4 Text Truncation / 文本截断

| Method | When to Use | CSS |
|--------|-------------|-----|
| Ellipsis (single line) | Fixed-width containers | `text-overflow: ellipsis; overflow: hidden; white-space: nowrap` |
| Line clamp (multi-line) | Card descriptions, previews | `-webkit-line-clamp: 3; display: -webkit-box` |
| "Show more" toggle | Long user-generated content | JS-controlled expand/collapse |
| Fade gradient | Aesthetic truncation | Gradient overlay at bottom edge |

**Rules / 规则:**
- Always provide a way to see full content (tooltip, expand, detail page)
- Truncate at word boundaries, not mid-word
- Ellipsis must not appear on critical information (names, amounts, statuses)

### 5.5 Font Weight Hierarchy / 字重层级

| Level | Weight | Use Case |
|-------|--------|----------|
| **Bold/Title** | 700 (Bold) | Page titles, hero headings |
| **Semi-bold/Subtitle** | 600 (Semi-bold) | Section headings, card titles |
| **Medium** | 500 (Medium) | Emphasized body, navigation items, labels |
| **Regular/Body** | 400 (Regular) | Body text, descriptions, form inputs |
| **Light/Caption** | 300 (Light) | Captions, metadata, secondary info |

**Rules / 规则:**
- Limit to 2-3 weights per page for visual clarity
- Weight differences should be at least 200 apart to be distinguishable
- Never use Light (300) below 14px — becomes illegible on low-res screens
- Bold (700) should be reserved for primary headings only

---

## 6. Responsive Polish / 响应式打磨

### 6.1 Touch Target Sizes / 触控目标尺寸

| Platform | Minimum Size | Recommended | Spacing |
|----------|-------------|-------------|---------|
| iOS (Apple HIG) | 44×44 pt | 48×48 pt | 8pt between targets |
| Android (Material) | 48×48 dp | 56×56 dp | 8dp between targets |
| Web (WCAG AA) | 24×24 CSS px | 44×44 CSS px | 8px minimum |

**Implementation / 实现:**
- Visual element can be smaller than touch target (use padding to expand hit area)
- Never cluster high-risk actions (delete, submit) near each other
- Primary actions should be in the thumb's "easy zone" (bottom center of screen)

### 6.2 Thumb Zone Optimization / 拇指区域优化

Research shows 75% of users operate phones one-handed:

```
┌─────────────────────┐
│  ⚠ Hard to reach    │  Top corners: navigation, settings (use sparingly)
│                     │
│  ⚡ Stretch zone    │  Middle area: content display
│                     │
│  ✅ Easy zone       │  Bottom center: primary actions, tab bar, FAB
└─────────────────────┘
```

**Design implications / 设计启示:**
- Place primary CTAs at bottom of screen (bottom sheets, FAB, bottom nav)
- Critical actions in center-bottom, not top corners
- Navigation can be top (accessible via thumb stretch) or bottom
- Avoid placing destructive actions in easy-reach zones to prevent accidents

### 6.3 Responsive Typography / 响应式字体

| Breakpoint | Body Size | H1 Size | H2 Size |
|-----------|-----------|---------|---------|
| Mobile (< 640px) | 16px | 28-32px | 22-24px |
| Tablet (640-1024px) | 16px | 36-40px | 26-28px |
| Desktop (> 1024px) | 16-18px | 40-48px | 28-32px |

**Techniques / 技术:**
- Use `clamp()` for fluid typography: `font-size: clamp(1rem, 2.5vw, 1.5rem)`
- Body text rarely needs to change (16px works across devices)
- Headings should scale more aggressively than body
- Max line width: 65-75 characters (80ch for CJK languages per WCAG)

### 6.4 Safe Areas and Notch Handling / 安全区域与刘海处理

```css
/* iOS safe area insets */
padding-top: env(safe-area-inset-top);
padding-bottom: env(safe-area-inset-bottom);
padding-left: env(safe-area-inset-left);
padding-right: env(safe-area-inset-right);
```

- Always account for notch/dynamic island on iOS
- Android navigation bar (gesture bar) at bottom
- Ensure interactive elements aren't hidden behind system UI
- Test in landscape orientation where safe areas shift

### 6.5 Mobile Hover Adaptations / 移动端悬停替代方案

| Desktop Pattern | Mobile Equivalent |
|----------------|-------------------|
| Hover to preview | Tap to expand / long-press preview |
| Hover tooltip | Info icon (ⓘ) with tap-to-reveal |
| Hover to show actions | Swipe to reveal / tap to select then show toolbar |
| Hover card elevation | Active/pressed state feedback |

---

## 7. Accessibility Details / 无障碍细节

### 7.1 Focus Indicators / 焦点指示器

**WCAG 2.4.13 Focus Appearance requirements / 要求:**
- Minimum **2px outline thickness** around focused element
- **3:1 contrast ratio** between indicator and adjacent colors
- Indicator must not be **more than 50% obscured** by other elements
- Must be visible as long as element is focused

**Implementation / 实现:**
```css
/* Show focus ring only for keyboard users */
:focus-visible {
  outline: 2px solid #2563EB;
  outline-offset: 2px;
  border-radius: 4px;
}

/* Remove default browser outline only when providing custom one */
:focus:not(:focus-visible) {
  outline: none;
}
```

**Design rules / 设计规则:**
- Never use `outline: none` without providing a visible replacement
- Test focus indicators against both light and dark backgrounds
- Ensure focus ring doesn't shift layout (use outline, not border)
- Focus should work on ALL interactive elements: buttons, links, inputs, toggles, tabs

### 7.2 Keyboard Navigation Order / 键盘导航顺序

- Follow visual reading order (top-to-bottom, left-to-right for LTR)
- Use semantic HTML to establish natural tab order
- Avoid `tabindex` values > 0 (disrupts natural flow)
- Trap focus within modals/dialogs while open
- Return focus to trigger element after modal closes
- Skip-to-content link for long navigation headers

### 7.3 Screen Reader Considerations / 屏幕阅读器考虑

- All interactive elements need accessible names (`aria-label` or visible text)
- Dynamic content changes use `aria-live` regions
- Icon-only buttons need `aria-label` describing the action
- Loading states should announce: `aria-busy="true"`, `aria-live="polite"`
- Error messages use `aria-describedby` linked to the input

### 7.4 Color-Independent Feedback / 色彩无关反馈

**Never rely on color alone to convey meaning / 不要仅靠颜色传达含义:**

| Information | Color | Additional Cue |
|-------------|-------|----------------|
| Error | Red | ✕ icon + text message |
| Success | Green | ✓ checkmark icon + text |
| Warning | Yellow/Orange | ⚠ triangle icon + text |
| Required field | Red asterisk | Text "(required)" in label |
| Link text | Blue | Underline decoration |
| Active tab | Brand color | Bold weight + underline/border |

### 7.5 Reduced Motion Support / 减少动效支持

- Implement `prefers-reduced-motion` media query for all animations
- Replace motion with opacity-only transitions when reduced
- Keep informational animations (progress indicators) but simplify
- Test entire app with reduced motion to verify no information loss
- Provide a manual toggle in app settings as additional option

---

## 8. Shadow and Elevation / 阴影与层级

### 8.1 Shadow Hierarchy / 阴影层级

| Level | Name | Box-shadow | Use Case |
|-------|------|-----------|----------|
| 0 | Flat / 平面 | none | Inline elements, flat cards with borders |
| 1 | Low / 轻微 | `0 1px 3px rgba(0,0,0,0.08), 0 1px 2px rgba(0,0,0,0.06)` | Cards at rest, subtle separation |
| 2 | Medium / 中等 | `0 4px 6px rgba(0,0,0,0.07), 0 2px 4px rgba(0,0,0,0.06)` | Cards on hover, raised buttons |
| 3 | High / 明显 | `0 10px 15px rgba(0,0,0,0.08), 0 4px 6px rgba(0,0,0,0.05)` | Dropdowns, popovers, tooltips |
| 4 | Highest / 最高 | `0 20px 25px rgba(0,0,0,0.10), 0 8px 10px rgba(0,0,0,0.06)` | Modals, dialogs, bottom sheets |

### 8.2 Shadow Construction Principles / 阴影构造原则

**Two-layer shadow technique / 双层阴影技术:**
1. **Key shadow (主阴影)**: Sharper, smaller, defines the edge — simulates direct light
2. **Ambient shadow (环境阴影)**: Softer, larger, creates depth — simulates ambient light

```css
/* Combining key + ambient shadows */
box-shadow:
  0 1px 3px rgba(0,0,0,0.12),   /* key shadow */
  0 1px 2px rgba(0,0,0,0.08);   /* ambient shadow */
```

**Shadow properties by depth / 不同深度的阴影属性:**
- **Close (low elevation)**: Small offset, small blur, higher opacity
- **Far (high elevation)**: Large offset, large blur, lower opacity
- Shadow direction should be consistent across the entire UI (usually top-down)

### 8.3 Tonal Elevation vs Shadow Elevation / 色调层级 vs 阴影层级

**Shadow elevation (traditional) / 传统阴影层级:**
- Uses `box-shadow` to create depth illusion
- Works best on light backgrounds
- Can look heavy or dated if overused

**Tonal elevation (modern, Material 3) / 色调层级（现代方案）:**
- Uses surface color tints instead of shadows
- Higher elevation = more tinted background
- Works beautifully in dark mode where shadows are invisible
- Combines with subtle shadow for extra clarity

**Recommendation / 推荐:** Use tonal elevation as primary, shadow as supplementary.
In dark mode, tonal elevation is essential since shadows are nearly invisible.

### 8.4 Component Elevation Map / 组件层级对照表

| Component | Elevation Level | Token |
|-----------|----------------|-------|
| Page background | 0 | `elevation-0` |
| Card (resting) | 1 | `elevation-low` |
| Card (hovered) | 2 | `elevation-medium` |
| Sticky header/nav | 2 | `elevation-medium` |
| Dropdown menu | 3 | `elevation-high` |
| Tooltip/Popover | 3 | `elevation-high` |
| Bottom sheet | 3-4 | `elevation-high` |
| Modal/Dialog | 4 | `elevation-highest` |
| Toast notification | 3 | `elevation-high` |

---

## 9. Common Anti-patterns / 常见反模式

### 9.1 Spacing Anti-patterns / 间距反模式

| Anti-pattern | Problem | Fix |
|-------------|---------|-----|
| **Magic numbers** (魔法数字) | Arbitrary spacing values (13px, 17px, 23px) | Use spacing tokens from your scale |
| **Inconsistent padding** (不一致的填充) | Same component types with different padding | Create component-level padding tokens |
| **Spacing by eye** (凭感觉调间距) | Designers "eyeball" spacing each time | Define rules in design system |
| **Too-tight spacing** (间距过紧) | Cramped UI, hard to scan | Minimum 8px between interactive elements |
| **Excessive whitespace** (过多留白) | Disconnects related content | Follow proximity principle |

### 9.2 Animation Anti-patterns / 动画反模式

| Anti-pattern | Problem | Fix |
|-------------|---------|-----|
| **Over-animation** (过度动画) | Every element bounces/slides | Only animate state changes |
| **Slow transitions** (过慢的过渡) | > 500ms for user interactions | Keep interactions under 300ms |
| **Layout property animation** (布局属性动画) | Animating width/height/margin | Use transform and opacity only |
| **Missing reduced motion** (缺少减少动效) | Accessibility violation | Always implement prefers-reduced-motion |
| **Blocking interactions** (阻塞交互) | Can't click until animation finishes | Allow interaction during animation |

### 9.3 State Anti-patterns / 状态反模式

| Anti-pattern | Problem | Fix |
|-------------|---------|-----|
| **Missing hover states** (缺少悬停状态) | Elements feel non-interactive | Add hover feedback to all clickables |
| **No focus indicator** (无焦点指示) | Keyboard users can't navigate | Implement :focus-visible styles |
| **Disabled without explanation** (无说明的禁用) | Users don't know why it's disabled | Add tooltip explaining reason |
| **Error without guidance** (无引导的错误) | "Invalid input" with no detail | Specific error + recovery action |
| **Inconsistent states** (不一致的状态) | Buttons and links have different hover styles | Unify state styles in design system |

---

## 10. Quick Reference Checklist / 快速参考清单

### Spacing Review / 间距审查
- [ ] All spacing values align to 4px or 8px grid
- [ ] Spacing tokens used (no magic numbers)
- [ ] Consistent padding within same component types
- [ ] Gestalt proximity: related items closer, groups separated
- [ ] Vertical rhythm maintained through consistent line-heights
- [ ] Mobile spacing adjusted (reduced section margins)

### Motion Review / 动效审查
- [ ] All animations under 300ms for user interactions
- [ ] Correct easing: ease-out for enter, ease-in for exit
- [ ] Only transform and opacity animated (GPU-friendly)
- [ ] `prefers-reduced-motion` supported
- [ ] No blocking or infinite loop animations
- [ ] Consistent timing across similar interactions
- [ ] Tested on low-end devices

### State Review / 状态审查
- [ ] All interactive elements have hover state (desktop)
- [ ] Active/pressed state provides immediate feedback
- [ ] Focus indicators visible and 3:1 contrast (WCAG)
- [ ] Disabled elements at 38% opacity, removed from tab order
- [ ] Loading states shown for actions > 300ms
- [ ] Error states with specific messages and recovery guidance
- [ ] Empty states with illustration and call-to-action
- [ ] Selected state visually distinct from hover

### Typography Review / 排版审查
- [ ] Line heights: 1.2× headings, 1.5× body
- [ ] Letter spacing: positive for ALL CAPS, negative for large headings
- [ ] Numbers: tabular nums for data tables, locale-appropriate formatting
- [ ] Text truncation with ellipsis and full-content access
- [ ] Max 2-3 font weights per page
- [ ] Max line width: 65-75 characters

### Responsive Review / 响应式审查
- [ ] Touch targets ≥ 44px (iOS) / 48dp (Android)
- [ ] 8px minimum spacing between touch targets
- [ ] Primary actions in thumb's easy zone
- [ ] Safe area insets applied (notch, gesture bar)
- [ ] Typography scales between mobile and desktop
- [ ] Hover patterns have mobile equivalents
- [ ] No horizontal scroll at 320px width

### Accessibility Review / 无障碍审查
- [ ] Focus indicators on all interactive elements
- [ ] Keyboard navigation in logical order
- [ ] Color is not sole indicator of meaning
- [ ] Screen reader labels for icon-only buttons
- [ ] aria-live for dynamic content changes
- [ ] Contrast ratios: 4.5:1 text, 3:1 UI components
- [ ] Reduced motion support throughout

### Shadow/Elevation Review / 阴影层级审查
- [ ] Consistent shadow direction (top-down)
- [ ] Elevation hierarchy: cards < dropdowns < modals
- [ ] Two-layer shadows (key + ambient)
- [ ] Dark mode: tonal elevation replaces shadows
- [ ] Interactive elevation changes on hover (cards)

---

## 11. Cross-references / 交叉引用

### Related Design Knowledge / 相关设计知识
- **Design Systems**: Spacing tokens, elevation tokens, and state styles should live in a unified design system. See `design-practice/component-selection.md`
- **Color System**: Error/success/warning state colors derive from the semantic color palette. See `design-practice/color-system.md`
- **Layout Patterns**: Spacing system works hand-in-hand with grid layout. See `design-practice/layout-patterns.md`
- **Icon System**: Icon-to-text spacing, touch target sizing for icon buttons. See `design-practice/icon-system.md`

### Theoretical Foundations / 理论基础
- **Don Norman — Feedback principle**: Every action should have clear, immediate feedback. Interaction states are the visual implementation of Norman's feedback principle from "The Design of Everyday Things"
- **Steve Krug — Reservoir of goodwill**: Polish preserves the user's patience. Every confusing interaction, missing state, or jarring animation drains the "goodwill reservoir" described in "Don't Make Me Think"
- **Gestalt Principles — Proximity**: Spacing system directly implements Wertheimer's proximity principle — elements spaced closer are perceived as grouped
- **Disney's 12 Principles of Animation**: UI motion adapts staging, timing, easing (slow in/slow out), and follow-through from traditional animation to digital interfaces
- **Jakob Nielsen — Response time thresholds**: 100ms = instant, 1s = noticeable delay, 10s = attention limit — these map directly to animation duration tiers
- **Fitts's Law**: Touch target sizing and thumb zone optimization derive from Fitts's Law — larger, closer targets are faster to reach

### Industry Design Systems Referenced / 参考的行业设计系统
- Material Design 2/3 (Google) — states, elevation, motion
- Fluent 2 (Microsoft) — elevation, easing curves
- Human Interface Guidelines (Apple) — touch targets, safe areas
- WCAG 2.2 (W3C) — focus indicators, contrast, reduced motion
- SmoothUI — animation best practices, spring physics

---

## 12. Summary / 总结

Detail refinement is the final 20% of design work that delivers 80% of perceived quality.
It's the difference between a prototype and a product, between functional and delightful.

**The three pillars of polish / 打磨的三大支柱:**

1. **Consistency / 一致性**: Spacing tokens, animation timing tokens, state style tokens
   — systematize everything so details don't vary randomly

2. **Feedback / 反馈**: Every user action gets acknowledged through state changes,
   motion, and visual cues — silence is the enemy of usability

3. **Restraint / 克制**: The best polish is invisible. Users notice when details are
   wrong but shouldn't notice when they're right. Subtlety over spectacle.

> "Perfection is achieved, not when there is nothing more to add,
> but when there is nothing left to take away." — Antoine de Saint-Exupéry
