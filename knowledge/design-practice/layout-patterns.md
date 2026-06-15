# Layout Patterns — 布局模式知识库

## Metadata / 元数据

| Field | Value |
|-------|-------|
| Title | UI Layout Patterns Comprehensive Guide |
| Category | Design Practice — Layout & Spatial Systems |
| Study Date | 2026-02-18 |
| Sources | Smashing Magazine, NN/g, Toptal, Webflow, Ant Design, designsystems.com, UX Planet |
| Confidence | High — based on eye-tracking research, industry design systems, and peer-reviewed UX literature |

---

## 1. Core Philosophy / 核心哲学

### Layout Is the Skeleton of User Experience / 布局是用户体验的骨架

Layout is not decoration — it is the **structural foundation** upon which all interface meaning is built.
布局不是装饰——它是构建所有界面意义的**结构基础**。

Key principles / 核心原则:

- **Visual hierarchy drives comprehension** / 视觉层级驱动理解
  Users do not read; they scan. Layout determines what gets seen first, second, and never.
  用户不会阅读，他们只是扫描。布局决定了什么先被看到、其次被看到、以及永远不会被看到。

- **Space communicates relationships** / 空间传达关系
  The distance between elements is itself a message: proximity implies relatedness, distance implies separation.
  元素之间的距离本身就是一种信息：接近意味着相关，距离意味着分离。

- **Consistency builds trust** / 一致性建立信任
  A predictable spatial rhythm makes interfaces feel polished and trustworthy. Inconsistent spacing feels "cheap" (designsystems.com).
  可预测的空间节奏让界面显得精致可信。不一致的间距会让人觉得"廉价"。

- **Layout constrains and liberates** / 布局既约束又解放
  Good grid systems reduce design decisions while enabling infinite compositions — like music within a scale.
  好的网格系统减少设计决策，同时支持无限的组合——就像音阶中的音乐。

> "Length is not the problem — lack of rhythm is." — Christopher Butler
> "长度不是问题——缺乏节奏才是。"

---

## 2. Visual Scanning Patterns / 视觉扫描模式

Understanding how human eyes traverse a page is the foundation of effective layout design.
理解人眼如何遍历页面是有效布局设计的基础。

### 2.1 F-Pattern / F型模式

**What it is / 是什么:**
Users start at the top-left, read horizontally for the first few lines, then progressively read less horizontally, eventually scanning vertically down the left side — forming an "F" shape.
用户从左上角开始，先水平阅读前几行，然后逐渐减少水平阅读，最终沿左侧垂直扫描——形成"F"形。

**When it occurs / 何时出现:**
- Text-heavy pages (articles, blogs, documentation) / 文字密集页面
- Search results pages / 搜索结果页
- Desktop viewing (less pronounced on mobile) / 桌面浏览

**Key findings from eye-tracking (NN/g, Smashing Magazine):**
- Users spend **80% of time** viewing the left half of the page / 用户花80%时间看页面左半部分
- First 2-3 lines get the most horizontal attention / 前2-3行获得最多水平注意力
- F-pattern is a **fallback behavior** — it indicates the design failed to guide the user / F模式是一种回退行为——表明设计未能引导用户

**Design implications / 设计启示:**
- Front-load headings with keywords / 标题前置关键词
- Place critical information in the first two paragraphs / 关键信息放在前两段
- Use left-aligned navigation to aid wayfinding / 使用左对齐导航辅助寻路
- Break up long text with subheadings to shift toward Layer-Cake scanning / 用小标题打断长文本，转向层蛋糕扫描

```
┌──────────────────────────────────┐
│ ████████████████████████████████ │  ← First horizontal sweep
│ ██████████████████               │  ← Second (shorter) sweep
│ █████████████                    │  ← Third (even shorter) sweep
│ ██                               │
│ ██                               │  ← Vertical scan down left edge
│ ██                               │
└──────────────────────────────────┘
```

### 2.2 Z-Pattern / Z型模式

**What it is / 是什么:**
The eye moves: top-left → top-right → diagonally to bottom-left → bottom-right, forming a "Z".
眼睛移动路径：左上 → 右上 → 对角线到左下 → 右下，形成"Z"形。

**When it occurs / 何时出现:**
- Landing pages and marketing pages / 落地页和营销页
- Simple layouts with minimal text / 文字较少的简洁布局
- Pages with clear visual focal points / 有明确视觉焦点的页面

**Design implications / 设计启示:**
- Place logo/brand in top-left (first eye stop) / Logo放在左上角（第一个视觉停留点）
- Place primary CTA in top-right or bottom-right / 主要CTA放在右上或右下
- Use the diagonal for supporting content or imagery / 对角线用于辅助内容或图片
- Bottom-right is the **terminal area** — ideal for final CTA / 右下是终点区域——适合放最终CTA

```
┌──────────────────────────────────┐
│ ① Logo/Brand ──────→ ② Nav/CTA  │
│          ╲                       │
│            ╲   (diagonal scan)   │
│              ╲                   │
│ ③ Supporting ──────→ ④ Final CTA│
└──────────────────────────────────┘
```

### 2.3 Gutenberg Diagram / 古腾堡图

**What it is / 是什么:**
Divides the page into four quadrants based on natural reading gravity:
将页面分成四个象限，基于自然的阅读重力：

| | Left | Right |
|---|---|---|
| **Top** | Primary Optical Area (POA) 主要光学区 | Strong Fallow Area 强休耕区 |
| **Bottom** | Weak Fallow Area 弱休耕区 | Terminal Area 终点区 |

**Key insight / 关键洞察:**
- Reading gravity flows from POA (top-left) to Terminal Area (bottom-right) / 阅读重力从主光学区流向终点区
- The **strong fallow area** (top-right) and **weak fallow area** (bottom-left) receive minimal attention / 强休耕区和弱休耕区获得最少注意力
- Best for homogeneous, text-heavy content with uniform visual weight / 最适合视觉权重均匀的同质文本内容

**Design implications / 设计启示:**
- Place brand identity in POA / 品牌标识放在主光学区
- Place final call-to-action in Terminal Area / 最终行动召唤放在终点区
- Avoid critical content in fallow areas unless using visual disruption / 避免在休耕区放关键内容，除非使用视觉打断

### 2.4 Layer-Cake Pattern / 层蛋糕模式

**What it is / 是什么:**
Users scan **consistently across headings**, then make deliberate jumps into body text for details. The page appears as horizontal "layers" of headings separated by body text.
用户**一致地跨标题扫描**，然后有意识地跳入正文获取细节。页面呈现为标题水平"层"与正文交替。

**Why it matters / 为什么重要:**
According to NN/g, this is the **most effective scanning pattern** for finding key content details.
根据NN/g的研究，这是找到关键内容细节的**最有效扫描模式**。

