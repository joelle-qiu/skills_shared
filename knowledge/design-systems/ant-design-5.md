# Ant Design 5 (蚂蚁设计)

> **Publisher**: Ant Group (蚂蚁集团), formerly Ant Financial (蚂蚁金服), part of Alibaba Group
> **Version**: Ant Design 5.x (released November 2022)
> **URL**: https://ant.design/
> **GitHub**: https://github.com/ant-design/ant-design
> **Ecosystem**: React (official), Vue (ant-design-vue), Angular (ng-zorro), Blazor, ClojureScript, and more
> **Study Date**: 2026-02-18

---

## Overview (概述)

Ant Design is the most widely adopted enterprise-level (B端/B-end) UI design system in the Chinese
tech ecosystem. Born out of Ant Financial's need to unify hundreds of internal enterprise products,
it evolved into a comprehensive design language (设计语言) that combines design principles, visual
specifications, component libraries, and best practices for building complex back-office and
data-intensive applications.

The core premise: **"每个人都追求快乐工作"** (Everyone pursues joyful work). Ant Design exists to
make enterprise software humane — reducing cognitive load, increasing efficiency, and creating
meaningful work experiences even in highly complex B-end scenarios.

Ant Design serves a massive ecosystem: used by Alibaba, Ant Group, Tencent, Baidu, Meituan, Didi,
Ele.me, and thousands of other companies. It is the second most popular React UI framework globally
and the dominant choice for Chinese enterprise applications.

---

## Design Philosophy (设计哲学)

Ant Design's design values serve as **internal standards for evaluating design quality** — they are
not surface-level guidelines but deep principles that inform every design and engineering decision.

### The Four Core Values (四大设计价值观)

#### 1. Natural (自然)

The digital world's rapid iteration makes products increasingly complex, yet human consciousness
and attention are limited. Pursuing natural interaction resolves this contradiction.

- **Natural user behavior (自然的用户行为)**: Fully understand the relationship between users,
  system roles, and task objectives. Contextually organize functions and services. Apply behavior
  analysis, AI, and sensor technology to assist users in making effective decisions, reducing extra
  operations and saving mental/physical resources.
- **Natural user cognition (自然的用户认知)**: ~80% of external information is received visually.
  Layout, colors, illustrations, icons should absorb laws of nature, reducing cognitive cost and
  creating authentic, smooth experiences. Opportunely adding other sensory channels (hearing, touch)
  creates richer product experiences.

