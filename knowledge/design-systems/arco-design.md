# Arco Design (字节跳动设计系统)

> **Publisher**: ByteDance (字节跳动) — GIP UED & Architecture Frontend Team
> **URL**: [arco.design](https://arco.design/)
> **License**: MIT
> **Ecosystem**: React, Vue 3, React Mobile
> **GitHub**: [arco-design/arco-design](https://github.com/arco-design/arco-design) (5.5k+ stars)
> **First Open-Sourced**: October 27, 2021 (稀土开发者大会)
> **Study Date**: 2026-02-18

---

## Overview (概述)

Arco Design is an enterprise-level design system (企业级设计系统) created by ByteDance's
GIP UED team and Architecture Frontend team. It was refined over nearly 3 years of
internal use before being open-sourced, powering products like Toutiao (今日头条),
Xigua Video (西瓜视频), and Volcengine (火山引擎) — products serving hundreds of
millions of users.

The system provides a complete solution: 67+ atomic components, a visual theme
configuration platform (Design Lab), a color palette tool (Palette), a material market
(Material Market), an icon platform (IconBox), and enterprise application templates
(Arco Pro). It aims to bridge the gap between designers and developers through
a unified design language and toolchain.

**Key Statistics:**
- 67+ atomic base components (原子级基础组件)
- 4,000+ internal projects at ByteDance
- React library: ~36,600 weekly NPM downloads
- Vue library: 3,000+ GitHub stars
- Figma, Sketch, and Axure design resources available

---

## Design Philosophy (设计哲学)

### Core Vision: Pragmatic Romanticism (务实浪漫主义)

Arco Design's design language is described as **"Pragmatic Romanticism"** (务实浪漫主义),
connecting efficiency with beauty (连接高效与美). This is not a contradiction but a
complementary pair that guides the entire design direction.

- **Pragmatism (务实) = Empathy (同理心)**: The system solves the most common needs
  to improve efficiency. Clear efficiency improvement is the foundation of pragmatism,
  and brand consistency is its purpose.
- **Romanticism (浪漫) = Imagination (想象力)**: Built on pragmatic foundations,
  designers and developers can pursue innovative, imaginative outcomes.
  Exploring design rhythm is the ByteDancer's romance; an inclusive, open system
  enables romantic problem-solving.

### Four Core Values: A·R·C·O

The name "Arco" encodes the four design values:

| Value | English | Chinese | Description |
|-------|---------|---------|-------------|
| **A** | Agreement (一致) | 同一用语、功能、操作保持一致 | Same terminology, functionality, and operations remain consistent throughout |
| **R** | Rhythm (韵律) | 推敲设计的节奏感 | Carefully considered design rhythm and cadence |
| **C** | Clear (清晰) | 突出重点，信息清晰 | Highlight key information, maintain clarity |
| **O** | Open (开放) | 包容开放的体系 | An inclusive, extensible system |

The pragmatic direction maps to **Clear** and **Agreement** — efficiency through
clarity and consistency. The romantic direction maps to **Rhythm** and **Open** —
pursuing artful design rhythm within an inclusive ecosystem.

### Eight Design Principles (八个设计原则)

These principles act as "rhetorical devices" (修辞手法) in the design language,
providing structured thinking patterns for practical application:

1. **Timely Feedback (及时反馈)**: The system should inform users of the current
   state and provide corresponding feedback promptly.

2. **Close to Reality (贴近现实)**: Use users' language, phrases, and familiar
   concepts rather than system terminology. Follow real-world conventions so
   information matches natural thinking logic.

3. **System Consistency (系统一致性)**: Same terminology, functionality, and
   operations should remain consistent across the entire system.

4. **Error Prevention (防止错误发生)**: Better than showing error messages is
   thoughtful design that prevents errors. Before user actions occur, prevent
   confusing or erroneous choices.

5. **Follow Conventions (遵从习惯)**: Minimize memory load for users. Actions
   and options should be visible. After filling a form, the next step should
   show the form result, not jump to "complete."

6. **Highlight Key Points (突出重点)**: Users scan rather than read. Design
   should emphasize important content and remove irrelevant information.
   Important dialogs should not contain trivial information.

7. **Error Recovery (错误帮助)**: Error messages should use natural language,
   not codes like "404." Accurately reflect the problem and propose constructive
   solutions to help users recover with minimal loss.

8. **Humanized Help (人性化帮助)**: The ideal system needs no help documentation,
   but when necessary, provide help in progressive levels:
   - Help documentation (帮助文档)
   - Persistent hints (常驻提示)
   - One-time hints (一次性提示)
   - No hints needed (无需提示)

---

## Design Tokens (设计令牌)

Arco Design uses a comprehensive token system combining Less variables for compile-time
color computation and CSS custom properties for runtime theme switching. This dual
approach enables seamless light/dark mode toggling while maintaining the convenience
of generating full color palettes from a single primary color.

### Color System (色彩系统)

#### Color Algorithm (色彩算法)

Arco provides an open-source color utility (`@arco-design/color`) that generates a
**10-step gradient swatch** from any given color. The algorithm works for both light
and dark modes.

```javascript
import { generate, getPresetColors } from '@arco-design/color';

generate('#165DFF');           // returns primary color at default index
generate('#165DFF', { list: true }); // returns array of 10 gradient colors
generate('#165DFF', { dark: true }); // dark mode variant
```

#### 14 Preset Color Palettes (14 组预设色板)

Each palette contains 10 gradient steps (1-10), with step 6 typically being the
primary/default shade:

| Color Name | CSS Variable Prefix | Usage Context |
|-----------|-------------------|---------------|
| `red` | `--red-1` to `--red-10` | Error, danger states |
| `orangered` | `--orangered-1` to `--orangered-10` | Warm accent |
| `orange` | `--orange-1` to `--orange-10` | Warning states |
| `gold` | `--gold-1` to `--gold-10` | Premium, highlight |
| `yellow` | `--yellow-1` to `--yellow-10` | Caution, attention |
| `lime` | `--lime-1` to `--lime-10` | Fresh, light success |
| `green` | `--green-1` to `--green-10` | Success states |
| `cyan` | `--cyan-1` to `--cyan-10` | Information accent |
| `blue` | `--blue-1` to `--blue-10` | Standard blue |
| `arcoblue` | `--arcoblue-1` to `--arcoblue-10` | **Brand primary** (#165DFF) |
| `purple` | `--purple-1` to `--purple-10` | Creative, premium |
| `pinkpurple` | `--pinkpurple-1` to `--pinkpurple-10` | Decorative |
| `magenta` | `--magenta-1` to `--magenta-10` | Accent, decorative |
| `gray` | `--gray-1` to `--gray-10` | Neutral palette |

#### Color Categories (色彩分类)

**Primary Colors (主色)**:
- Default brand primary: `#165DFF` (Arco Blue)
- 13 common primary color options available as presets
- Used for buttons, interactive text, and key operations
- Token: `@primary-6` references the 6th step of the active primary palette

**Functional Colors (功能色)**:
- Success (成功): Green palette — positive actions, completion states
- Warning (警告): Orange palette — caution, attention-needed states
- Error/Danger (错误/危险): Red palette — errors, destructive actions
- Link (链接): Blue — interactive text, navigation links

**Neutral Colors (中性色)**:
- Achromatic colors for text, backgrounds, icons, borders, dividing lines
- Purpose: set off primary colors and establish content hierarchy (层次关系)
- Gray palette serves as the neutral scale

**Mask Colors (遮罩色)**:
- Default: `#1D2129` at 60% opacity
- Used for modal window backgrounds and overlay states

#### Dark Mode Strategy (暗黑模式策略)

Arco combines Less and CSS variables for an elegant dark mode approach:

- **Less variables**: Handle compile-time color computation, generating both
  light and dark gradient palettes from a single primary color
- **CSS variables**: Handle runtime references, enabling seamless toggle
  between light and dark themes without page reload
- **One-click switching**: `document.body.setAttribute('arco-theme', 'dark')`
- Each color in the preset palette has both `.light` and `.dark` variants:
  ```javascript
  const { red } = getPresetColors();
  console.log(red.light);   // light mode palette
  console.log(red.dark);    // dark mode palette
  console.log(red.primary); // primary shade
  ```

#### Color Configuration Tool: Palette (色彩配置工具)

Available at [arco.design/palette](https://arco.design/palette):
- Online color debugging and palette exploration
- Accessibility contrast ratio testing (无障碍色彩对比度测试)
- Visualizes the Arco color algorithm output
- Future: one-click sync to Design Lab themes

### Typography System (排版系统)

#### Font Families (字体族)

| Category | Font Stack | Usage |
|----------|-----------|-------|
| Chinese (中文) | PingFang SC (Mac), Microsoft YaHei (Windows) | Chinese body text |
| English (英文) | Nunito | Latin body text |
| Numbers (数字) | Nunito (regular), Byte Number (special) | Numeric displays |
| Monospace (等宽) | System monospace stack | Code, technical content |
| Fallback | Sans-serif system stack | Universal fallback |

Arco recommends sans-serif fonts for their modern clarity and readability in
enterprise interfaces (现代清晰度和可读性).

#### Type Scale (字号尺度)

Typography tokens define a structured hierarchy:

| Token | Size | Usage |
|-------|------|-------|
| `@font-size-display-1` | 36px | Hero displays (展示标题) |
| `@font-size-display-2` | 28px | Large displays |
| `@font-size-display-3` | 24px | Section displays |
| `@font-size-title-1` | 20px | Page titles (页面标题) |
| `@font-size-title-2` | 18px | Section titles |
| `@font-size-title-3` | 16px | Subsection titles |
| `@font-size-body-1` | 14px | **Body text default** (正文默认) |
| `@font-size-body-2` | 13px | Secondary body text |
| `@font-size-body-3` | 12px | Small body text, captions |
| `@font-size-caption` | 12px | Captions, labels |

**Design Principle**: Text size, level, contrast, and hierarchy are critical for
visual communication quality. The system prioritizes readability and clear
information hierarchy for enterprise applications.

### Spacing System (间距系统)

Arco Design uses a base-4 spacing scale with four named semantic sizes:

| Name | Value | CSS Variable | Usage |
|------|-------|-------------|-------|
| **Mini** | 4px | `@spacing-1` | Tight spacing, inline elements |
| **Small** | 8px | `@spacing-2` | Related elements, compact layouts |
| **Medium** | 16px | `@spacing-4` | Standard spacing between sections |
| **Large** | 24px | `@spacing-6` | Major section separation |

Additional spacing tokens extend the scale:
- `@spacing-0`: 0px
- `@spacing-3`: 12px
- `@spacing-5`: 20px
- Extended increments at 4px intervals

The Space component (`<Space>`) provides standardized horizontal, vertical,
and wrap spacing between adjacent components (相邻组件之间的间距).

### Shadow System (阴影系统)

Arco Design provides layered shadow tokens for depth and elevation:

| Token | Direction | Usage |
|-------|-----------|-------|
| `@shadow1-center` | Center | Subtle elevation, cards at rest |
| `@shadow1-up` | Upward | Bottom-anchored elements |
| `@shadow1-down` | Downward | Top-anchored elements, dropdowns |
| `@shadow1-left` | Left | Right-anchored panels |
| `@shadow1-right` | Right | Left-anchored panels |
| `@shadow2-center` | Center | Higher elevation, modals |
| `@shadow2-down` | Downward | Active/focused elements |
| `@shadow3-center` | Center | Maximum elevation, overlays |

Shadow tokens are directional, enabling context-aware depth — a dropdown menu
uses `@shadow1-down`, while a bottom sheet uses `@shadow1-up`.

### Border Radius (圆角)

Three semantic border-radius tokens create visual consistency:

| Token | Value | Usage |
|-------|-------|-------|
| `@border-radius-small` | 2px | Subtle rounding: tags, badges |
| `@border-radius-medium` | 4px | **Default**: buttons, inputs, cards |
| `@border-radius-large` | 8px | Prominent rounding: modals, panels |

Component-specific tokens reference these base values:
- `@btn-border-radius` → `@border-radius-medium`
- `@input-border-radius` → `@border-radius-small`
- `@alert-border-radius` → `@border-radius-small`

### Size Tokens (尺寸令牌)

Component sizes follow a structured scale:

| Token | Value | Usage |
|-------|-------|-------|
| `@size-1` | 20px | Mini component height |
| `@size-2` | 24px | Small component height |
| `@size-4` | 28px | Small-medium |
| `@size-6` | 32px | **Default** component height |
| `@size-8` | 36px | Large component height |
| `@size-10` | 40px | Extra large |

---

## Layout System (布局系统)

### Grid System (栅格系统)

Arco uses a **24-column grid system** with Row and Col components, consistent
with enterprise UI conventions popular in the Chinese design ecosystem.

**Grid Components:**
- `<Row>`: Container with configurable gutter (间距) and alignment
- `<Col>`: Column with responsive span configuration
- `<Grid>`: CSS Grid-based alternative layout component

**Responsive Configuration Example:**
```jsx
<Row gutter={24}>
  <Col xs={24} sm={12} md={8} lg={6} xl={4} xxl={3}>
    Content
  </Col>
</Row>
```

### Responsive Breakpoints (响应式断点)

| Breakpoint | Name | Screen Width | Typical Use |
|-----------|------|-------------|-------------|
| `xs` | Extra Small | < 576px | Mobile portrait |
| `sm` | Small | ≥ 576px | Mobile landscape |
| `md` | Medium | ≥ 768px | Tablet |
| `lg` | Large | ≥ 992px | Small desktop |
| `xl` | Extra Large | ≥ 1200px | Standard desktop |
| `xxl` | Double Extra Large | ≥ 1600px | Wide desktop |

### Page Layout Patterns (页面布局模式)

The `<Layout>` component provides structural templates:

- **Layout**: Root layout container
- **Layout.Header**: Top navigation/branding area
- **Layout.Sider**: Collapsible side navigation (可收缩侧导航)
- **Layout.Content**: Main content area
- **Layout.Footer**: Bottom information area

Common enterprise layout patterns:
1. **Top-Sider Layout**: Header + Sidebar + Content (最常见)
2. **Top Layout**: Header + Content + Footer
3. **Sider Layout**: Full-height sidebar + Content

---

## Core Components (核心组件)

Arco Design provides 67+ atomic components organized into functional categories.
All components are written in TypeScript with full type definitions.

### General (通用)

| Component | Chinese | Description |
|-----------|---------|-------------|
| Button | 按钮 | Primary, secondary, dashed, text, outline variants; loading states |
| Icon | 图标 | SVG-based icon system with 150+ built-in icons |
| Link | 链接 | Inline navigation links with icon support |
| Typography | 排版 | Text, Title, Paragraph with ellipsis, copyable, editable |

### Layout (布局)

| Component | Chinese | Description |
|-----------|---------|-------------|
| Divider | 分割线 | Horizontal/vertical content separators |
| Grid (Row/Col) | 栅格 | 24-column responsive grid system |
| Layout | 布局 | Header/Sider/Content/Footer structural layout |
| Space | 间距 | Standardized spacing between elements |
| ResizeBox | 伸缩框 | Resizable split panels |

### Navigation (导航)

| Component | Chinese | Description |
|-----------|---------|-------------|
| Affix | 固钉 | Pin elements to viewport on scroll |
| Anchor | 锚点 | In-page anchor navigation |
| BackTop | 回到顶部 | Scroll-to-top button |
| Breadcrumb | 面包屑 | Hierarchical navigation trail |
| Dropdown | 下拉菜单 | Dropdown action menus |
| Menu | 导航菜单 | Vertical/horizontal/collapsed navigation menus |
| PageHeader | 页头 | Page-level header with breadcrumb and actions |
| Pagination | 分页 | Page navigation with size options |
| Steps | 步骤条 | Multi-step process indicators |
| Tabs | 标签页 | Tab-based content switching |

### Data Entry (数据录入)

| Component | Chinese | Description |
|-----------|---------|-------------|
| AutoComplete | 自动补全 | Input with suggestion dropdown |
| Cascader | 级联选择 | Multi-level cascading selector |
| Checkbox | 复选框 | Multi-selection checkboxes |
| ColorPicker | 颜色选择器 | Color picking interface |
| DatePicker | 日期选择器 | Date/range/week/month/quarter/year pickers |
| Form | 表单 | Form layout, validation, and submission |
| Input | 输入框 | Text input with prefix/suffix support |
| InputNumber | 数字输入框 | Numeric input with stepper |
| InputTag | 标签输入 | Tag-based multi-value input |
| Mentions | 提及 | @ mention input component |
| Radio | 单选框 | Single-selection radio buttons |
| Rate | 评分 | Star rating component |
| Select | 选择器 | Single/multi-select dropdown |
| Slider | 滑动输入条 | Range slider input |
| Switch | 开关 | Toggle switch |
| TimePicker | 时间选择器 | Time selection interface |
| Transfer | 穿梭框 | Dual-panel transfer selection |
| TreeSelect | 树选择 | Tree-structured selector |
| Upload | 上传 | File upload with drag-and-drop |
| VerificationCode | 验证码 | Code input for verification |

### Data Display (数据展示)

| Component | Chinese | Description |
|-----------|---------|-------------|
| Avatar | 头像 | User avatar with image/text/icon |
| Badge | 徽标数 | Status dot and count badge |
| Calendar | 日历 | Full calendar display |
| Card | 卡片 | Content container card |
| Carousel | 走马灯 | Image/content carousel slider |
| Collapse | 折叠面板 | Accordion panels |
| Comment | 评论 | Comment display component |
| Descriptions | 描述列表 | Key-value detail display |
| Empty | 空状态 | Empty state placeholder |
| Image | 图片 | Image display with preview |
| List | 列表 | Vertical list with pagination |
| Popover | 气泡卡片 | Content popover on hover/click |
| Statistic | 统计数值 | Numeric statistic display with prefix/suffix |
| Table | 表格 | Feature-rich data table with sort/filter/pagination |
| Tag | 标签 | Categorization tags |
| Timeline | 时间轴 | Chronological event display |
| Tooltip | 文字气泡 | Simple text tooltip |
| Tree | 树 | Hierarchical tree display |
| Watermark | 水印 | Page/image watermark overlay |

### Feedback (反馈)

| Component | Chinese | Description |
|-----------|---------|-------------|
| Alert | 警告提示 | Static alert banners |
| Drawer | 抽屉 | Slide-in panel from edge |
| Message | 全局提示 | Global toast-style messages |
| Modal | 对话框 | Modal dialog windows |
| Notification | 通知提醒框 | Corner notification cards |
| Popconfirm | 气泡确认框 | Inline confirmation popover |
| Progress | 进度条 | Linear/circular progress indicators |
| Result | 结果页 | Operation result display |
| Skeleton | 骨架屏 | Content loading placeholder |
| Spin | 加载中 | Loading spinner overlay |

### Other (其他)

| Component | Chinese | Description |
|-----------|---------|-------------|
| ConfigProvider | 全局配置 | Theme, locale, component defaults provider |
| Portal | 传送门 | Portal rendering to document.body |
| Trigger | 触发器 | Low-level trigger mechanism for popups |

---

## Design Patterns (设计模式)

### Enterprise Patterns (企业级模式)

Arco Design is built for mid-to-back-end products (中后台产品), with patterns
optimized for data-intensive enterprise applications:

**Dashboard Pattern (仪表盘模式)**:
- Statistic cards with trend indicators
- Chart integration areas
- Real-time data refresh
- Responsive grid-based layout

**Console Pattern (控制台模式)**:
- Complex navigation with collapsible sidebar
- Multi-level menu hierarchy
- Breadcrumb navigation
- Tab-based workspace management

**Wizard Pattern (向导模式)**:
- Steps component for multi-step processes
- Form validation at each step
- Summary and confirmation before submission
- Progress indication throughout

### Form Patterns (表单模式)

Arco Pro includes templates for common form scenarios:

- **Basic Form**: Standard data entry with validation
- **Step Form**: Multi-step data collection with progress
- **Group Form**: Categorized form sections with Collapse
- **Dynamic Form**: Add/remove form fields dynamically
- **Search Filter Form**: Inline search with expandable filters

**Form Layout Options:**
- Horizontal layout (标签左对齐)
- Vertical layout (标签顶对齐)
- Inline layout (行内表单)
- Complex grid-based multi-column forms

### Table Patterns (表格模式)

The Table component supports sophisticated enterprise data patterns:

- **Basic Table**: Simple data display with sorting
- **Filter Table**: Column-level filter with controlled state
- **Editable Table**: Inline cell editing
- **Expandable Table**: Row expansion for details
- **Tree Table**: Hierarchical data display
- **Fixed Column Table**: Horizontal scroll with pinned columns
- **Virtual Scroll Table**: Performance-optimized for large datasets
- **Drag-and-Drop Table**: Row reordering

---

## Unique Features (独特特性)

### Design Lab (风格配置平台)

Design Lab ([arco.design/themes](https://arco.design/themes)) is a visual platform
for building personalized design themes. It operates at three levels:

**Level 1 — Global Style (全局样式)**:
- Determines the overall component library style
- Configure: color palette, border radius, fonts, font weight, sizes, shadows
- Generally sufficient for most business scenarios
- Token examples: `@primary-6`, `@border-radius-medium`, `@font-size-body-1`

**Level 2 — Component-Level Style (组件级样式)**:
- Thousands of component-specific style variables (上千个组件样式变量)
- Visual configuration interface — no CSS overrides needed
- Solves the traditional problem of style override fragility during version upgrades
- Users can adjust any component detail online without writing CSS

**Level 3 — Design System (设计系统)**:
- Team branding and identity
- Custom component page covers and headers
- Design language module for maintaining team-specific design language
- Generate preview sites for the custom design system

**Key Advantage**: Eliminates the traditional approach of CSS overrides (样式覆盖)
which creates maintenance burden and upgrade fragility. Instead, all customization
flows through versioned design tokens.

**Two implementation methods:**
1. **Design Lab (Recommended)**: Install theme packages (`npm install @arco-themes/react-my-theme`)
2. **Less Variables**: Configure `modifyVars` in `less-loader` (e.g., `'arcoblue-6': '#custom-color'`)

### Icon System — IconBox (图标平台)

IconBox ([arco.design/iconbox](https://arco.design/iconbox)) provides:

- **150+ built-in icons** in the core library
- Standardized, unified business icon library (标准化统一的高品质业务图标库)
- Icon upload and team management
- Custom icon sets per project or team
- SVG-based with configurable size, color, and stroke
- React component API: `<IconStar style={{ fontSize: 24 }} />`

### Material Market (物料市场)

The Material Market ([arco.design/material](https://arco.design/material)) enables
reusable asset creation and sharing at three levels:

1. **Business Components / Component Libraries (业务组件/组件库)**:
   - Components encapsulating team business logic
   - Infrequently-used or niche components
   - Enhanced versions of base components
   - Team component library aggregation

2. **Blocks (区块)**:
   - Code snippets downloadable into projects via CLI or visual tools
   - "Plant and grow" model — once landed, code is local and modifiable
   - Use cases: component combinations, complex forms

3. **Pages (页面)**:
   - Similar to blocks but with route configuration
   - When combined with Arco Pro: automatic routing, i18n, state management
   - Use cases: specific scenario pages, complex mid-to-back-end pages

### Arco Pro Templates (中后台最佳实践)

Arco Pro ([pro.arco.design](https://pro.arco.design/)) is an out-of-the-box
enterprise application template:

**Features:**
- 16+ page templates covering: tables, lists, forms, dashboards, visualizations
- TypeScript throughout
- Dark mode with one-click toggle
- Built-in API mock solution
- Internationalization (i18n) support
- Flexible page color and layout configuration

**Multi-Architecture Support:**
- Next.js
- Vite
- Create React App (CRA)

Maximizes code reuse while supporting different build frameworks without
starting from scratch.

**Typical Page Templates:**
- Dashboard with data visualization
- Workplace overview
- Multi-tab data tables
- Search lists (articles, projects, applications)
- Card lists
- Basic/step/group forms
- Detail pages
- Result pages (success/fail)
- Error pages (403, 404, 500)
- User profile and settings

### Palette — Color Configuration Tool (色彩配置工具)

Available at [arco.design/palette](https://arco.design/palette):
- Visualizes all official Arco Design colors
- Online color adjustment using the Arco color algorithm
- Accessibility: WCAG contrast ratio testing
- Future integration with Design Lab for one-click theme sync

### Developer Toolchain (开发工具链)

- **Figma Toolbox**: Design/dev resources, color tools, icon upload, Code-to-Design
- **VSCode Plugin**: In-editor docs, visual material operations
- **Arco CLI**: Material creation and publishing scaffold
- **Webpack/Vite Plugins**: Theme application, tree-shaking, icon replacement
  ([arco-plugins](https://github.com/arco-design/arco-plugins))

---

## Comparison with Ant Design (与 Ant Design 对比)

Both Arco Design and Ant Design are enterprise-level React/Vue design systems
from major Chinese tech companies. Here is a structured comparison:

### Philosophy Differences (设计哲学差异)

| Aspect | Arco Design (ByteDance) | Ant Design (Ant Group/Alibaba) |
|--------|----------------------|-------------------------------|
| Core Philosophy | Pragmatic Romanticism (务实浪漫主义) | Natural (自然), Certain (确定), Meaningful (有意义), Growing (生长) |
| Tone | Clean, modern, minimalist | Formal, structured, comprehensive |
| Values | A·R·C·O (Agreement, Rhythm, Clear, Open) | Micro-certainty, macro-uncertainty |
| Design Language | Light, airy, efficiency-focused | Dense, information-rich, enterprise-formal |
| Target | Mid-to-back-end with aesthetic flexibility | Enterprise dashboards and admin systems |

### Component Differences (组件差异)

| Aspect | Arco Design | Ant Design |
|--------|------------|------------|
| Component Count | 67+ atomic components | 60+ components |
| Unique Components | VerificationCode, ResizeBox, InputTag | Tour, QRCode, Watermark, FloatButton, App |
| TypeScript | Full TypeScript, written in TS | Full TypeScript, written in TS |
| Style Solution | Less + CSS Variables | CSS-in-JS (cssinjs) since v5; Less in v4 |
| Form Validation | Built-in with flexible rules | Built-in with Ant Design Form |
| Table | Virtual scroll, drag-and-drop built-in | Virtual scroll via plugin |

### Token System Differences (令牌系统差异)

| Aspect | Arco Design | Ant Design |
|--------|------------|------------|
| Approach | Less variables + CSS custom properties | Design Tokens API (JS object) since v5 |
| Color Generation | 10-step gradient algorithm | 10-step algorithm (similar) |
| Customization | Design Lab visual platform | ConfigProvider `theme` prop |
| Dark Mode | CSS variable swap | Algorithm-based token transformation |
| Component Tokens | 1000+ Less variables | Structured component/alias/seed tokens |

### Ecosystem Differences (生态差异)

| Aspect | Arco Design | Ant Design |
|--------|------------|------------|
| NPM Downloads/week | ~36,600 | ~2,400,000 |
| GitHub Stars | ~5,500 | ~96,000+ |
| Framework Support | React, Vue 3, Mobile | React (primary), Vue (community) |
| Pro Template | Arco Pro (Next.js/Vite/CRA) | Ant Design Pro (Umi.js) |
| Design Tools | Design Lab, Palette, IconBox, Material Market | Ant Design Charts, ProComponents |
| Figma Resources | Official Figma, Sketch, Axure | Official Figma kit |
| Community | Growing, primarily Chinese | Massive, global |
| Documentation | Bilingual (EN/CN) | Bilingual (EN/CN) |

### When to Choose Which (选择建议)

**Choose Arco Design when:**
- Seeking cleaner, more modern visual aesthetic
- Need deep visual customization via Design Lab
- Using Vue 3 (official first-party support)
- Prefer Less/CSS Variables over CSS-in-JS
- Building ByteDance ecosystem products
- Want lighter bundle size

**Choose Ant Design when:**
- Need maximum community support and ecosystem
- Building large enterprise applications with complex requirements
- Want the ProComponents library for advanced data patterns
- Prefer CSS-in-JS approach for dynamic theming
- Need the extensive plugin ecosystem (Charts, ProTable, ProForm)

---

## Practical Application Guide (实践应用指南)

### Getting Started (快速开始)

**React**: `npm install @arco-design/web-react` — import components and `arco.css`
**Vue 3**: `npm install @arco-design/web-vue` — use `app.use(ArcoVue)` plugin pattern
**Dark Mode**: `document.body.setAttribute('arco-theme', 'dark')` for one-click toggle
**On-Demand**: Use `@arco-plugins/webpack-react` or `@arco-plugins/vite-react`

### Theming Best Practices (主题定制最佳实践)

1. **Start with Design Lab**: Configure global styles visually before custom CSS
2. **Use component-level tokens**: Leverage 1000+ variables instead of CSS overrides
3. **Test dark mode early**: Ensure custom styles work in both light and dark
4. **Version theme packages**: Publish themes as npm packages for team consistency
5. **Leverage ConfigProvider**: Scope themes to subtrees with `<ConfigProvider>`

### Enterprise Best Practices (企业最佳实践)

Based on ByteDance's internal experience with 4000+ projects:

1. **Component Composition**: Use atomic components as building blocks for
   business-specific composite components
2. **Material Market Integration**: Publish team-specific components to the
   Material Market for cross-project reuse
3. **Arco Pro as Foundation**: Start new admin projects from Arco Pro templates
   rather than from scratch
4. **Consistent Icon Management**: Use IconBox to maintain team icon libraries
5. **Design-Development Collaboration**: Use Design Lab as the source of truth
   for design tokens, consumed by both Figma and code

### Real-World Applications at ByteDance (字节跳动内部应用)

- **Volcengine Console (火山引擎控制台)**: 60%+ products built with Arco
- **Toutiao Creator Platform (头条号)**: Content creator tools
- **BytedEffects Mobile**: AI image creation demos using Arco Mobile
- **Starry (星夜)**: Intelligent site-building platform
- **Volcano Translate / Simultaneous Interpretation**: Landing pages and AI clients

---

## Future Roadmap (未来展望)

ByteDance envisions DesignOps (设计工程化) extending beyond components:
Chartspace (图表可视化), Figma Toolbox, BrandStore (品牌资源库), Fontmall (字体库),
and Design-to-Code automation — creating an end-to-end designer-developer pipeline.

---

## Cross-References (交叉参考)

### vs. Ant Design (蚂蚁设计)
See detailed comparison section above. Key differentiator: Arco emphasizes visual
lightness and Design Lab customization; Ant Design emphasizes comprehensive enterprise
patterns and massive ecosystem. Both use 10-step color algorithms and 24-column grids.

### vs. Material Design 3 (Google)
- Material uses Dynamic Color from content-derived palettes; Arco uses algorithmic 10-step gradients
- Arco is enterprise/admin-focused; Material targets consumer and cross-platform
- Both support theme customization (Design Lab vs. Material Theme Builder)

### vs. Apple HIG (Human Interface Guidelines)
- Apple HIG targets native platforms; Arco targets web enterprise applications
- Both emphasize clarity and consistency; both have icon platforms (SF Symbols / IconBox)
- Both value accessibility, with Arco providing contrast ratio testing tools

### vs. TDesign (Tencent) / Semi Design (ByteDance)
- TDesign: similar Chinese enterprise system, stronger WeChat Mini Program integration
- Semi Design: also from ByteDance (Douyin team), uses CSS-in-JS vs Arco's Less+CSS Vars
- Semi targets both C-end and B-end; Arco focuses on B-end (mid-to-back-end)

### Design Theory Connections (设计理论连接)

- **Norman/Nielsen Heuristics**: Arco's 8 principles directly echo usability heuristics
  (feedback, error prevention, consistency, recognition over recall)
- **Gestalt Principles**: Spacing system applies proximity, similarity for grouping
- **Atomic Design (Brad Frost)**: 67 atomic components → Material Market blocks → pages

---

## Key Resources (关键资源)

| Resource | URL |
|----------|-----|
| Official Website | [arco.design](https://arco.design/) |
| React Components | [arco.design/react](https://arco.design/react/docs/start) |
| Vue Components | [arco.design/vue](https://arco.design/vue/docs/start) |
| Design Lab | [arco.design/themes](https://arco.design/themes) |
| Material Market | [arco.design/material](https://arco.design/material) |
| IconBox | [arco.design/iconbox](https://arco.design/iconbox) |
| Palette Tool | [arco.design/palette](https://arco.design/palette) |
| Arco Pro | [pro.arco.design](https://pro.arco.design/) |
| GitHub (React) | [github.com/arco-design/arco-design](https://github.com/arco-design/arco-design) |
| GitHub (Vue) | [github.com/arco-design/arco-design-vue](https://github.com/arco-design/arco-design-vue) |
| GitHub (Color) | [github.com/arco-design/color](https://github.com/arco-design/color) |
| GitHub (Pro) | [github.com/arco-design/arco-design-pro](https://github.com/arco-design/arco-design-pro) |
| Figma UIKit | [Figma Component Library](https://www.figma.com/file/M66cTiLXHa4SVyZIlfY5Pb/arco-Design-System) |
| Figma Pro | [Figma Pro Template](https://www.figma.com/file/dp8okiO9c6tKdBmqv1m1R2/Arco-Design-Pro) |
| Figma Icons | [Figma Icons Library](https://www.figma.com/file/1ohmb16op4ogbI09ojLR5W/Arco-Design-Icons) |
| Sketch UIKit | [Sketch Download](https://unpkg.byted-static.com/byted/arco-config/1.0.8/sketch/ArcoDesign_Sketch_Design.sketch) |
| Axure UIKit | [Axure Download](https://unpkg.byted-static.com/byted/arco-config/1.0.8/axure/ArcoDesign_Axure_Component.rp) |
| Awesome Arco | [github.com/arco-design/awesome-arco](https://github.com/arco-design/awesome-arco) |
| NPM (React) | [@arco-design/web-react](https://www.npmjs.com/package/@arco-design/web-react) |
| NPM (Vue) | [@arco-design/web-vue](https://www.npmjs.com/package/@arco-design/web-vue) |
| NPM (Color) | [@arco-design/color](https://www.npmjs.com/package/@arco-design/color) |

---

*This knowledge file was compiled from official Arco Design documentation,
GitHub repositories, Chinese design community articles (优设网, 腾讯云开发者社区,
站酷ZCOOL), and comparative analysis with other design systems.
Study date: 2026-02-18.*