**How to encourage it / 如何鼓励它:**
- Use clear, well-structured headings (H1 → H2 → H3) / 使用清晰、结构良好的标题层级
- Visually differentiate headings from body text (size, weight, color) / 视觉区分标题与正文
- Front-load headings with relevant keywords / 标题前置相关关键词
- Maintain consistent heading spacing / 保持一致的标题间距

```
┌──────────────────────────────────┐
│ ═══════ Section Heading ═══════  │  ← Eyes scan here
│   body text body text body text  │
│   body text body text            │
│ ═══════ Section Heading ═══════  │  ← Eyes scan here
│   body text body text body text  │
│ ═══════ Section Heading ═══════  │  ← Eyes scan here
│   body text body text body text  │
└──────────────────────────────────┘
```

### 2.5 Other Scanning Behaviors / 其他扫描行为

| Pattern / 模式 | Description / 描述 | Context / 场景 |
|---|---|---|
| **Commitment** / 承诺型 | Reading word-by-word / 逐字阅读 | Highly motivated users, older adults / 高度积极的用户、老年人 |
| **Spotted** / 斑点型 | Skipping text, fixating on links/dates/numbers / 跳过文本，聚焦链接/日期/数字 | Search tasks, scanning for specific data / 搜索任务，寻找特定数据 |
| **Bypassing** / 跳过型 | Skipping repeated first words / 跳过重复的首词 | Lists with common prefixes / 有共同前缀的列表 |
| **Marking** / 标记型 | Eyes fixed, content scrolling / 眼睛固定，内容滚动 | Mobile scrolling / 移动端滚动 |
| **Lawn-Mower** / 割草机型 | Left→right, drop, right→left in tables / 表格中左右交替扫描 | Data tables / 数据表格 |

### 2.6 Implications for Content Placement / 内容放置启示

| Position / 位置 | Attention Level / 注意力水平 | Best For / 最适合 |
|---|---|---|
| Top-left / 左上 | Highest / 最高 | Logo, brand, primary navigation / Logo、品牌、主导航 |
| Top-center / 上中 | High / 高 | Page title, search bar / 页面标题、搜索栏 |
| Top-right / 右上 | Medium-high / 中高 | User actions, account menu, CTA / 用户操作、账户菜单、CTA |
| Left side / 左侧 | Medium / 中等 | Side navigation, filters / 侧边导航、筛选器 |
| Center / 中心 | Variable / 不定 | Main content area / 主内容区 |
| Bottom-right / 右下 | Terminal focus / 终点聚焦 | Final CTA, submit button / 最终CTA、提交按钮 |
| Bottom-left / 左下 | Low / 低 | Secondary links, copyright / 次要链接、版权信息 |

---

## 3. Grid Systems / 网格系统

### 3.1 The 12-Column Grid / 12列网格

**The industry standard** used by Bootstrap, Material Design, Foundation, and most web frameworks.
**行业标准**，被 Bootstrap、Material Design、Foundation 和大多数 Web 框架使用。

**Why 12 columns / 为什么是12列:**
- 12 is highly divisible: 1, 2, 3, 4, 6, 12 — enabling halves, thirds, quarters, sixths / 12高度可整除
- Flexible enough for most layouts / 足够灵活满足大多数布局
- Well-established developer tooling / 完善的开发工具支持

**Typical specifications / 典型规格:**

| Property / 属性 | Desktop / 桌面 | Tablet / 平板 | Mobile / 移动 |
|---|---|---|---|
| Columns / 列数 | 12 | 8 | 4 |
| Gutter / 间距 | 24px | 16px-24px | 16px |
| Margin / 边距 | 24px-auto | 24px | 16px |
| Max content width / 最大内容宽度 | 1140-1200px | 720px | 100% |

**Common column combinations / 常见列组合:**

```
12-col grid divisions:
│ 12                                    │  → Full width / 全宽
│ 6          │ 6                        │  → Half / 二分之一
│ 4    │ 4    │ 4                       │  → Thirds / 三分之一
│ 3  │ 3  │ 3  │ 3                     │  → Quarters / 四分之一
│ 8              │ 4                    │  → Content + sidebar / 内容+侧栏
│ 3  │ 9                               │  → Nav + content / 导航+内容
│ 3  │ 6          │ 3                   │  → Centered content / 居中内容
```

### 3.2 The 24-Column Grid / 24列网格

**Used by enterprise design systems:** Ant Design, Arco Design, and many B-end (后台) applications.
**企业级设计系统使用：** Ant Design、Arco Design 和许多后台应用。

**Why 24 columns / 为什么是24列:**
- Evolved from 12-column to solve **information density problems** in enterprise apps / 从12列进化，解决企业应用中的信息密度问题
- Finer granularity for complex dashboards and data-heavy layouts / 更细的粒度适用于复杂仪表盘和数据密集布局
- Divisible by 2, 3, 4, 6, 8, 12 — even more layout combinations / 可被更多数整除——更多布局组合

**Ant Design specifications / Ant Design 规格:**
- Design board width: **1440px** / 设计稿宽度：1440px
- Content area: **1168px** divided into 24 columns / 内容区域：1168px 分为24列
- Base unit: **8px** (all spacing multiples of 8) / 基准单位：8px
- Gutter: fixed width, columns scale dynamically / 间距固定，列宽动态缩放

**Recommended content proportions / 推荐内容比例:**
- No more than **4 blocks** arranged horizontally / 水平方向不超过4个块
- Common proportions: 25%, 33.33%, 50%, 66.66% / 常用比例

**Designer-developer communication rules (Ant Design) / 设计师-开发沟通规则:**
1. Use beginning and ending columns to define blocks / 用起始列和结束列定义区块
2. Deliver critical numbers: gutter width, column width / 交付关键数值
3. Use even numbers consistently / 始终使用偶数
4. Clearly define dynamic layout areas / 明确定义动态布局区域

### 3.3 Flexible Grids vs Fixed Grids / 弹性网格 vs 固定网格

| Aspect / 方面 | Flexible Grid / 弹性网格 | Fixed Grid / 固定网格 |
|---|---|---|
| Column width / 列宽 | Percentage-based, scales with viewport / 百分比，随视口缩放 | Fixed pixel widths / 固定像素宽度 |
| Gutter / 间距 | Can be fixed or flexible / 可固定可弹性 | Fixed / 固定 |
| Best for / 最适合 | Responsive web apps / 响应式 Web 应用 | Print, fixed-width contexts / 打印、固定宽度场景 |
| Breakpoint behavior / 断点行为 | Smooth scaling between breakpoints / 断点间平滑缩放 | Jumps between fixed layouts / 在固定布局间跳跃 |

### 3.4 Gutter Width Standards / 间距宽度标准