> Reference: 追光者 — 自然设计价值观的前世今生 (https://zhuanlan.zhihu.com/p/44809866)

#### 2. Certain (确定性)

Interfaces are means, not purposes. Products should provide high certainty and low cooperative
entropy (协作熵).

- **User certainty (用户确定性)**: Maintain consistency across products, terminals, and systems.
  Consistent appearance and interaction reduces learning, cognitive, and operating costs.
- **Designer certainty (设计师确定性)**: More participants → higher cooperative entropy → lower
  efficiency. Provide simplified design rules, components, and patterns to reduce this entropy.
  - **Keep restraint (克制)**: Don't decide before understanding. Use minimal design elements.
    As Saint-Exupéry said: "Perfection is achieved not when there is nothing more to add, but
    when there is nothing left to take away."
  - **Object-oriented (面向对象)**: Abstract design rules as "objects" to enhance flexibility and
    maintainability while reducing subjective judgment.
  - **Modular design (模块化设计)**: Encapsulate complex/reusable parts with limited interfaces to
    reduce system complexity, improving reliability and maintainability.

#### 3. Meaningful (意义感)

Products exist to carry users' work missions, not designers' preferences. Design should be
user-centered and promote mission achievement.

- **Meaning of process (过程的意义)**: Moderate challenge, full devotion. Match task difficulty to
  user skill level. If not necessary, do not add entities. Let users focus on task achievement,
  not the interface. Allow continuous immersion in the flow of work (心流).
- **Meaning of result (结果的意义)**: Clear goals, immediate feedback. Decompose objectives along
  the use process. Provide appropriate feedback for each action. Use emotional design to pacify
  negative emotions and enhance positive ones.

#### 4. Growing (成长性)

Product capability growth accompanies user role evolution. Design with a developmental vision.

- **Man-Computer Symbiosis (人机共生)**: Users and systems grow together as a dynamic group.
  Ensure flexibility, inclusiveness, and vitality.
- **Value connection (价值连接)**: Product growth depends on user expansion; user growth depends
  on product capabilities. Establish system design thinking — connect product value to user needs
  across scenarios.

### Supporting Design Principles (辅助设计原则)

Beyond the four values, Ant Design applies these operational principles:

- **Proximity (亲密性)**: Related elements are grouped together
- **Alignment (对齐)**: Visual elements are aligned to create order
- **Contrast (对比)**: Important elements are differentiated through contrast
- **Repetition (重复)**: Consistent patterns reinforce recognition
- **Direct manipulation (直接操作)**: Users interact with objects directly
- **Stay on page (留在页面)**: Minimize context switches and full-page transitions
- **Provide invitation (提供邀请)**: Make affordances discoverable
- **Use transitions (使用过渡)**: Smooth state changes maintain spatial awareness
- **Immediate feedback (即时反馈)**: Every action gets a response

---

## Design Tokens (设计令牌)

Ant Design 5 introduced a revolutionary **Design Token Model** replacing v4's Less variables.
Design Tokens are the smallest elements affecting the theme — the atomic building blocks of the
visual system.

### Token Architecture (令牌架构)

The token system uses a three-layer derivation model:

```
Seed Token → (Algorithm) → Map Token → Alias Token → Component Token
```

#### Seed Token (种子令牌)
The origin of all design intent. Changing a seed token cascades changes throughout the system.
Key seed tokens include:

| Token | Default | Description |
|-------|---------|-------------|
| `colorPrimary` | `#1677ff` | Brand primary color (品牌主色) |
| `colorSuccess` | `#52c41a` | Success state color (成功色) |
| `colorWarning` | `#faad14` | Warning state color (警告色) |
| `colorError` | `#ff4d4f` | Error state color (错误色) |
| `colorInfo` | `#1677ff` | Information color (信息色) |
| `borderRadius` | `6` | Base border radius (基础圆角) |
| `fontSize` | `14` | Base font size (基础字号) |
| `wireframe` | `false` | Wireframe style toggle (线框风格) |
| `motion` | `true` | Animation toggle (动画开关) |

#### Map Token (梯度令牌)
Gradient variables derived from Seed Tokens via algorithms. Examples:
- `colorPrimaryBg` — light background derived from `colorPrimary`
- `colorPrimaryHover` — hover state derived from `colorPrimary`
- `colorPrimaryActive` — active state derived from `colorPrimary`

#### Alias Token (别名令牌)
Map Token aliases or specially processed Map Tokens for controlling common component styles:
- `colorLink` — link color
- `colorBgContainer` — container background
- `colorBorderSecondary` — secondary border color
- `colorTextDescription` — description text color

#### Component Token (组件令牌)
Per-component tokens for individual style customization without affecting other components.
Each component exposes its own tokens (e.g., Button has `colorPrimary`, `controlHeight`, etc.).

### Theme Algorithms (主题算法)

Three preset algorithms generate complete themes from Seed Tokens:

| Algorithm | Purpose | Usage |
|-----------|---------|-------|
| `theme.defaultAlgorithm` | Light theme (默认主题) | Default |
| `theme.darkAlgorithm` | Dark theme (暗色主题) | Dark mode |
| `theme.compactAlgorithm` | Compact theme (紧凑主题) | High-density displays |

Algorithms can be **combined** — e.g., dark + compact for a dense dark theme:

```tsx
<ConfigProvider
  theme={{
    algorithm: [theme.darkAlgorithm, theme.compactAlgorithm],
  }}
>
```

### Theme Configuration via ConfigProvider

```tsx
<ConfigProvider
  theme={{
    token: {
      colorPrimary: '#00b96b',
      borderRadius: 2,
      colorBgContainer: '#f6ffed',
    },
    components: {
      Button: {
        colorPrimary: '#00b96b',
        algorithm: true,
      },
    },
  }}
>
```

Key capabilities: dynamic switching at runtime, nested themes via ConfigProvider nesting,
component-level token overrides, `useToken()` hook for custom component consumption,
`getDesignToken()` for static access, and Zero Runtime mode (v6+) for pre-generated CSS.

---

### Color System (色彩系统)

Ant Design's color system operates at two levels:

#### System-Level Colors (系统级色彩)

Derived from natural scenes, abstracted through Ant Financial's technical aesthetics. The system
provides **12 base hues**, each expanded into **10 gradient levels** = **120 total colors**.

The 12 base hues: red, volcano, orange, gold, yellow, lime, green, cyan, blue, geekblue,
purple, magenta.

The color generation algorithm captures natural light variation patterns and can auto-generate
complete palettes from a single primary color.

**Brand color**: `#1677ff` (Daybreak Blue, 拂晓蓝) — the 6th level of the blue palette.
Changed from v4's `#1890ff` for better contrast and accessibility.

**Functional colors (功能色)**:
| Function | Color | Hex |
|----------|-------|-----|
| Success (成功) | Green | `#52c41a` |
| Warning (警告) | Gold | `#faad14` |
| Error (错误) | Red | `#ff4d4f` |
| Info (信息) | Blue | `#1677ff` |
| Link (链接) | Blue | `#1677ff` |

**Neutral colors (中性色)**: Based on transparency for compatibility with colored backgrounds.
Follow WCAG 2.0 for contrast ratios. Used for text, backgrounds, borders, dividers.

**Data visualization palette**: Based on AntV's principles of "effective, clear, accurate, beautiful."

**Programmatic usage**: `npm install @ant-design/colors` — provides all 12 palettes as JS arrays.

#### Product-Level Colors (产品级色彩)

Enterprise applications adopt a **restrained attitude toward color** (对色彩保持克制). Color
serves information delivery, operational guidance, and interactive feedback — never decoration.

### Typography System (排版系统)

Based on the design principle of **"dynamic order" (动态秩序的美感)**, combined with natural
logarithmic progression and musical temperament (五声音阶, pentatonic scale).

#### Font Family (字体家族)

System-native font stack: `-apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, 'Helvetica Neue',
Arial, 'Noto Sans', sans-serif` + emoji fonts. Use `font-variant-numeric: tabular-nums` for
vertically aligned numbers.

#### Base Font Size (基础字号)

**14px** — upgraded from v3's 12px based on 50cm reading distance and 0.3° optimal reading angle.

#### Font Scale (字阶) & Line Height (行高)

Inspired by the pentatonic scale, 10 sizes with corresponding line heights:

| Level | Size (px) | Line Height (px) | Usage |
|-------|-----------|-------------------|-------|
| 1 | 12 | 20 | Help text, annotations (辅助文字) |
| 2 | 14 | 22 | Body text — **base** (正文-基础) |
| 3 | 16 | 24 | Small title (小标题) |
| 4 | 20 | 28 | H4 heading |
| 5 | 24 | 32 | H3 heading |
| 6 | 30 | 38 | H2 heading |
| 7 | 38 | 46 | H1 heading |
| 8 | 46 | 54 | Display large |
| 9 | 56 | 64 | Display XL |
| 10 | 68 | 76 | Display XXL |

#### Font Weight (字重)

Principle of order, stability, and restraint:
- **Regular (400)**: Default body text
- **Medium (500)**: Emphasis, sub-headings
- **Semibold (600)**: Bold English, strong emphasis (used sparingly)

#### Font Color (字体颜色)

Following WCAG AAA (7:1 contrast ratio):
- Primary text: 85% opacity black
- Secondary text: 65% opacity black
- Disabled text: 25% opacity black

### Spacing System (间距系统)

Based on an **8px grid unit** (基础间距单元), matching even-number principles and mainstream
display devices.

Common spacing scale (multiples of 8): 8, 16, 24, 32, 40, 48, 56, 64, 72, 80...

This creates a dynamic rhythm similar to musical scales while maintaining visual consistency.

### Shadow System (阴影系统)

Shadows simulate physical distance between surfaces. The system defines **four height levels**:

| Layer | Height | Usage | Shadow Character |
|-------|--------|-------|-----------------|
| 0 | Ground | Input boxes, static elements | No shadow |
| 1 | Low | Card hover, interactive lift | Small, crisp |
| 2 | Medium | Dropdown panels, popover | Medium blur |
| 3 | High | Modal dialogs, drawers | Large, diffuse |

**Light source model**: Fixed light source height; shadow direction determined by relative position.
Four directional shadows: rightward (left navs/drawers), leftward (right navs/drawers),
upward (bottom toolbars), downward (most common — dropdowns, components).

V5 optimization: Reduced from v4's three-layer expression to **two layers** for cleaner appearance.

### Border Radius (圆角系统)

V5 upgraded from v4's uniform 2px to a **four-layer system**:

| Layer | Radius | Usage |
|-------|--------|-------|
| Small | 2px | Inline elements, tags |
| Base | 4px | Small containers, inputs |
| Medium | 6px | Buttons, cards (default) |
| Large | 8px | Large containers, modals |

This change supports the "relaxation" (放松) design direction — softer, more approachable
interfaces compared to v4's sharper aesthetic.

### Motion System (动效系统)

Three principles: **Natural (自然)** — animations follow physical laws (button press mimics foliage
on water); **Performant (高效)** — minimal transition time, disappearing faster than appearing;
**Concise (简洁)** — every animation must be justified; over-decoration frustrates users.

Animation serves four values: feedback, hierarchy definition, vividness, smooth interactions.
Implementation: [Ant Motion](https://motion.ant.design/). Disable via `token: { motion: false }`.

---

## Layout System (布局系统)

Inspired by architect Le Corbusier's spatial ethics, exploring **dynamic spatial order** (动态的
空间秩序) in UI design based on the principle of **"beauty of order" (秩序之美)**.

### Unified Design Board (统一画板尺寸)

Standard design board width: **1440px**. Unifying this within organizations minimizes
communication costs between designers and developers.

### Grid System (栅格系统)

**24-column grid** architecture. For a 1440px top-bottom layout:
- Content area width: 1168px
- Divided into 24 columns
- Fixed gutter width; columns flex with browser resize

Designer-engineer communication: define blocks by beginning/ending columns, deliver Gutter/Column
numbers, use even numbers, clearly define dynamic layout areas.

### Grid Unit & Responsive Breakpoints

**8px** base unit. Mainstream resolutions: 1920, 1440, 1366, 1280. Two standard adaptation patterns:
**Left-Right Layout (左右布局)** — fixed left nav + dynamic right area (most common for B-end);
**Top-Bottom Layout (上下布局)** — min margins, then central content scales.

Common spacing scale (all multiples of 8): 8, 16, 24, 32, 40, 48, 56, 64, 80, 96, 112, 120...

---

## Core Components (核心组件)

Ant Design 5 provides 60+ components organized by functional category.

### General (通用)

| Component | Chinese | Purpose |
|-----------|---------|---------|
| Button | 按钮 | Actions, commands, form submission |
| FloatButton | 悬浮按钮 | Global floating actions (NEW in v5, replaces BackTop) |
| Icon | 图标 | Semantic vector icons from @ant-design/icons |
| Typography | 排版 | Text display with copy, edit, ellipsis capabilities |

### Layout (布局)

| Component | Chinese | Purpose |
|-----------|---------|---------|
| Divider | 分割线 | Content separation |
| Flex | 弹性布局 | Flexbox wrapper (NEW in v5) |
| Grid (Row/Col) | 栅格 | 24-column responsive grid layout |
| Layout | 布局 | Page-level structure (Header, Sider, Content, Footer) |
| Space | 间距 | Uniform spacing between inline elements |

### Navigation (导航)

| Component | Chinese | Purpose |
|-----------|---------|---------|
| Anchor | 锚点 | Jump to specific page sections |
| Breadcrumb | 面包屑 | Hierarchical position indicator (recommended ≤3 levels) |
| Dropdown | 下拉菜单 | Contextual action menus |
| Menu | 导航菜单 | Site structure navigation (horizontal/vertical/inline) |
| Pagination | 分页 | Large dataset page navigation |
| Steps | 步骤条 | Workflow progress indicator |
| Tabs | 标签页 | Content categorization (basic/card/pill variants) |

### Data Entry (数据录入)

| Component | Chinese | Purpose |
|-----------|---------|---------|
| AutoComplete | 自动完成 | Input with suggestion dropdown |
| Cascader | 级联选择 | Multi-level linked selection |
| Checkbox | 多选框 | Multiple option selection |
| ColorPicker | 颜色选择器 | Color value input (NEW in v5) |
| DatePicker | 日期选择框 | Date/datetime/range selection |
| Form | 表单 | Data collection and validation |
| Input | 输入框 | Text input (single/multi-line/password/search) |
| InputNumber | 数字输入框 | Numeric value input with stepper |
| Mentions | 提及 | @-mention input |
| Radio | 单选框 | Single option selection |
| Rate | 评分 | Star rating input |
| Select | 选择器 | Dropdown single/multi selection |
| Slider | 滑动输入条 | Range value selection |
| Switch | 开关 | Binary toggle |
| TimePicker | 时间选择框 | Time value input |
| Transfer | 穿梭框 | Dual-list item transfer |
| TreeSelect | 树选择 | Hierarchical data selection |
| Upload | 上传 | File upload with drag support |

### Data Display (数据展示)

| Component | Chinese | Purpose |
|-----------|---------|---------|
| Avatar | 头像 | User/entity image representation |
| Badge | 徽标数 | Status indicator or count |
| Calendar | 日历 | Date display and selection |
| Card | 卡片 | Contained content display |
| Carousel | 走马灯 | Rotating content display |
| Collapse | 折叠面板 | Expandable content sections |
| Descriptions | 描述列表 | Key-value pair display |
| Empty | 空状态 | No-data placeholder |
| Image | 图片 | Image display with preview |
| List | 列表 | Ordered content display |
| Popover | 气泡卡片 | Rich content popup |
| QRCode | 二维码 | QR code generation (NEW post-v5 launch) |
| Segmented | 分段控制器 | Segmented control tabs |
| Statistic | 统计数值 | Numerical data display |
| Table | 表格 | Structured data display — the most critical B-end component |
| Tag | 标签 | Categorization markers |
| Timeline | 时间轴 | Chronological event display |
| Tooltip | 文字提示 | Hover text explanation |
| Tour | 漫游式引导 | Feature discovery guide (NEW in v5) |
| Tree | 树形控件 | Hierarchical data navigation |
| Watermark | 水印 | Content watermarking (NEW post-v5 launch) |

### Feedback (反馈)

| Component | Chinese | Purpose |
|-----------|---------|---------|
| Alert | 警告提示 | Inline contextual messages |
| Drawer | 抽屉 | Side panel for supplementary content |
| Message | 全局提示 | Lightweight global operation feedback |
| Modal | 对话框 | Focused interaction requiring user response |
| Notification | 通知提醒框 | System-level notifications (corner positioned) |
| Popconfirm | 气泡确认框 | Lightweight inline confirmation |
| Progress | 进度条 | Operation progress indicator |
| Result | 结果 | Operation outcome display page |
| Skeleton | 骨架屏 | Loading placeholder |
| Spin | 加载中 | Loading state indicator |

### Other (其他)

| Component | Chinese | Purpose |
|-----------|---------|---------|
| Affix | 固钉 | Element fixed positioning |
| App | 包裹组件 | Context wrapper for static methods |
| ConfigProvider | 全局化配置 | Global config (theme, locale, direction) |

---

## Enterprise Design Patterns (企业级设计模式)

### Navigation Patterns (导航模式)

**Side Navigation (侧边导航)**: Best for multi-level, operation-intensive B-end dashboards.
Extensible hierarchy, fixed positioning for quick access. Sensitive to screen width.

**Top Navigation (顶部导航)**: Best for landing pages and consumer-facing apps. Intuitive
top-down flow, but limited menu capacity and wastes vertical space on wide screens.

**Navigation design principles (导航设计原则)**:
- Users must always know their current position (当前位置感知)
- Support findability, efficiency, and multiple entry points
- Keep information architecture shallow, flat, and wide (浅、扁、宽)
- Support lateral moves, drill-down, return, and associative paths
- Minimize page transitions; maintain consistency
- Breadcrumb hierarchy recommended ≤3 levels

### Dashboard Design (仪表盘设计)

Ant Design Pro provides comprehensive dashboard patterns:
- **StatisticCard**: Key metric display with trend indicators
- **ProCard**: Flexible card layouts for data sections
- **Charts integration**: AntV/G2 for data visualization
- **PageContainer**: Standard page wrapper with breadcrumb and header

### Form Design Patterns (表单设计模式)

Enterprise forms are among the most complex B-end patterns:
- **ProForm**: Enhanced form with preset layouts and field types
- **StepsForm**: Multi-step wizard forms (分步表单)
- **ModalForm / DrawerForm**: Form in overlay containers
- **ProFormList**: Dynamic repeatable form sections
- **valueType system**: Pre-configured field renderers (amount, date, progress, etc.)
- **valueEnum**: Enum-based option configuration

### Table Design Patterns (表格设计模式)

The Table/ProTable is the cornerstone of B-end design:
- **ProTable**: Wraps Table with preset CRUD behaviors, eliminating boilerplate
- **EditableProTable**: Inline editing tables
- **DragSortTable**: Drag-to-reorder rows
- Standardized toolbar via `toolBarRender`
- Consistent action buttons via `headerTitle`
- Built-in pagination, filtering, column selection, batch operations
- Automatic data refresh on parameter change

### Detail Page Patterns (详情页模式)

- **ProDescriptions**: Structured key-value detail display
- **PageContainer**: Standard page frame with back navigation
- Tabbed detail sections for complex entities
- Action bar for status transitions

### Empty States (空状态)

The Empty component provides standardized no-data states:
- Default empty illustration
- Customizable image and description
- Action button for creation or guidance
- Simple mode for inline usage

### Error Handling (错误处理)

The Result component handles operation outcomes:
- Success, error, warning, info, 403, 404, 500 presets
- Customizable icon, title, subtitle, and actions
- Consistent error page experience

---

## B-End Design Best Practices (B端设计最佳实践)

### Information Density Management (信息密度管理)

Enterprise applications must balance data richness with cognitive load:
- Use the **compact algorithm** (`theme.compactAlgorithm`) for high-density displays
- Leverage ProTable's column toggling for user-controlled density
- Apply progressive disclosure — show summary, expand for detail
- Use Collapse, Tabs, and drawer patterns to manage information layers

### Complex Workflow Design (复杂工作流设计)

- **Steps component**: Guide users through multi-stage processes
- **StepsForm**: Combine workflow visualization with data collection
- Clear status indication at each stage (wait, process, finish, error)
- Support save-as-draft for long workflows
- Provide progress persistence across sessions

### Data-Intensive Interface Design (数据密集型界面设计)

- **Table virtualization**: Virtual scrolling for large datasets (v5.x enhancement)
- **Fixed columns/headers**: Maintain context while scrolling
- **Column customization**: Let users choose visible columns
- **Batch operations**: Select multiple rows for bulk actions
- **Export capabilities**: Data extraction for offline analysis
- **Advanced filtering**: Combined filter conditions with clear state display

### Permission and Role-Based UI (权限与角色化界面)

Ant Design Pro provides built-in permission patterns:
- Route-level access control (路由级权限控制)
- Component-level visibility (组件级可见性)
- Button-level permission (按钮级权限)
- Menu item filtering based on roles
- ConfigProvider for locale-aware permission messages

### Internationalization (国际化)

- **ConfigProvider locale**: Full i18n support for all components
- **RTL (right-to-left)**: Built-in bidirectional text support via CSS Logical Properties
- Date library agnostic: Day.js default, Moment.js via plugin
- Number formatting, currency, and calendar system support

---

## V5 Key Improvements (V5 核心改进)

### CSS-in-JS (cssinjs)

The most significant architectural change from v4 to v5:

| Aspect | v4 | v5 |
|--------|----|----|
| Styling | Less + CSS variables | CSS-in-JS (@ant-design/cssinjs) |
| Theme switching | Limited (color only) | Full dynamic switching at runtime |
| Multiple themes | Not supported | Nested ConfigProvider |
| Tree shaking | Required babel-plugin-import | Native, automatic |
| Bundle | CSS files included | No CSS files; styles generated on demand |
| Performance | Static CSS | Cache-optimized; same tokens share styles |

Benefits:
- No more Less dependency or less-loader configuration
- Dynamic theme switching without page reload
- Multiple simultaneous themes via nesting
- Better Tree Shaking — unused component styles are never generated
- Component-level style isolation

### Design Token System (设计令牌系统)

Replaced ~400 Less variables with a structured three-layer token model:
- **Seed → Algorithm → Map → Alias → Component** derivation chain
- Algorithms can be composed and customized
- Theme Editor tool for visual token debugging
- `useToken()` hook for programmatic access

### Visual Design Updates (视觉设计更新)

Three upgrade directions: **"more focus" (更聚焦)**, **"less distraction" (少干扰)**,
**"more relaxation" (更放松)**.

| Change | v4 | v5 |
|--------|----|----|
| Primary color | `#1890ff` | `#1677ff` |
| Border radius | 2px uniform | 2/4/6/8px layered |
| Shadows | 3 layers | 2 layers |
| Wireframes | Heavy | Reduced |
| Overall feel | Crisp, sharp | Softer, rounder, friendlier |

Navigation framework and nearly all components were de-linearized (去线性化).

### New Components in V5

| Component | Purpose |
|-----------|---------|
| FloatButton | Global floating action button (replaces BackTop) |
| Tour | Guided product feature discovery |
| ColorPicker | Color value selection |
| QRCode | QR code generation |
| Watermark | Content watermarking |
| Flex | Simplified flexbox layout |
| App | Context wrapper for static method consumers |
| Segmented | iOS-style segmented control |

### Technical Improvements (技术改进)

- **Day.js** replaces Moment.js (smaller, immutable)
- **CSS Logical Properties** for native RTL support (dropped IE 11)
- Browser minimum: Edge (IE 11 dropped)
- React 18 concurrent mode preparation
- Static methods (Message.error, etc.) deprecated in favor of hook-based usage
- `open` unified over `visible` for popup components (HTML spec alignment)
- `popupClassName` unified over `dropdownClassName`
- Component removals: Comment → compatibility package; PageHeader → ProComponents

---

## Practical Application Guide (实践应用指南)

### Getting Started (快速开始)

```bash
npm install antd
```

```tsx
import { Button, ConfigProvider } from 'antd';
const App = () => (
  <ConfigProvider>
    <Button type="primary">Hello Ant Design</Button>
  </ConfigProvider>
);
```

No CSS imports needed in v5 — styles load automatically via CSS-in-JS.

### Theme Customization Workflow (主题定制流程)

1. Define Seed Tokens (brand colors, border radius, font size)
2. Choose algorithm(s) (default / dark / compact / custom)
3. Override Map/Alias Tokens as needed for system-wide adjustments
4. Set Component Tokens for specific component styles
5. Use Theme Editor (https://ant.design/theme-editor) for visual tuning
6. Nest ConfigProvider for regional theme variations

### Ant Design Pro (企业级脚手架)

Complete enterprise application framework built on Umi (React framework with routing, plugins, SSR):
- **ProLayout**: Configurable side/top navigation with breadcrumb
- **ProComponents**: Template-level components (ProTable, ProForm, ProList, etc.)
- **State management**: dva (Redux-based), TypeScript, full i18n
- **Permission management**: Route, component, and button-level access control
- **Quality assurance**: Jest + React Testing Library, mock data support

### Ecosystem (生态系统)

| Project | Description |
|---------|-------------|
| antd | React component library (official) |
| ant-design-vue / ng-zorro-antd | Vue / Angular implementations |
| ant-design-mobile | Mobile component library |
| ant-design-pro / @ant-design/pro-components | Enterprise scaffold + advanced components |
| @ant-design/icons / @ant-design/colors | Icon library / color palette utilities |
| @ant-design/cssinjs | CSS-in-JS engine |
| AntV (G2, G6, L7, S2) | Data visualization suite |
| Ant Motion / dumi | Animation library / component docs tool |

---

## Cross-References (交叉参考)

### Comparison with Material Design 3

| Dimension | Ant Design 5 | Material Design 3 |
|-----------|-------------|-------------------|
| Target | Enterprise/B-end | Consumer/all platforms |
| Origin | Chinese tech ecosystem | Google |
| Token system | Seed → Map → Alias → Component | Reference → System → Component |
| Styling | CSS-in-JS | Multiple implementations |
| Layout grid | 24-column | 12-column |
| Color generation | Algorithmic from 12 hues | Dynamic Color from source image |
| Design values | Natural, Certain, Meaningful, Growing | Adaptive, Expressive, Personal |
| Information density | High (enterprise-optimized) | Medium (consumer-balanced) |
| Component count | 60+ (focused on B-end) | 30+ (focused on consumer) |

### Comparison with Apple HIG

| Dimension | Ant Design 5 | Apple HIG |
|-----------|-------------|-----------|
| Platform | Web-first | Native platform-first |
| Typography | System fonts, 14px base | SF Pro, dynamic type |
| Philosophy | Efficiency + certainty | Clarity + deference + depth |

### Comparison with Arco Design (字节跳动 ByteDance)

Both are Chinese B-end design systems. Ant Design has deeper ecosystem, more components, longer
history, and wider adoption. Arco Design is lighter-weight with newer architecture. Both support
React/Vue with design tokens. Ant Design has stronger Pro-level enterprise components.

### Connections to Design Theory

| Theorist | Connection to Ant Design |
|----------|------------------------|
| **Don Norman** (Emotional Design) | Meaningful value — three levels of processing; visceral/behavioral/reflective design in enterprise context |
| **Steve Krug** (Don't Make Me Think) | Certain value — reduce cognitive load; make interfaces self-evident |
| **Alan Cooper** (About Face) | Natural value — goal-directed design; understanding user roles and missions |
| **Jesse James Garrett** (Elements of UX) | Growing value — systematic layered design from strategy to surface |
| **Dieter Rams** (10 Principles) | "Less but better" aligns with Ant Design's restraint (克制) principle |
| **Gestalt Psychology** | Proximity, alignment, contrast, repetition principles directly referenced |
| **Csikszentmihalyi** (Flow) | Meaningful value — moderate challenge for work immersion (心流) |

---

## Key Takeaways for Designers (设计师要点)

1. **Restraint is core (克制是核心)**: Enterprise design is about removing, not adding. Every
   element must justify its existence.
2. **Consistency compounds (一致性会复利)**: Cross-product, cross-terminal consistency reduces
   learning costs exponentially as an ecosystem grows.
3. **Tokens over pixels (令牌优于像素)**: Think in design tokens, not absolute values. This enables
   systematic scaling and theme flexibility.
4. **Information architecture first (信息架构优先)**: Navigation and layout decisions determine
   80% of enterprise UX quality.
5. **Color with purpose (有目的的色彩)**: In B-end, color serves function (status, action, hierarchy)
   not decoration.
6. **Respect the 8px grid (尊重8像素栅格)**: Consistent spacing creates unconscious visual harmony.
7. **Design for the system, not the page (为系统设计, 不是为页面设计)**: Ant Design's modular
   approach ensures parts compose into coherent wholes.
8. **Happy work matters (快乐工作很重要)**: Even enterprise software users deserve emotional
   consideration and thoughtful interactions.

---

## Sources & Further Reading (来源与延伸阅读)

- Official Documentation: https://ant.design/
- Design Values (Chinese): https://ant.design/docs/spec/values-cn/
- Design Values (English): https://ant.design/docs/spec/values
- Color Specification: https://ant.design/docs/spec/colors
- Typography Specification: https://ant.design/docs/spec/font
- Layout Specification: https://ant.design/docs/spec/layout
- Shadow Specification: https://ant.design/docs/spec/shadow
- Motion Specification: https://ant.design/docs/spec/motion
- Theme Customization: https://ant.design/docs/react/customize-theme
- Theme Editor: https://ant.design/theme-editor
- Ant Design Pro: https://pro.ant.design/
- ProComponents: https://procomponents.ant.design/
- AntV Visualization: https://antv.antgroup.com/
- Ant Motion: https://motion.ant.design/
- V5 Release Announcement: https://medium.com/ant-design/ant-design-5-0-is-released-27b2552f14a3
- Color Palette Tool: @ant-design/colors on npm
- 自然设计价值观: https://zhuanlan.zhihu.com/p/44809866