| System / 系统 | Gutter (Desktop) | Gutter (Mobile) | Notes / 备注 |
|---|---|---|---|
| Bootstrap 5 | 24px (1.5rem) | 24px | Configurable via Sass / 可通过Sass配置 |
| Material Design | 24px | 16px | Uses 8px base unit / 使用8px基准单位 |
| Ant Design | 24px (typical) | 16px | Fixed gutter, dynamic columns / 固定间距，动态列宽 |
| CFPB Design System | 30px | 15px | Federal standard / 联邦标准 |
| Primer (GitHub) | 16px-24px | 16px | Flexible approach / 弹性方式 |

### 3.5 When to Break the Grid / 何时打破网格

Breaking the grid is a deliberate design choice, not an accident:
打破网格是刻意的设计选择，不是意外：

- **Hero sections** on landing pages — full-bleed images, overlapping elements / 落地页英雄区——全出血图片、重叠元素
- **Feature highlights** that need visual emphasis / 需要视觉强调的功能亮点
- **Artistic/brand expression** pages / 艺术/品牌表达页面
- **Never** break the grid in data-heavy enterprise UIs — consistency is paramount / **永远不要**在数据密集的企业UI中打破网格

---

## 4. Page Layout Archetypes / 页面布局原型

### 4.1 Dashboard / Data Page / 仪表盘/数据页

**Purpose / 目的:** Overview of business metrics, KPIs, system status at a glance.
一目了然地概览业务指标、KPI、系统状态。

**Layout structure / 布局结构:**

```
┌─────────────────────────────────────────────┐
│  Top Bar: App title, Search, User avatar     │
├───────┬─────────────────────────────────────┤
│       │  ┌──────┐ ┌──────┐ ┌──────┐ ┌────┐ │
│  Side │  │Metric│ │Metric│ │Metric│ │Met.│ │
│  Nav  │  │ Card │ │ Card │ │ Card │ │Card│ │
│       │  └──────┘ └──────┘ └──────┘ └────┘ │
│       │  ┌──────────────┐ ┌──────────────┐  │
│       │  │              │ │              │  │
│       │  │  Line Chart  │ │  Bar Chart   │  │
│       │  │              │ │              │  │
│       │  └──────────────┘ └──────────────┘  │
│       │  ┌──────────────────────────────┐   │
│       │  │  Data Table (recent items)    │   │
│       │  └──────────────────────────────┘   │
└───────┴─────────────────────────────────────┘
```

**Component mapping / 组件映射:**
- **Metric cards** (统计卡片): KPI value + trend indicator + comparison
- **Charts** (图表): Line, bar, pie, area for trend and distribution data
- **Data table** (数据表): Sortable, filterable recent entries
- **Side navigation** (侧边导航): Module-level navigation
- **Date range picker** (日期选择器): Global or per-widget time filtering

### 4.2 List Page / 列表页

**Purpose / 目的:** Browse, search, and filter a collection of entities.
浏览、搜索和筛选实体集合。

**Layout structure / 布局结构:**

```
┌─────────────────────────────────────────────┐
│  Breadcrumb > Module > List                  │
├─────────────────────────────────────────────┤
│  Page Title                    [+ Create]    │
├─────────────────────────────────────────────┤
│  ┌─ Filter Bar ──────────────────────────┐  │
│  │ Search... │ Status ▼ │ Date ▼ │ Reset │  │
│  └───────────────────────────────────────┘  │
│  ┌─ Table / List ────────────────────────┐  │
│  │ □ Name      │ Status │ Date  │ Action │  │
│  │ □ Item A    │ Active │ 02-18 │ Edit ⋯│  │
│  │ □ Item B    │ Draft  │ 02-17 │ Edit ⋯│  │
│  │ □ Item C    │ Active │ 02-16 │ Edit ⋯│  │
│  └───────────────────────────────────────┘  │
│  ┌─ Pagination ──────────────────────────┐  │
│  │ ← 1 2 3 ... 10 →    Total: 96 items  │  │
│  └───────────────────────────────────────┘  │
└─────────────────────────────────────────────┘
```

**Component mapping / 组件映射:**
- **Filter bar** (筛选栏): Search input + dropdown filters + reset button
- **Table** (表格): Sortable columns, row selection, inline actions
- **Batch actions** (批量操作): Appears when rows selected
- **Pagination** (分页): Page numbers + total count + page size selector
- **Create button** (创建按钮): Primary action, top-right position

### 4.3 Detail Page / 详情页

**Purpose / 目的:** Display comprehensive information about a single entity.
展示单个实体的完整信息。

**Layout structure / 布局结构:**

```
┌─────────────────────────────────────────────┐
│  Breadcrumb > List > Detail                  │
├─────────────────────────────────────────────┤
│  ┌─ Header ──────────────────────────────┐  │
│  │ Entity Name          [Edit] [Delete]  │  │
│  │ Status: Active  |  Created: 2026-02-18│  │
│  └───────────────────────────────────────┘  │
│  ┌─ Tab Navigation ─────────────────────┐   │
│  │ Overview │ History │ Related │ Config │   │
│  └──────────────────────────────────────┘   │
│  ┌─ Content Section ────────────────────┐   │
│  │ ┌── Basic Info ──┐  ┌── Details ───┐ │   │
│  │ │ Field: Value   │  │ Field: Value │ │   │
│  │ │ Field: Value   │  │ Field: Value │ │   │
│  │ └────────────────┘  └─────────────┘  │   │
│  │ ┌── Related Items ───────────────┐   │   │
│  │ │ Sub-table or card list          │   │   │
│  │ └────────────────────────────────┘   │   │
│  └──────────────────────────────────────┘   │
└─────────────────────────────────────────────┘
```

**Component mapping / 组件映射:**
- **Page header** (页头): Entity name + status badge + primary actions
- **Tab bar** (标签栏): Content section navigation
- **Description list** (描述列表): Label-value pairs for entity attributes
- **Sub-tables** (子表格): Related entities displayed inline
- **Action bar** (操作栏): Edit, delete, export actions

### 4.4 Form Page / 表单页

**Purpose / 目的:** Collect structured user input for creating or editing entities.
收集结构化用户输入，用于创建或编辑实体。

**Layout structure / 布局结构:**

```
┌─────────────────────────────────────────────┐
│  Breadcrumb > Module > Create/Edit           │
├─────────────────────────────────────────────┤
│  Page Title                                  │
│  ┌─ Form Group: Basic Info ──────────────┐  │
│  │  Label         [  Input field       ] │  │
│  │  Label         [  Input field       ] │  │
│  │  Label         [  Select  ▼         ] │  │
│  └───────────────────────────────────────┘  │
│  ┌─ Form Group: Details ─────────────────┐  │
│  │  Label         [  Textarea          ] │  │
│  │  Label         [  Date picker       ] │  │
│  │  Label         [  Upload area       ] │  │
│  └───────────────────────────────────────┘  │
│  ┌─ Form Group: Configuration ───────────┐  │
│  │  Label         (○ Option A ○ Option B)│  │
│  │  Label         [✓] Checkbox option    │  │
│  └───────────────────────────────────────┘  │
│  ┌─ Validation Messages ────────────────┐   │
│  │  ⚠ Field X is required               │   │
│  └──────────────────────────────────────┘   │
│  ┌─ Action Bar ──────────────────────────┐  │
│  │            [Cancel]    [Submit / Save] │  │
│  └───────────────────────────────────────┘  │
└─────────────────────────────────────────────┘
```

**Design guidelines / 设计指南:**
- Group related fields using **proximity** and visual separators / 使用接近性和视觉分隔符分组相关字段
- 12-field limit per visible group (3 groups × 4 fields feels manageable) / 每个可见组不超过12个字段
- Labels: top-aligned for scanning speed, left-aligned for dense forms / 标签：顶部对齐加快扫描，左对齐适用于密集表单
- Validation: inline, real-time preferred over submit-time / 验证：内联实时优于提交时
- Submit button in **Terminal Area** (bottom-right per Gutenberg) / 提交按钮放在终点区域

### 4.5 Settings Page / 设置页

**Purpose / 目的:** Configure application preferences and account settings.
配置应用偏好设置和账户设置。

**Layout structure / 布局结构:**

```
┌─────────────────────────────────────────────┐
│  Settings                                    │
├──────────┬──────────────────────────────────┤
│          │ ┌─ Section: Profile ──────────┐  │
│ General  │ │  Avatar      [Change]       │  │
│ Profile  │ │  Name        [  John Doe  ] │  │
│ Security │ │  Email       [  j@mail.co ] │  │
│ Notif.   │ └────────────────────────────┘  │
│ Billing  │ ┌─ Section: Preferences ─────┐  │
│ API      │ │  Dark Mode     [━━●]  On    │  │
│          │ │  Language       [English ▼]  │  │
│          │ │  Timezone       [UTC+8   ▼]  │  │
│          │ └────────────────────────────┘  │
│          │          [Save Changes]         │
└──────────┴──────────────────────────────────┘
```

**Component mapping / 组件映射:**
- **Left navigation** (左侧导航): Settings category list (vertical tabs)
- **Section cards** (分组卡片): Grouped toggles, inputs, selectors
- **Toggle switches** (开关): Binary on/off preferences
- **Save button** (保存按钮): Persistent or per-section

### 4.6 Content / Article Page / 内容/文章页

**Purpose / 目的:** Long-form reading optimized for comprehension and comfort.
为理解和舒适度优化的长篇阅读。

**Layout structure / 布局结构:**

```
┌─────────────────────────────────────────────┐
│  ┌─ Article Header ─────────────────────┐   │
│  │ Title (large, prominent)              │   │
│  │ Author • Date • Read time • Tags      │   │
│  └──────────────────────────────────────┘   │
│     ┌─ Hero Image ───────────────────┐      │
│     │                                 │      │
│     └─────────────────────────────────┘      │
│     ┌─ Article Body ─────────┐ ┌─ TOC ─┐   │
│     │ ## Heading              │ │ • H2   │   │
│     │ Paragraph text that is  │ │ • H2   │   │
│     │ comfortable to read at  │ │   • H3 │   │
│     │ 50-75 chars per line.   │ │ • H2   │   │
│     │ ## Heading              │ │        │   │
│     │ More paragraph text ... │ │        │   │
│     └─────────────────────────┘ └───────┘   │
│  ┌─ Author Bio + Related Articles ──────┐   │
│  └──────────────────────────────────────┘   │
└─────────────────────────────────────────────┘
```

**Typography guidelines / 排版指南:**
- Optimal line length: **50-75 characters** / 最佳行长：50-75个字符
- Body font size: **16-18px** minimum / 正文字号：最小16-18px
- Line height: **1.5-1.8** for body text / 行高：正文1.5-1.8
- Content width: **680-800px** for readability / 内容宽度：680-800px适合阅读

### 4.7 Landing / Marketing Page / 落地/营销页

**Purpose / 目的:** Convert visitors through persuasion and clear value proposition.
通过说服和清晰的价值主张转化访客。

**Layout structure / 布局结构:**

```
┌─────────────────────────────────────────────┐
│  Nav: Logo    Features  Pricing    [Sign Up] │
├─────────────────────────────────────────────┤
│  ┌─ Hero Section ────────────────────────┐  │
│  │   Main Headline (large, bold)         │  │
│  │   Sub-headline / value proposition    │  │
│  │       [Primary CTA]  [Secondary]      │  │
│  │               Hero Image / Video      │  │
│  └───────────────────────────────────────┘  │
│  ┌─ Social Proof ────────────────────────┐  │
│  │  "Used by 10,000+" │ Logo │ Logo │ Logo│  │
│  └───────────────────────────────────────┘  │
│  ┌─ Features Section (3-col grid) ───────┐  │
│  │  ┌─────┐  ┌─────┐  ┌─────┐           │  │
│  │  │Icon │  │Icon │  │Icon │           │  │
│  │  │Title│  │Title│  │Title│           │  │
│  │  │Desc │  │Desc │  │Desc │           │  │
│  │  └─────┘  └─────┘  └─────┘           │  │
│  └───────────────────────────────────────┘  │
│  ┌─ Testimonials ────────────────────────┐  │
│  │  Quote + Avatar + Name + Company       │  │
│  └───────────────────────────────────────┘  │
│  ┌─ Pricing Section ────────────────────┐   │
│  │  Plan A  │  Plan B (featured)  │ Plan C│  │
│  └──────────────────────────────────────┘   │
│  ┌─ Final CTA ──────────────────────────┐   │
│  │     Ready to start?  [Sign Up Free]   │   │
│  └──────────────────────────────────────┘   │
│  Footer: Links │ Social │ Legal             │
└─────────────────────────────────────────────┘
```

**Design principles / 设计原则:**
- Use **Z-pattern** layout — eye moves from hero to features to CTA / 使用Z型布局
- Alternate visual rhythm: text-left/image-right, then flip / 交替视觉节奏
- Each section has a single, clear purpose / 每个区域有一个清晰的目的
- Repeat CTA multiple times throughout the page / 在整个页面中重复CTA

### 4.8 Empty States & Error Pages / 空状态和错误页

**Purpose / 目的:** Guide users when there is no data or something has gone wrong.
在没有数据或出错时引导用户。

**Empty state components / 空状态组件:**
- Illustration or icon (friendly, not alarming) / 插图或图标（友好，不令人紧张）
- Clear explanation of why it's empty / 清晰解释为什么是空的
- Actionable next step (e.g., "Create your first project") / 可操作的下一步
- For first-time users: onboarding guidance / 对新用户：引导指引

**Error page components / 错误页组件:**
- Error code and human-readable message / 错误代码和人类可读信息
- Suggestions for resolution / 解决建议
- Link back to home or previous page / 返回首页或上一页的链接
- Search bar for finding content / 搜索栏

---

## 5. Responsive Design Patterns / 响应式设计模式

### 5.1 Breakpoint Standards / 断点标准

**Common breakpoint system / 通用断点系统:**

| Name / 名称 | Range / 范围 | Columns / 列数 | Typical Devices / 典型设备 |
|---|---|---|---|
| xs (Extra Small) | 0 – 575px | 4 | Small phones / 小屏手机 |
| sm (Small) | 576 – 767px | 4 | Large phones / 大屏手机 |
| md (Medium) | 768 – 991px | 8 | Tablets / 平板电脑 |
| lg (Large) | 992 – 1199px | 12 | Small desktops / 小屏桌面 |
| xl (Extra Large) | 1200 – 1599px | 12 | Standard desktops / 标准桌面 |
| xxl (2X Large) | 1600px+ | 12 | Large monitors / 大屏显示器 |

**Framework-specific breakpoints / 框架特定断点:**

| Framework / 框架 | xs | sm | md | lg | xl | xxl |
|---|---|---|---|---|---|---|
| Bootstrap 5 | <576 | ≥576 | ≥768 | ≥992 | ≥1200 | ≥1400 |
| Ant Design | — | ≥576 | ≥768 | ≥992 | ≥1200 | ≥1600 |
| Tailwind CSS | — | ≥640 | ≥768 | ≥1024 | ≥1280 | ≥1536 |
| Material Design | — | — | — | — | — | Adaptive |

**Mobile-first approach / 移动优先方法:**
Start with mobile styles as defaults, then add media queries for progressively larger screens. Over 54% of global web traffic comes from mobile devices.
以移动端样式为默认值，然后为更大屏幕添加媒体查询。超过54%的全球网页流量来自移动设备。

### 5.2 Column Collapsing Strategy / 列折叠策略

```
Desktop (12-col):    │ 3 │ 3 │ 3 │ 3 │     → 4 across / 四列并排
Tablet  (8-col):     │  4  │  4  │          → 2 across / 两列并排
                     │  4  │  4  │          → items wrap / 项目换行
Mobile  (4-col):     │    4    │            → 1 across / 单列
                     │    4    │            → items stack / 项目堆叠
                     │    4    │
                     │    4    │
```

### 5.3 Navigation Adaptation / 导航适配

| Desktop / 桌面 | Tablet / 平板 | Mobile / 移动 |
|---|---|---|
| Horizontal top nav / 水平顶部导航 | Collapsed horizontal nav / 折叠水平导航 | Hamburger menu / 汉堡菜单 |
| Side navigation (persistent) / 侧边导航（常驻） | Side nav (collapsible) / 侧边导航（可折叠） | Bottom tab bar / 底部标签栏 |
| Mega menu on hover / 悬浮大型菜单 | Dropdown on tap / 点击下拉 | Full-screen overlay / 全屏遮罩 |
| Breadcrumb trail / 面包屑 | Truncated breadcrumb / 截断面包屑 | Back arrow / 返回箭头 |

### 5.4 Multi-Column → Single Column Stacking / 多列到单列堆叠

**Strategy / 策略:**

1. **Content priority shifting** / 内容优先级转移:
   On mobile, reorder content blocks by importance, not by desktop position.
   在移动端，按重要性重新排列内容块，而不是按桌面位置。

2. **Progressive disclosure** / 渐进式展示:
   Hide secondary information behind expandable sections on smaller screens.
   在小屏幕上将次要信息隐藏在可展开区域中。

3. **Component adaptation** / 组件适配:
   - Tables → Cards or expandable rows / 表格 → 卡片或可展开行
   - Horizontal tabs → Scrollable tabs or accordion / 水平标签 → 可滚动标签或手风琴
   - Multi-step forms → One step per screen / 多步表单 → 每屏一步
   - Side-by-side comparison → Stacked or swipeable / 并排对比 → 堆叠或可滑动

### 5.5 Touch-Friendly Adaptations / 触控友好适配

| Element / 元素 | Desktop / 桌面 | Mobile / 移动 |
|---|---|---|
| Tap target size / 触控目标尺寸 | 24px minimum | **44×44px minimum** (Apple HIG) / 48×48dp (Material) |
| Hover states / 悬停状态 | Available / 可用 | N/A — use pressed states / 不适用——使用按下状态 |
| Tooltips / 工具提示 | On hover / 悬停时 | Long press or inline text / 长按或内联文本 |
| Scrolling / 滚动 | Scroll + click / 滚动+点击 | Swipe gestures / 滑动手势 |
| Context menus / 右键菜单 | Right click / 右键 | Long press / 长按 |
| Input methods / 输入方式 | Physical keyboard / 物理键盘 | Virtual keyboard — account for viewport shift / 虚拟键盘——需考虑视口偏移 |

### 5.6 Responsive Layout Strategies / 响应式布局策略

| Strategy / 策略 | Description / 描述 | Best For / 最适合 |
|---|---|---|
| **Adaptive** / 自适应 | Entirely different layouts per device / 不同设备完全不同的布局 | Tailored experiences, native apps / 定制体验、原生应用 |
| **Responsive** / 响应式 | Fluid layout that scales with viewport / 随视口缩放的流式布局 | Web apps, most websites / Web应用、大部分网站 |
| **Strict/Fixed** / 固定 | Does not flex — requires horizontal scroll / 不缩放——需要水平滚动 | Data tables, complex charts / 数据表、复杂图表 |

---

## 6. Information Density Management / 信息密度管理

### 6.1 Whitespace as a Design Element / 留白作为设计元素

Whitespace is not "empty" — it is an **active design element** that:
留白不是"空的"——它是一个**主动的设计元素**：

- **Groups related items** (Gestalt proximity) / 将相关项目分组
- **Creates visual hierarchy** / 创建视觉层级
- **Improves readability** and reduces cognitive load / 提高可读性并减少认知负荷
- **Adds emphasis** without making elements bigger or brighter / 不用放大或加亮即可增加强调
- **Communicates brand quality** — luxury brands use generous space / 传达品牌品质——奢侈品牌使用大量留白

> Start with generous whitespace and remove only when density is needed.
> 从大量留白开始，只在需要密度时才减少。

### 6.2 The 4-Point / 8-Point Spacing System / 4点/8点间距系统

**Base unit: 4px** (with 8px as the primary increment)
基准单位：4px（以8px为主要增量）

**Scale / 间距阶梯:**

| Token / 标记 | Value / 值 | Usage / 用途 |
|---|---|---|
| space-xxs | 4px | Icon-to-label gap, tight inline elements / 图标与标签间距 |
| space-xs | 8px | Related items within a component / 组件内相关项目 |
| space-sm | 12px | Form field internal padding / 表单字段内部填充 |
| space-md | 16px | Default component spacing / 默认组件间距 |
| space-lg | 24px | Section padding, card padding / 区块填充、卡片填充 |
| space-xl | 32px | Between major sections / 主要区块之间 |
| space-xxl | 48px | Page-level section separation / 页面级区块分隔 |
| space-xxxl | 64px | Hero/header vertical padding / 英雄区/头部垂直填充 |

**Why multiples of 4/8 / 为什么是4/8的倍数:**
- Scales cleanly across device pixel ratios (1x, 1.5x, 2x, 3x) / 在不同设备像素比下干净缩放
- Even numbers avoid sub-pixel rendering issues / 偶数避免亚像素渲染问题
- Matches mainstream display devices (Ant Design principle) / 匹配主流显示设备

### 6.3 Comfortable vs Compact Density / 舒适模式 vs 紧凑模式

| Aspect / 方面 | Comfortable / 舒适 | Compact / 紧凑 |
|---|---|---|
| Row height / 行高 | 48-56px | 32-40px |
| Padding / 填充 | 16-24px | 8-12px |
| Font size / 字号 | 14-16px | 12-13px |
| Best for / 最适合 | Consumer apps, reading / 消费者应用、阅读 | Enterprise dashboards, data tables / 企业仪表盘、数据表 |
| User type / 用户类型 | Casual users / 普通用户 | Power users, daily operators / 高级用户、日常操作者 |

### 6.4 B-End vs C-End Density / B端 vs C端信息密度

**Enterprise B-end (后台/企业级) — Higher density acceptable:**
- Users are trained, visit daily, need efficiency / 用户经过培训，每天使用，需要效率
- More information on screen = fewer clicks = faster workflow / 更多信息在屏幕上 = 更少点击 = 更快工作流
- Examples: ERP systems, CRM dashboards, financial platforms / 例如：ERP系统、CRM仪表盘、金融平台
- Ant Design, Arco Design optimize for this context / Ant Design、Arco Design 为此场景优化

**Consumer C-end (前台/消费级) — More whitespace needed:**
- Users are untrained, visit occasionally, need clarity / 用户未经培训，偶尔访问，需要清晰
- Whitespace reduces cognitive burden and creates trust / 留白减少认知负担并建立信任
- Examples: e-commerce, social media, SaaS onboarding / 例如：电商、社交媒体、SaaS引导
- Apple, Airbnb exemplify generous spacing / Apple、Airbnb 是大量留白的典范

### 6.5 Progressive Disclosure / 渐进式展示

For complex information, **don't show everything at once** / 对于复杂信息，**不要一次展示全部**：

- **Level 1**: Summary view — key metrics, titles, statuses / 摘要视图——关键指标、标题、状态
- **Level 2**: Expanded details — click/tap to reveal / 展开详情——点击/轻触展开
- **Level 3**: Full detail page — navigate for complete information / 完整详情页——导航获取完整信息

**Implementation patterns / 实现模式:**
- Expandable table rows / 可展开表格行
- Accordion sections / 手风琴区块
- Tooltip / popover for auxiliary details / 提示/弹出框用于辅助详情
- "Show more" / "View all" links / "显示更多" / "查看全部" 链接
- Step-by-step wizards for complex forms / 分步向导用于复杂表单

---

## 7. Gestalt Principles in Layout / 格式塔原则在布局中的应用

### 7.1 Proximity / 接近性

**Principle / 原则:** Elements placed close together are perceived as belonging to the same group.
彼此靠近放置的元素被感知为属于同一组。

**Application in layout / 布局应用:**
- Group related form fields together with tight spacing / 用紧凑间距将相关表单字段分组
- Separate unrelated sections with larger whitespace / 用更大的留白分隔无关区块
- Position labels close to their corresponding inputs / 标签紧靠对应的输入框
- Header text closer to its section than to preceding section / 标题文本更靠近其所属区块而非上一区块

**NN/g finding / NN/g 发现:**
Proximity can **overpower** competing visual cues like color or shape. Misplaced proximity (grouping unrelated items) causes users to misinterpret functionality.
接近性可以**压倒**颜色或形状等竞争性视觉线索。错误的接近性会导致用户误解功能。

**Responsive caveat / 响应式注意事项:**
On smaller screens, column stacking may **destroy proximity relationships**. Elements that were side-by-side on desktop become far apart on mobile. Test and adjust grouping at every breakpoint.
在小屏幕上，列堆叠可能**破坏接近性关系**。桌面端并排的元素在移动端可能相距很远。

### 7.2 Similarity / 相似性

**Principle / 原则:** Elements that look alike are perceived as having the same function.
看起来相似的元素被认为具有相同功能。

**Application in layout / 布局应用:**
- All primary buttons share the same color, size, border-radius / 所有主要按钮共享相同颜色、大小、圆角
- All card components maintain consistent styling / 所有卡片组件保持一致样式
- Navigation items share visual treatment / 导航项共享视觉处理
- Status badges use consistent color coding / 状态标签使用一致的颜色编码

### 7.3 Continuity / 连续性

**Principle / 原则:** The eye follows the smoothest path and tends to perceive a continuation of direction.
眼睛沿最平滑的路径移动，倾向于感知方向的延续。

**Application in layout / 布局应用:**
- Align elements along clear axes (horizontal/vertical) / 沿清晰轴线对齐元素
- Use visual flow lines to guide attention (arrows, progress bars) / 使用视觉流线引导注意力
- Step-by-step processes displayed in linear flow / 分步流程以线性流展示
- Timeline components leverage horizontal continuity / 时间线组件利用水平连续性

### 7.4 Closure / 闭合性

**Principle / 原则:** The brain fills in missing parts to perceive a complete shape.
大脑填补缺失部分以感知完整形状。

**Application in layout / 布局应用:**
- Card components don't need full borders — subtle shadows create implied boundaries / 卡片组件不需要完整边框——微妙的阴影创建隐含边界
- Container areas implied by background color differences / 通过背景色差异暗示容器区域
- Cropped images at carousel edges imply there's more content / 轮播图边缘的裁切图片暗示有更多内容
- Grid layouts with consistent alignment create implied structure / 一致对齐的网格布局创建隐含结构

### 7.5 Figure/Ground / 图底关系

**Principle / 原则:** The eye differentiates an object (figure) from its surrounding area (ground).
眼睛区分对象（图）与其周围区域（底）。

**Application in layout / 布局应用:**
- Modal dialogs as figure against a dimmed background / 模态对话框作为图，暗淡的背景作为底
- Elevated cards (with shadow) as figure on flat page / 带阴影的悬浮卡片作为图
- Dropdown menus appearing above the page content / 下拉菜单出现在页面内容之上
- Toast/notification overlays as figure / Toast/通知覆盖层作为图
- Z-axis layering: overlay (figure) → content (middle) → background (ground) / Z轴分层

### 7.6 Common Region / 共同区域

**Principle / 原则:** Elements within a shared boundary are perceived as grouped.
共享边界内的元素被感知为一组。

**Application in layout / 布局应用:**
- Cards and panels with borders or background color / 带边框或背景色的卡片和面板
- Form sections within fieldsets / 字段组中的表单区块
- Toolbar groups separated by dividers / 被分隔线分隔的工具栏组
- Navigation sections with distinct backgrounds / 具有不同背景的导航区块

---

## 8. Common Layout Anti-patterns / 常见布局反模式

### 8.1 Overcrowded Pages / 页面过度拥挤

**Problem / 问题:** Too many elements competing for attention, no clear hierarchy.
太多元素争夺注意力，没有清晰的层级。

**Symptoms / 症状:**
- Users feel overwhelmed and leave / 用户感到不知所措而离开
- Everything "looks the same" — nothing stands out / 一切"看起来一样"——没有突出的
- High bounce rate, low task completion / 高跳出率，低任务完成率

**Fix / 修复:** Apply progressive disclosure; use whitespace generously; establish clear visual hierarchy with size, color, and position.
应用渐进式展示；大量使用留白；通过大小、颜色和位置建立清晰的视觉层级。

### 8.2 Inconsistent Spacing / 间距不一致

**Problem / 问题:** Random spacing values (15px here, 17px there, 22px elsewhere).
随机的间距值（这里15px，那里17px，别处22px）。

**Symptoms / 症状:**
- Design feels "off" without users being able to articulate why / 设计感觉"不对"但用户说不出原因
- Breaks perceived visual rhythm and trust / 打破感知到的视觉节奏和信任
- Harder for developers to implement consistently / 开发者难以一致实现

**Fix / 修复:** Adopt 4px/8px spacing system. Use design tokens. Enforce spacing scale in both design files and code.
采用4px/8px间距系统。使用设计标记。在设计文件和代码中强制执行间距阶梯。

### 8.3 Unclear Hierarchy / 层级不清

**Problem / 问题:** All elements have similar visual weight — nothing guides the eye.
所有元素具有相似的视觉权重——没有任何东西引导视线。

**Symptoms / 症状:**
- Users don't know where to look first / 用户不知道先看哪里
- CTA buttons don't stand out / CTA按钮不突出
- Users miss important information / 用户遗漏重要信息

**Fix / 修复:** Use size, color contrast, position (top-left primary optical area), and whitespace to create 3 clear hierarchy levels: primary → secondary → tertiary.
使用大小、颜色对比、位置（左上主光学区）和留白创建3个清晰的层级：主要 → 次要 → 第三级。

### 8.4 Broken Responsive Grouping / 响应式分组断裂

**Problem / 问题:** Elements that were meaningfully grouped on desktop become separated on mobile due to column stacking.
桌面端有意义分组的元素在移动端由于列堆叠而分离。

**Example (NN/g):** Transport for London's desktop layout shows two related low-emission zone links side by side. On mobile, they stack far apart, and users never discover the second one.
例如：伦敦交通局的桌面布局将两个相关的低排放区链接并排显示。在移动端，它们相距很远，用户永远不会发现第二个。

**Fix / 修复:** Test grouping relationships at every breakpoint. Consider wrapping related items in shared containers that maintain proximity during reflow.
在每个断点测试分组关系。考虑将相关项目包裹在共享容器中以在重排时保持接近性。

### 8.5 Mystery Meat Navigation / 迷肉导航

**Problem / 问题:** Icons without labels, ambiguous navigation items.
没有标签的图标，模糊的导航项。

**Fix / 修复:** Always pair icons with text labels, especially on mobile bottom navigation.
始终将图标与文本标签配对，特别是在移动端底部导航中。

### 8.6 Misaligned Actions / 操作位置错误

**Problem / 问题:** Critical buttons placed in weak fallow areas or separated from their context.
关键按钮放在弱休耕区或与其上下文分离。

**Example (NN/g):** California EDD website buried the "Add" button among unrelated buttons far from the form it controlled.
例如：加州EDD网站将"添加"按钮埋在远离其控制的表单的无关按钮中。

**Fix / 修复:** Place actions in proximity to the content they affect. Primary actions in terminal area (bottom-right).
将操作放在其影响内容的附近。主要操作放在终点区域（右下方）。

---

## 9. Quick Reference Checklist / 快速参考清单

### Layout Review Checklist / 布局审查清单

#### Visual Hierarchy / 视觉层级
- [ ] Is there a clear primary focal point on every page? / 每个页面是否有明确的主要焦点？
- [ ] Does the layout work with natural scanning patterns (F, Z, Layer-Cake)? / 布局是否符合自然扫描模式？
- [ ] Are CTAs placed in high-attention areas (top-right, bottom-right)? / CTA是否放在高注意力区域？
- [ ] Is the visual weight hierarchy clear? Primary → Secondary → Tertiary / 视觉权重层级是否清晰？

#### Grid & Spacing / 网格与间距
- [ ] Is the layout based on a consistent grid (12-col or 24-col)? / 布局是否基于一致的网格？
- [ ] Are all spacing values multiples of 4px or 8px? / 所有间距值是否是4px或8px的倍数？
- [ ] Are gutters consistent across the page? / 间距在整个页面中是否一致？
- [ ] Is whitespace used intentionally to group and separate? / 留白是否被有意地用于分组和分隔？

#### Responsive / 响应式
- [ ] Does the layout work at all defined breakpoints? / 布局在所有定义的断点上是否正常工作？
- [ ] Do grouping relationships survive column stacking? / 分组关系在列堆叠后是否仍然成立？
- [ ] Is navigation adapted for each device type? / 导航是否为每种设备类型做了适配？
- [ ] Are touch targets ≥44px on mobile? / 移动端触控目标是否≥44px？
- [ ] Is content priority adjusted for mobile? / 移动端内容优先级是否做了调整？

#### Gestalt Principles / 格式塔原则
- [ ] Are related elements grouped by proximity? / 相关元素是否通过接近性分组？
- [ ] Do similar elements have consistent visual treatment? / 相似元素是否有一致的视觉处理？
- [ ] Are containers/boundaries used to reinforce grouping? / 容器/边界是否用于加强分组？
- [ ] Is figure/ground distinction clear (modals, dropdowns, cards)? / 图底关系是否清晰？

#### Information Density / 信息密度
- [ ] Is density appropriate for the user type (B-end vs C-end)? / 密度是否适合用户类型？
- [ ] Does the page use progressive disclosure for complex content? / 页面是否为复杂内容使用渐进式展示？
- [ ] Is line length comfortable (50-75 chars for reading)? / 行长是否舒适（阅读用50-75字符）？
- [ ] Is there enough breathing room for the eyes? / 是否有足够的视觉呼吸空间？

#### Anti-pattern Check / 反模式检查
- [ ] No overcrowding — every element has clear breathing room / 无过度拥挤——每个元素有清晰的呼吸空间
- [ ] No inconsistent spacing — all values from the spacing scale / 无不一致间距——所有值来自间距阶梯
- [ ] No mystery meat navigation — icons have labels / 无迷肉导航——图标有标签
- [ ] No orphaned actions — buttons near the content they control / 无孤立操作——按钮靠近其控制的内容

---

## 10. Cross-References / 交叉引用

### Related UX Theories / 相关UX理论

| Author / 作者 | Concept / 概念 | Relevance to Layout / 与布局的相关性 |
|---|---|---|
| **Don Norman** | Natural Mapping (自然映射) | Layout should map to user's mental model — controls near the things they affect / 布局应映射用户心理模型 |
| **Don Norman** | Affordance & Signifiers (可供性与标识) | Visual weight and position signal what is interactive / 视觉权重和位置标示什么是可交互的 |
| **Steve Krug** | "Don't Make Me Think" — Billboard Design (看板设计) | Layout should be self-evident; use visual hierarchy like highway billboards / 布局应不言自明 |
| **Steve Krug** | Trunk Test (主干测试) | Any page should answer: Where am I? What are the major sections? / 任何页面应回答：我在哪里？主要区块是什么？ |
| **Jesse James Garrett** | Skeleton Plane (骨架层) | Layout lives on the skeleton plane — information design + navigation design + interface design / 布局在骨架层 |
| **Jesse James Garrett** | 5 Planes Model (五层模型) | Layout decisions bridge abstract strategy to concrete surface / 布局决策连接抽象策略与具体表面 |
| **Jakob Nielsen** | F-Pattern Research (F模式研究) | Eye-tracking evidence for how users scan text-heavy pages / 用户扫描文字密集页面的眼动研究 |
| **Edward Tufte** | Data-Ink Ratio (数据墨水比) | Remove non-functional decoration; maximize information per pixel / 去除非功能性装饰 |
| **Le Corbusier** | Modulor System (模度体系) | Ant Design's spatial philosophy inspired by architectural proportional systems / Ant Design空间哲学受建筑比例系统启发 |

### Related Design Systems / 相关设计系统

| System / 系统 | Grid | Key Layout Features / 关键布局特性 |
|---|---|---|
| **Material Design** (Google) | 12-col | Responsive grid, elevation system, density guidelines |
| **Ant Design** (Alibaba) | 24-col | Enterprise-focused, 8px base unit, dynamic column scaling |
| **Arco Design** (ByteDance) | 24-col | Enterprise toolkit, flexible grid with design-to-code alignment |
| **Bootstrap** (Twitter) | 12-col | Mobile-first, flexbox grid, 6 responsive tiers |
| **Carbon** (IBM) | 16-col (2x grid) | 2x grid system for enterprise, mini-unit of 8px |
| **Primer** (GitHub) | 12-col | Developer-focused, flexible gutters, responsive utilities |
| **Lightning** (Salesforce) | 12-col | Enterprise CRM layouts, flexible grid with regions |
| **Fluent** (Microsoft) | Responsive | Adaptive layouts, responsive containers, Fabric grid |

### Related Knowledge Files / 相关知识文件

- `norman-design-of-everyday-things.md` — Natural mapping, affordance principles
- `krug-dont-make-me-think.md` — Billboard design, trunk test, scanning behavior
- `garrett-elements-of-ux.md` — Skeleton plane, information architecture
- `typography-system.md` — Type scale, line height, reading comfort
- `color-system.md` — Color hierarchy, contrast ratios, semantic colors
- `component-patterns.md` — Button, card, table, form component guidelines
- `interaction-patterns.md` — Click, hover, scroll, swipe patterns

---

## Appendix A: Layout Decision Flowchart / 布局决策流程图

```
What type of page are you designing?
你在设计什么类型的页面？
│
├─ Data overview? → Dashboard Layout (§4.1)
│   └─ Metrics cards → Charts → Table
│
├─ Entity collection? → List Page (§4.2)
│   └─ Filters → Table → Pagination
│
├─ Single entity view? → Detail Page (§4.3)
│   └─ Header → Tabs → Content sections
│
├─ User input? → Form Page (§4.4)
│   └─ Grouped fields → Validation → Submit
│
├─ Configuration? → Settings Page (§4.5)
│   └─ Category nav → Toggle/input groups
│
├─ Long-form reading? → Article Page (§4.6)
│   └─ Title → Hero → Body (680-800px wide)
│
├─ Conversion goal? → Landing Page (§4.7)
│   └─ Hero → Social proof → Features → CTA
│
└─ No data yet? → Empty State (§4.8)
    └─ Illustration → Explanation → Action
```

## Appendix B: Spacing Quick Reference / 间距快速参考

```
Spacing Scale (4px base):
──────────────────────────────────
 4px  ▎     Icon gaps, tight inline
 8px  ▎▎    Related items within component
12px  ▎▎▎   Form field padding
16px  ████  Default component gap
24px  ██████ Section padding, card padding
32px  ████████ Between major sections
48px  ████████████ Page-level separation
64px  ████████████████ Hero/header padding
```

## Appendix C: Breakpoint Quick Reference / 断点快速参考

```
0px          576px        768px        992px        1200px       1600px
 │───── xs ────│──── sm ────│──── md ────│──── lg ────│──── xl ────│── xxl ──→
 │   4 cols    │   4 cols   │   8 cols   │  12 cols   │  12 cols   │ 12 cols │
 │  Phone S    │  Phone L   │  Tablet    │ Desktop S  │ Desktop    │ Monitor │
 │  16px gut   │  16px gut  │ 16-24 gut  │  24px gut  │  24px gut  │ 24 gut  │
```

---

*This knowledge file synthesizes research from NN/g eye-tracking studies, Smashing Magazine, Toptal design analysis, Ant Design specification, designsystems.com spatial system guides, and Webflow visual hierarchy principles. All patterns are cross-referenced with foundational UX theory from Norman, Krug, and Garrett.*

*本知识文件综合了 NN/g 眼动研究、Smashing Magazine、Toptal 设计分析、Ant Design 规范、designsystems.com 空间系统指南和 Webflow 视觉层级原则的研究。所有模式都与 Norman、Krug 和 Garrett 的基础 UX 理论进行了交叉引用。*
