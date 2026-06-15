# UI Component Selection Best Practices
# UI 组件选型最佳实践

> **Category**: Design Practice / Component Selection  
> **Study Date**: 2026-02-18  
> **Sources**: Smashing Magazine, Ant Design, Material Design 3, Carbon Design System, Lightning Design System, Fluent 2, Basis Design System, UX Patterns Dev, Doctolib Design System, Workday Canvas  
> **Cross-references**: Don Norman "Design of Everyday Things" (Affordances), Steve Krug "Don't Make Me Think", Vitaly Friedman "Smart Interface Design Patterns"

---

## Table of Contents

1. [Core Philosophy 核心理念](#1-core-philosophy-核心理念)
2. [Component Selection Decision Framework 组件选型决策框架](#2-component-selection-decision-framework-组件选型决策框架)
3. [Input Components Decision Tree 输入组件决策树](#3-input-components-decision-tree-输入组件决策树)
4. [Data Display Components 数据展示组件](#4-data-display-components-数据展示组件)
5. [Action Components 操作组件](#5-action-components-操作组件)
6. [Navigation Components 导航组件](#6-navigation-components-导航组件)
7. [Feedback Components 反馈组件](#7-feedback-components-反馈组件)
8. [Selection Principles 选型原则](#8-selection-principles-选型原则)
9. [Common Anti-patterns 常见反模式](#9-common-anti-patterns-常见反模式)
10. [Practical Checklist 实用检查清单](#10-practical-checklist-实用检查清单)
11. [Cross-references 交叉引用](#11-cross-references-交叉引用)

---

## 1. Core Philosophy 核心理念

### 1.1 Why Component Selection Matters 为什么组件选型很重要

Component selection is not merely a styling decision — it is a **cognitive design decision** that directly impacts:
组件选型不仅仅是样式决定，而是一个**认知设计决策**，直接影响：

- **Learnability 可学习性**: Correct component affordances reduce the learning curve. Users recognize familiar patterns instantly.
  正确的组件示能性降低学习成本。用户能立即识别熟悉的模式。

- **Efficiency 效率**: The right component minimizes interaction steps. A radio group showing 3 options beats a dropdown requiring click-open-scroll-select.
  合适的组件最小化交互步骤。展示3个选项的单选组优于需要点击-打开-滚动-选择的下拉菜单。

- **Error Prevention 错误预防**: Constrained inputs (dropdowns, date pickers) prevent invalid entries that free-text inputs would allow.
  受约束的输入（下拉菜单、日期选择器）防止了自由文本输入可能带来的无效输入。

- **Cognitive Load 认知负荷**: Every component creates a mental model. Wrong components force users to translate between what they see and what they need to do.
  每个组件都创建一个心智模型。错误的组件迫使用户在所见与所需操作之间进行转换。

### 1.2 Design for Human Cognition 面向人类认知的设计

According to Norman's affordance theory and Krug's "Don't Make Me Think" philosophy:
根据 Norman 的示能性理论和 Krug 的"别让我思考"理念：

- **Visibility 可见性**: The component should make available actions visible. Radio buttons expose all options; dropdowns hide them.
  组件应使可用操作可见。单选按钮暴露所有选项；下拉菜单隐藏选项。

- **Mapping 映射**: The relationship between control and outcome should be natural. A slider maps intuitively to a range; a text input does not.
  控制与结果之间的关系应该是自然的。滑块直观地映射到范围；文本输入则不然。

- **Constraints 约束**: Good components constrain user input to valid values. A date picker prevents "February 30th".
  好的组件将用户输入约束在有效值范围内。日期选择器防止"2月30日"。

- **Feedback 反馈**: Every interaction should produce immediate, visible feedback. Toggle switches show state instantly; checkboxes must be committed.
  每次交互都应产生即时、可见的反馈。开关切换立即显示状态；复选框需要提交确认。

### 1.3 The Decision Tree Approach 决策树方法

Decision trees offer a systematic approach for design teams to document and standardize component choices (Vitaly Friedman, Smashing Magazine). Leading design systems — Doctolib, Workday Canvas, Lyft — all employ decision trees to resolve recurring UI debates and ensure consistency across teams.
决策树为设计团队提供了一种系统化的方法来记录和标准化组件选择。领先的设计系统——Doctolib、Workday Canvas、Lyft——都使用决策树来解决反复出现的 UI 争论，确保团队间的一致性。

Key benefits 关键优势:
- Resolves recurring design discussions once and for all / 一次性解决反复出现的设计讨论
- Provides onboarding documentation for new team members / 为新团队成员提供入职文档
- Creates shared vocabulary across design and engineering / 在设计和工程之间创建共同词汇

---

## 2. Component Selection Decision Framework 组件选型决策框架

### 2.1 Master Decision Tree 总决策树

The first question to ask: **What is the nature of the information?**
首先要问：**信息的本质是什么？**

```
What does the user need to do?
用户需要做什么？
│
├── INPUT 输入信息 ──────────────────→ See §3 Input Components
│   "User needs to provide data"
│   "用户需要提供数据"
│
├── VIEW/DISPLAY 查看/展示信息 ──────→ See §4 Data Display Components
│   "User needs to consume information"
│   "用户需要消费信息"
│
├── ACT 执行操作 ───────────────────→ See §5 Action Components
│   "User needs to trigger an action"
│   "用户需要触发一个操作"
│
├── NAVIGATE 导航 ──────────────────→ See §6 Navigation Components
│   "User needs to move between sections"
│   "用户需要在区域间移动"
│
└── RECEIVE FEEDBACK 接收反馈 ──────→ See §7 Feedback Components
    "System needs to communicate status"
    "系统需要传达状态"
```

### 2.2 Secondary Decision Factors 二级决策因素

After identifying the nature, evaluate these factors:
确定本质后，评估以下因素：

| Factor 因素 | Question 问题 | Impact 影响 |
|---|---|---|
| Data Scale 数据规模 | How many items/options? 有多少项/选项？ | Determines list vs. dropdown vs. autocomplete 决定列表、下拉还是自动完成 |
| Frequency 使用频率 | How often is this used? 使用频率如何？ | High frequency → minimize interaction steps 高频 → 最小化交互步骤 |
| Criticality 关键程度 | What's the cost of error? 错误的代价是什么？ | High criticality → add confirmation 高关键度 → 增加确认 |
| Screen Space 屏幕空间 | How much room is available? 有多少空间？ | Limited → use space-efficient components 有限 → 使用节省空间的组件 |
| Device 设备 | Desktop or mobile? 桌面还是移动？ | Mobile → larger touch targets, simplified inputs 移动 → 更大触控目标，简化输入 |
| Context 上下文 | What surrounds this component? 组件周围是什么？ | Dense forms → compact variants; standalone → full variants 密集表单 → 紧凑变体；独立 → 完整变体 |

---

## 3. Input Components Decision Tree 输入组件决策树

### 3.1 Master Input Decision Flow 输入组件总决策流程

```
User needs to input data 用户需要输入数据
│
├── Free-form text? 自由文本？
│   ├── Single line → Input 单行输入
│   │   ├── Email → type="email" (auto-validation, mobile keyboard)
│   │   ├── Password → type="password" (character masking)
│   │   ├── Search → type="search" (clear button, optimized UX)
│   │   ├── Phone → type="tel" (numeric keyboard on mobile)
│   │   ├── URL → type="url" (protocol validation)
│   │   └── General → type="text"
│   └── Multi-line → Textarea 多行文本域
│       └── Rich formatting needed? → Rich Text Editor 需要富文本？→ 富文本编辑器
│
├── From preset options? 预设选项？
│   ├── Single selection 单选？
│   │   ├── Boolean (on/off) → Switch / Toggle 布尔值 → 开关
│   │   │   └── Immediate effect? → Switch  需要即时生效？→ Switch
│   │   │   └── Submit with form? → Checkbox 随表单提交？→ Checkbox
│   │   ├── 2-5 options → Radio Group 2-5个选项 → 单选组
│   │   │   └── With descriptions → Radio Card / Tile 有描述 → 单选卡片
│   │   ├── 5-15 options → Select / Dropdown 5-15个选项 → 下拉选择
│   │   ├── 15+ options → Select + Search / Autocomplete 15+选项 → 带搜索的下拉/自动完成
│   │   └── Hierarchical → Cascader / TreeSelect 层级数据 → 级联选择/树选择
│   │
│   └── Multiple selection 多选？
│       ├── 2-7 options, all visible → Checkbox Group 2-7选项全部可见 → 复选组
│       ├── 7+ options → Multi-select dropdown 7+选项 → 多选下拉
│       ├── With search → Transfer / Multi-select + Tags 带搜索 → 穿梭框/多选+标签
│       └── Hierarchical → Tree with Checkboxes 层级 → 带复选框的树
│
├── Numeric value? 数值？
│   ├── Precise value needed → InputNumber 需要精确值 → 数字输入
│   ├── Range/approximate → Slider 范围/近似值 → 滑块
│   │   └── Dual bounds → Range Slider 双边界 → 范围滑块
│   └── Rating/score → Rate 评分 → 评分组件
│
├── Date/Time? 日期/时间？
│   ├── Single date → DatePicker 单个日期 → 日期选择器
│   ├── Date range → RangePicker 日期范围 → 范围选择器
│   ├── Time only → TimePicker 仅时间 → 时间选择器
│   ├── Date + Time → DateTimePicker 日期+时间 → 日期时间选择器
│   └── Relative date → Preset buttons (e.g., "Last 7 days") 相对日期 → 预设按钮
│
├── File/Media? 文件/媒体？
│   ├── Single file → Upload (button style) 单文件 → 上传（按钮样式）
│   ├── Multiple files → Upload (drag & drop area) 多文件 → 上传（拖放区域）
│   ├── Images with preview → Upload (picture card) 带预览的图片 → 上传（图片卡片）
│   └── Avatar/Profile → Upload (circular crop) 头像 → 上传（圆形裁剪）
│
└── Color? 颜色？
    └── ColorPicker 颜色选择器
```

### 3.2 Input Selection Criteria Deep Dive 输入选型详细标准

#### Radio vs. Dropdown vs. Checkbox — The Classic Decision
单选 vs. 下拉 vs. 复选 — 经典决策

This is the most common component selection debate in UI design. The Lyft design team's decision tree (Runi Goswami) provides definitive guidance:
这是 UI 设计中最常见的组件选型争论。Lyft 设计团队（Runi Goswami）的决策树提供了明确指导：

| Criteria 标准 | Radio 单选 | Dropdown 下拉 | Checkbox 复选 |
|---|---|---|---|
| Selection type 选择类型 | Single 单选 | Single 单选 | Multiple 多选 |
| Ideal option count 理想选项数 | 2-5 | 5-15+ | 2-7 |
| All options visible 所有选项可见 | ✅ Yes | ❌ No (hidden) | ✅ Yes |
| Screen space 屏幕空间 | More 更多 | Less 更少 | More 更多 |
| Cognitive load 认知负荷 | Lower (visible) 更低 | Higher (hidden) 更高 | Lower (visible) 更低 |
| Mobile friendliness 移动友好 | Good 好 | Native select better 原生更好 | Good 好 |
| Comparison ease 比较便利性 | Easy 容易 | Hard 难 | Easy 容易 |

**Key insight (from Lyft)**: Use dropdown as a **last resort**. When options are few and short, radio buttons are always preferable because they expose all choices without additional interaction.
**关键洞察（来自 Lyft）**：将下拉菜单作为**最后手段**。当选项少且简短时，单选按钮总是更可取的，因为它们无需额外交互就能暴露所有选择。

#### Switch vs. Checkbox — When to Use Which
Switch vs. Checkbox — 何时使用哪个

| Criteria 标准 | Switch 开关 | Checkbox 复选框 |
|---|---|---|
| Effect timing 生效时机 | Immediate 即时 | On submit 提交时 |
| Metaphor 隐喻 | Physical on/off switch 物理开关 | Checkmark on a list 列表上的勾选 |
| Best for 最适用于 | Settings, preferences 设置、偏好 | Form fields, agreements 表单字段、协议 |
| Multiple items 多个项目 | Independent toggles 独立切换 | Grouped selections 分组选择 |
| Undo 撤销 | Toggle back immediately 立即切换回来 | Uncheck before submit 提交前取消勾选 |

#### Autocomplete vs. Select — Data Scale Decision
自动完成 vs. 下拉选择 — 数据规模决策

| Data Scale 数据规模 | Recommended 推荐 | Rationale 理由 |
|---|---|---|
| < 5 options | Radio Group 单选组 | All visible, no interaction overhead 全部可见，无交互开销 |
| 5-15 options | Select / Dropdown 下拉选择 | Compact, scannable list 紧凑、可浏览的列表 |
| 15-50 options | Select + Search 带搜索的下拉 | Too many to scan, search accelerates 太多无法浏览，搜索加速 |
| 50-200 options | Autocomplete 自动完成 | Server-side filtering, type-ahead 服务端过滤，预输入 |
| 200+ options | Autocomplete + API 自动完成+API | Paginated results, async loading 分页结果，异步加载 |
| User-created options | Autocomplete + Create 自动完成+创建 | Tags/Mentions pattern 标签/提及模式 |

---

## 4. Data Display Components 数据展示组件

### 4.1 Data Display Decision Tree 数据展示决策树

```
What kind of data needs to be displayed?
需要展示什么类型的数据？
│
├── Structured multi-field records? 结构化多字段记录？
│   ├── Need comparison across records → Table 需要跨记录对比 → 表格
│   ├── Need sorting/filtering/pagination → Table 需要排序/过滤/分页 → 表格
│   ├── Rich content per item (images, actions) → Card Grid 每项含丰富内容 → 卡片网格
│   ├── Varying content per row → Data List 每行内容不同 → 数据列表
│   └── Primary-detail view → List + Detail Panel 主从视图 → 列表+详情面板
│
├── Key metrics / KPIs? 关键指标/KPI？
│   ├── Single important number → Statistic 单个重要数字 → 统计数值
│   ├── Multiple metrics overview → Statistic Cards Grid 多指标概览 → 统计卡片网格
│   └── Metric with trend → Statistic + Trend Arrow/Sparkline 指标带趋势 → 统计+趋势箭头/迷你图
│
├── Trends over time? 时间趋势？
│   ├── Continuous data → Line Chart 连续数据 → 折线图
│   ├── Discrete categories → Bar Chart 离散分类 → 柱状图
│   ├── Both comparison + trend → Grouped/Stacked Bar 比较+趋势 → 分组/堆叠柱状图
│   └── Forecast/projection → Area Chart 预测/投影 → 面积图
│
├── Proportions/Parts of whole? 比例/组成？
│   ├── 2-6 categories → Pie / Donut Chart 2-6个类别 → 饼图/环形图
│   ├── Many categories → Stacked Bar / Treemap 多个类别 → 堆叠柱状图/矩形树图
│   └── Nested proportions → Sunburst 嵌套比例 → 旭日图
│
├── Progress/Status? 进度/状态？
│   ├── Task completion → Progress Bar 任务完成度 → 进度条
│   ├── Multi-step workflow → Steps / Stepper 多步骤流程 → 步骤条
│   ├── Status labels → Badge / Tag 状态标签 → 徽章/标签
│   └── Countdown/loading → Spin / Skeleton 倒计时/加载 → 旋转器/骨架屏
│
├── Hierarchical/Relational? 层级/关联？
│   ├── Parent-child → Tree / TreeList 父子关系 → 树/树列表
│   ├── Organizational → Org Chart 组织结构 → 组织图
│   └── Network/connections → Graph / Network diagram 网络/连接 → 图/网络图
│
└── Timeline/Sequential? 时间线/顺序？
    ├── Events over time → Timeline 时间上的事件 → 时间轴
    └── Activity feed → List + Timestamps 活动流 → 列表+时间戳
```

### 4.2 Table vs. List vs. Card — The Key Decision
表格 vs. 列表 vs. 卡片 — 关键决策

This is one of the most debated display decisions. The selection depends on data structure, user behavior, and content type (UX Patterns Dev, PatternFly):
这是最具争议的展示决策之一。选择取决于数据结构、用户行为和内容类型：

| Criteria 标准 | Table 表格 | List 列表 | Card 卡片 |
|---|---|---|---|
| Best for 最适用于 | Structured, uniform data 结构化统一数据 | Sequential, varied content 顺序的、不同的内容 | Rich, visual content 丰富的视觉内容 |
| Data density 数据密度 | High 高 | Medium 中 | Low 低 |
| Comparison 数据对比 | Excellent 极好 | Poor 差 | Poor 差 |
| Sorting/Filtering 排序/过滤 | Native support 原生支持 | Limited 有限 | Requires grid controls 需要网格控件 |
| Bulk actions 批量操作 | Excellent (row select) 极好 | Good 好 | Limited 有限 |
| Mobile adaptation 移动适配 | Challenging (horizontal scroll) 有挑战 | Natural 自然 | Excellent (stack) 极好（堆叠） |
| Rich media 富媒体 | Poor 差 | Fair 一般 | Excellent 极好 |
| Scannability 可扫描性 | Row-by-row 逐行 | Top-down 自上而下 | Grid browse 网格浏览 |

**Decision rule 决策规则**:
- Need to **compare** across items → **Table** / 需要**跨项比较** → **表格**
- Need to **browse** with rich content → **Card** / 需要**浏览**丰富内容 → **卡片**
- Need to **scan** varied-content items sequentially → **List** / 需要**顺序扫描**不同内容 → **列表**

### 4.3 Chart Type Selection Matrix 图表类型选择矩阵

| Purpose 目的 | Chart Type 图表类型 | When to Use 何时使用 |
|---|---|---|
| Trend over time 时间趋势 | Line Chart 折线图 | Continuous data, multiple series 连续数据、多系列 |
| Category comparison 类别比较 | Bar Chart 柱状图 | Discrete categories, ranking 离散分类、排名 |
| Part-to-whole 组成部分 | Pie/Donut 饼图/环形图 | 2-6 segments, emphasize proportion 2-6段、强调比例 |
| Distribution 分布 | Histogram 直方图 | Frequency distribution 频率分布 |
| Correlation 相关性 | Scatter Plot 散点图 | Two numeric variables relationship 两个数值变量关系 |
| Composition over time 时间组成 | Stacked Area 堆叠面积图 | Multiple categories evolving 多类别演变 |
| Ranking 排名 | Horizontal Bar 水平柱状图 | Many categories with long labels 多类别长标签 |
| Geographic 地理 | Map / Choropleth 地图/等值线图 | Location-based data 基于位置的数据 |

---

## 5. Action Components 操作组件

### 5.1 Button Hierarchy Decision Tree 按钮层级决策树

Material Design 3 establishes a clear button hierarchy:
Material Design 3 建立了清晰的按钮层级：

```
What type of action is this?
这是什么类型的操作？
│
├── Primary action (most important on screen) 主要操作？
│   ├── Single primary CTA → Filled Button 单一主要CTA → 实心按钮
│   ├── Most common pathway → FAB (Floating Action Button) 最常用路径 → 浮动操作按钮
│   └── Primary + needs label → Extended FAB 主要+需要标签 → 扩展FAB
│
├── Secondary action (important but not primary) 次要操作？
│   ├── Medium emphasis → Outlined Button 中等强调 → 描边按钮
│   └── Tonal variant → Filled Tonal Button 色调变体 → 色调填充按钮
│
├── Tertiary action (low emphasis) 第三级操作？
│   └── Low emphasis → Text Button 低强调 → 文字按钮
│
├── Destructive/Danger action 破坏性/危险操作？
│   ├── Reversible → Red/Danger Button 可逆 → 红色/危险按钮
│   └── Irreversible → Danger Button + Confirmation Modal 不可逆 → 危险按钮+确认弹窗
│       └── High severity → Type-to-confirm pattern 高严重性 → 输入确认模式
│
├── Batch/Multiple actions 批量/多个操作？
│   ├── Related actions group → Button Group 相关操作分组 → 按钮组
│   ├── Overflow actions → Dropdown Button / Menu 溢出操作 → 下拉按钮/菜单
│   └── Split primary + secondary → Split Button 分割主次 → 分割按钮
│
├── Quick/Compact action 快速/紧凑操作？
│   ├── Recognizable icon → Icon Button 可识别图标 → 图标按钮
│   ├── In-table row action → Icon Button with Tooltip 表格行内操作 → 带提示的图标按钮
│   └── Toggle state → Toggle Button 切换状态 → 切换按钮
│
└── Contextual action 上下文操作？
    ├── Right-click → Context Menu 右键 → 上下文菜单
    └── Long-press (mobile) → Action Sheet 长按（移动端） → 操作面板
```

### 5.2 Button Selection Principles 按钮选型原则

**The One-Primary Rule 一个主要按钮规则**:
Each screen/section should have at most ONE primary (filled) button. Multiple primary buttons create visual competition and decision paralysis.
每个屏幕/区域最多应有一个主要（实心）按钮。多个主要按钮造成视觉竞争和决策瘫痪。

**Destructive Action Pattern 破坏性操作模式**:
For irreversible actions (delete, remove, purge), always implement a two-step confirmation:
对于不可逆操作（删除、移除、清除），始终实施两步确认：

1. Trigger → Opens confirmation dialog / 触发 → 打开确认对话框
2. Dialog clearly states consequences / 对话框清楚说明后果
3. Primary action button uses danger style / 主操作按钮使用危险样式
4. Button label is specific ("Delete 3 items", not "OK") / 按钮标签具体（"删除3项"，而非"确定"）

**FAB Usage (Material Design 3) 浮动操作按钮使用**:
- Represents the **single most important action** on the screen / 代表屏幕上**最重要的单一操作**
- Common uses: Create, Compose, Add / 常见用途：创建、撰写、添加
- Four sizes: Small, Standard, Large, Extended / 四种尺寸：小、标准、大、扩展
- Color variants: Surface, Primary, Secondary, Tertiary / 颜色变体：表面、主色、次色、第三色
- Anchored to bottom-right by convention / 按惯例锚定在右下角
- **Never use more than one FAB per screen** / **每个屏幕不超过一个FAB**

### 5.3 Action Density Guidelines 操作密度指导

| Context 场景 | Max Actions 最大操作数 | Recommended Pattern 推荐模式 |
|---|---|---|
| Page header 页面头部 | 2-3 visible | Primary + Secondary + More menu 主要+次要+更多菜单 |
| Card 卡片 | 1-3 visible | Icon buttons or text links 图标按钮或文字链接 |
| Table row 表格行 | 2-3 visible | Icon buttons + overflow menu 图标按钮+溢出菜单 |
| Modal footer 弹窗底部 | 2-3 | Cancel + Primary (+ optional secondary) 取消+主要（+可选次要） |
| Toolbar 工具栏 | 5-7 visible | Icon buttons + dividers + overflow 图标按钮+分隔符+溢出 |
| Mobile bottom bar 移动底部栏 | 3-5 | Icon + label tabs 图标+标签页 |

---

## 6. Navigation Components 导航组件

### 6.1 Navigation Decision Tree 导航决策树

```
What navigation need does the user have?
用户有什么导航需求？
│
├── Global app navigation 全局应用导航？
│   ├── Consumer/marketing site → Top Navigation Bar 消费者/营销站点 → 顶部导航栏
│   │   └── 2-7 first-level items, labels < 15 chars / 2-7个一级项目，标签<15字符
│   ├── Dashboard/Enterprise app → Side Navigation 仪表板/企业应用 → 侧边导航
│   │   └── Supports unlimited items via scroll, multi-level nesting 支持滚动无限项，多级嵌套
│   ├── Both needed → Top (global) + Side (section) 两者都需要 → 顶部（全局）+侧边（区域）
│   └── Mobile → Bottom Tab Bar (3-5 items) 移动端 → 底部标签栏（3-5项）
│       └── Hamburger menu for overflow 溢出用汉堡菜单
│
├── In-page section switching 页内区域切换？
│   ├── Same-level content categories → Tabs 同级内容分类 → 标签页
│   │   ├── 2-7 items → Horizontal Tabs 2-7项 → 水平标签页
│   │   ├── 7+ items → Vertical Tabs / Scrollable Tabs 7+项 → 垂直标签页/可滚动标签页
│   │   └── Filter/view mode → Segmented Control 过滤/视图模式 → 分段控件
│   ├── Sequential workflow → Steps / Stepper 顺序工作流 → 步骤条
│   └── Need comparison between sections → Avoid tabs 需要跨区域比较 → 避免标签页
│       └── (Tabs force context-switching; use single page with sections instead)
│       └── （标签页强制上下文切换；改用单页面带区域）
│
├── Hierarchy / Location awareness 层级/位置感知？
│   ├── Deep hierarchy (3+ levels) → Breadcrumb 深层级（3+层） → 面包屑
│   │   └── Max visible depth: 3-5 levels / 最大可见深度：3-5层
│   ├── Flat structure → No breadcrumb needed 扁平结构 → 无需面包屑
│   └── User landed from search → Breadcrumb essential 用户从搜索进入 → 面包屑必不可少
│
├── Long-page anchoring 长页面锚定？
│   └── Page with 4+ sections → Anchor / Affix navigation 4+区域的页面 → 锚点/固定导航
│       └── Highlights current section on scroll 滚动时高亮当前区域
│
└── Paginated content 分页内容？
    ├── < 5 pages → Simple pagination 少于5页 → 简单分页
    ├── 5-100 pages → Pagination with page jump 5-100页 → 带页码跳转的分页
    ├── 100+ pages → Pagination + page size selector 100+页 → 分页+每页条数选择
    ├── Infinite content → Infinite scroll / "Load more" 无限内容 → 无限滚动/"加载更多"
    └── Mobile → "Load more" preferred over pagination 移动端 → "加载更多"优于分页
```

### 6.2 Top Navigation vs. Side Navigation 顶部导航 vs. 侧边导航

| Criteria 标准 | Top Navigation 顶部导航 | Side Navigation 侧边导航 |
|---|---|---|
| Best for 最适用于 | Marketing sites, simple apps 营销站点、简单应用 | Enterprise apps, dashboards 企业应用、仪表板 |
| Item capacity 项目容量 | 2-7 items 2-7项 | Unlimited (scrollable) 无限（可滚动） |
| Nesting depth 嵌套深度 | 1-2 levels (mega menu) 1-2层（超级菜单） | 3+ levels supported 支持3+层 |
| Content width 内容宽度 | Full width available 全宽可用 | Reduced by sidebar width 被侧边栏宽度减少 |
| Collapsibility 可折叠性 | Hamburger on mobile 移动端汉堡菜单 | Collapsible to icons 可折叠为图标 |
| Extensibility 可扩展性 | Limited by horizontal space 受限于水平空间 | Highly extensible 高度可扩展 |

**Ant Design's guideline (official)**: Side navigation suits multi-level, operation-intensive, dashboard-like applications. Top navigation suits landing pages and consumer-facing apps with 2-7 first-level items.
**Ant Design 官方指南**：侧边导航适合多级、操作密集的仪表板应用。顶部导航适合落地页和面向消费者的应用，2-7个一级项目。

### 6.3 Tabs Best Practices 标签页最佳实践

From SAP Fiori, Ant Design, and Basis Design System:
来自 SAP Fiori、Ant Design 和 Basis 设计系统：

- **Never use tabs when users need to compare content** across categories — they can't see both at once
  **当用户需要跨类别比较内容时，不要使用标签页**——他们无法同时看到两者
- Tab labels should be **under 15 characters**, concise and descriptive
  标签文字应**不超过15个字符**，简洁且描述性强
- Don't use tabs to indicate progress — use Steps/Stepper instead
  不要用标签页来表示进度——改用步骤条
- Avoid nesting tabs within tabs — this disorients users
  避免标签页嵌套标签页——这会让用户迷失方向
- On mobile, use scrollable tabs if items exceed visible width
  在移动端，如果项目超出可见宽度，使用可滚动标签页

---

## 7. Feedback Components 反馈组件

### 7.1 Feedback Decision Tree 反馈决策树

```
What does the system need to communicate?
系统需要传达什么？
│
├── Lightweight status update (auto-dismiss) 轻量状态更新（自动消失）？
│   ├── Action confirmation → Toast / Message 操作确认 → 吐司/消息
│   │   └── "Saved", "Copied", "Sent" / "已保存"、"已复制"、"已发送"
│   ├── Background process complete → Toast 后台处理完成 → 吐司
│   └── Brief system info → Message 简短系统信息 → 消息
│       └── Auto-dismiss in 3-7 seconds / 3-7秒后自动消失
│
├── Requires user decision/action 需要用户决策/操作？
│   ├── Confirmation of destructive action → Modal / Dialog 确认破坏性操作 → 模态框/对话框
│   │   └── Title + consequence description + Cancel/Confirm 标题+后果描述+取消/确认
│   ├── Required input before proceeding → Transactional Modal 继续前需要输入 → 事务型模态框
│   ├── Multi-step task → Progress Modal 多步骤任务 → 进度型模态框
│   └── Acknowledgment required → Acknowledgment Modal 需要确认 → 确认型模态框
│       └── Single "OK" button / 单个"确定"按钮
│
├── Supplementary content panel 补充内容面板？
│   ├── Detail view / editing form → Drawer 详情视图/编辑表单 → 抽屉
│   │   └── Doesn't navigate away, preserves context 不跳转，保留上下文
│   ├── Settings/filters panel → Drawer (from edge) 设置/过滤面板 → 抽屉（从边缘）
│   └── Non-blocking reference → Non-modal Dialog 非阻塞参考 → 非模态对话框
│       └── "Find and replace", knowledge panels / "查找和替换"、知识面板
│
├── Helper/Contextual information 帮助/上下文信息？
│   ├── Brief hint on hover → Tooltip 悬停时简短提示 → 工具提示
│   │   └── < 2 lines, no interaction needed / 不超过2行，无需交互
│   ├── Richer info with links/actions → Popover 更丰富的信息含链接/操作 → 气泡卡片
│   │   └── Can contain buttons, images, forms / 可包含按钮、图片、表单
│   └── Inline help text → Help text below field 内联帮助文本 → 字段下方帮助文本
│
├── System-level alert 系统级警报？
│   ├── Push notification → Notification (system tray) 推送通知 → 通知（系统托盘）
│   ├── Persistent banner → Alert Banner (page top) 持久横幅 → 警告横幅（页面顶部）
│   │   └── System maintenance, plan expiry / 系统维护、计划到期
│   ├── Inline feedback → Alert / Inline Notification 内联反馈 → 警告/内联通知
│   │   └── Success / Warning / Error / Info types 成功/警告/错误/信息类型
│   └── Global error → Error page / Empty state 全局错误 → 错误页面/空状态
│
└── Operation result 操作结果？
    ├── Success → Result page (success variant) 成功 → 结果页面（成功变体）
    │   └── With next-step guidance / 带有下一步指引
    ├── Failure → Result page (error variant) 失败 → 结果页面（错误变体）
    │   └── With error detail + retry action / 带有错误详情+重试操作
    └── Partial → Result page (warning variant) 部分 → 结果页面（警告变体）
```

### 7.2 Feedback Component Spectrum 反馈组件频谱

Lightning Design System organizes feedback from least to most disruptive:
Lightning 设计系统将反馈从最不打断到最打断排列：

```
Discreet ←──────────────────────────────────────────────→ Disruptive
不打断                                                        高度打断

Inline     Tooltip    Toast/      Badge/     Drawer    Notification   Modal
Text                  Message     Banner
内联文本   工具提示    吐司/消息    徽章/横幅    抽屉      通知           模态框
```

**Selection principle 选择原则**: Always choose the **least disruptive** component that adequately communicates the message. Reserve modals for truly critical, action-required situations.
始终选择**最不打断**且能充分传达信息的组件。将模态框保留给真正关键的、需要操作的情况。

### 7.3 Modal vs. Drawer vs. Toast — Decision Matrix
模态框 vs. 抽屉 vs. 吐司 — 决策矩阵

| Criteria 标准 | Modal 模态框 | Drawer 抽屉 | Toast 吐司 |
|---|---|---|---|
| User action required 需要用户操作 | ✅ Yes | ⚠️ Optional | ❌ No |
| Blocks page 阻塞页面 | ✅ Yes (overlay) | ⚠️ Partially | ❌ No |
| Content amount 内容量 | Small-medium 小到中 | Medium-large 中到大 | Minimal 极少 |
| Persistence 持久性 | Until dismissed 直到关闭 | Until dismissed 直到关闭 | Auto-dismiss 自动消失 |
| Use for forms 用于表单 | Simple forms 简单表单 | Complex forms 复杂表单 | Never 从不 |
| Context preservation 上下文保留 | Low (overlay) 低 | High (side panel) 高 | Full (non-blocking) 完全 |
| Nesting 嵌套 | Never nest 从不嵌套 | Can contain modals 可包含模态框 | Stackable 可堆叠 |
| Urgency 紧急程度 | High 高 | Medium 中 | Low 低 |

### 7.4 Toast/Message Best Practices 吐司/消息最佳实践

From Fluent 2 Design System (Microsoft):
来自 Fluent 2 设计系统（微软）：

- **Dismissal types 关闭类型**: Timed (default 7s), Conditional (until task completes), Express (with close button)
  定时（默认7秒）、条件式（直到任务完成）、快速（带关闭按钮）
- **Position consistency 位置一致性**: Keep toast position consistent throughout the app (top-right or bottom-right)
  在整个应用中保持吐司位置一致（右上或右下）
- **Three types 三种类型**: Confirmation (action succeeded), Progress (action in progress), Communication (informational)
  确认（操作成功）、进度（操作进行中）、通讯（信息性）
- **Progress indication 进度指示**: Use determinate progress bar when completion is predictable; indeterminate spinner when unknown
  当完成时间可预测时使用确定进度条；不可预测时使用不确定旋转器

### 7.5 Dialog Best Practices (Carbon Design System) 对话框最佳实践

- Dialogs should be **user-initiated**, never system-generated interruptions
  对话框应该是**用户发起的**，绝不是系统生成的打断
- Keep dialog tasks **simple and focused** — avoid feature creep
  保持对话框任务**简单且集中**——避免功能蔓延
- Never nest modals inside modals
  永远不要在模态框中嵌套模态框
- Avoid components that hide information (accordion, tabs) inside modals
  避免在模态框中使用隐藏信息的组件（手风琴、标签页）
- Avoid complex data tables inside modals — use structured lists or dropdowns instead
  避免在模态框中使用复杂数据表格——改用结构化列表或下拉菜单
- Button placement: Cancel always left, Primary always right
  按钮位置：取消始终在左，主要操作始终在右
- Use **descriptive action labels** ("Delete 3 items") not vague ones ("OK", "Done")
  使用**描述性操作标签**（"删除3项"）而非模糊的（"确定"、"完成"）

---

## 8. Selection Principles 选型原则

### 8.1 Reduce Cognitive Load 降低认知负荷

**Hick's Law**: Decision time increases logarithmically with the number of choices. Component selection directly impacts this:
**希克定律**：决策时间随选择数量对数增加。组件选择直接影响这一点：

- Show fewer options when possible (progressive disclosure)
  尽可能展示更少的选项（渐进式披露）
- Group related options visually
  视觉上分组相关选项
- Use familiar components — don't reinvent standard patterns
  使用熟悉的组件——不要重新发明标准模式
- Provide smart defaults to reduce decisions
  提供智能默认值以减少决策

**Miller's Law (7±2)**: Working memory holds about 7 items. Navigation items, tab counts, and visible options should respect this limit.
**米勒定律（7±2）**：工作记忆容纳约7项。导航项目、标签页数量和可见选项应尊重这一限制。

### 8.2 Match Data Scale 匹配数据规模

The number of items/options is the **strongest predictor** of which component to use:
项目/选项数量是使用哪个组件的**最强预测因子**：

| Scale 规模 | Input 输入 | Display 展示 | Navigation 导航 |
|---|---|---|---|
| 1-3 | Radio / Toggle 单选/开关 | Statistic cards 统计卡片 | Breadcrumb 面包屑 |
| 3-7 | Radio Group 单选组 | Card grid 卡片网格 | Tabs 标签页 |
| 7-15 | Select dropdown 下拉选择 | List 列表 | Sidebar menu 侧边菜单 |
| 15-50 | Select + Search 带搜索下拉 | Table 表格 | Sidebar + groups 侧边+分组 |
| 50-200 | Autocomplete 自动完成 | Table + pagination 表格+分页 | Search + navigation 搜索+导航 |
| 200+ | Autocomplete + API 自动完成+API | Virtual table 虚拟表格 | Search-first 搜索优先 |

### 8.3 Consider Operation Frequency 考虑操作频率

| Frequency 频率 | Strategy 策略 | Example 示例 |
|---|---|---|
| Very high (100x/day) 极高 | Minimize clicks, keyboard shortcuts 最小化点击，键盘快捷键 | Inline editing, hotkeys 内联编辑、热键 |
| High (10-100x/day) 高 | Reduce steps, keep visible 减少步骤，保持可见 | Toolbar buttons, quick actions 工具栏按钮、快捷操作 |
| Medium (1-10x/day) 中 | Standard components 标准组件 | Forms, dialogs 表单、对话框 |
| Low (weekly/monthly) 低 | Can require more steps 可以需要更多步骤 | Settings, configuration 设置、配置 |
| Rare (setup only) 罕见 | Wizard/guided flow acceptable 向导/引导流程可接受 | Onboarding, initial setup 入职、初始设置 |

### 8.4 Mobile Adaptation Strategies 移动端适配策略

| Desktop Component 桌面组件 | Mobile Adaptation 移动端适配 |
|---|---|
| Table 表格 | Card list or responsive table with horizontal scroll 卡片列表或横向滚动的响应式表格 |
| Side navigation 侧边导航 | Bottom tab bar + hamburger drawer 底部标签栏+汉堡抽屉 |
| Hover tooltip 悬停提示 | Long-press popover or info icon 长按气泡或信息图标 |
| Right-click context menu 右键菜单 | Long-press action sheet 长按操作面板 |
| Multi-column form 多列表单 | Single-column stacked form 单列堆叠表单 |
| Dropdown select 下拉选择 | Native select or bottom sheet 原生选择或底部面板 |
| Date picker 日期选择器 | Native date input or bottom sheet picker 原生日期输入或底部面板选择器 |
| Pagination 分页 | "Load more" button or infinite scroll "加载更多"或无限滚动 |
| Horizontal tabs 水平标签页 | Scrollable tabs or bottom navigation 可滚动标签页或底部导航 |
| Modal dialog 模态框 | Full-screen dialog or bottom sheet 全屏对话框或底部面板 |
| Breadcrumb 面包屑 | Back button + page title 返回按钮+页面标题 |

### 8.5 Accessibility Considerations 可访问性考虑

Every component selection should pass these accessibility checks:
每个组件选择都应通过这些可访问性检查：

- **Keyboard navigable 键盘可导航**: Can users reach and operate the component without a mouse?
  用户能否不用鼠标就到达和操作组件？
- **Screen reader compatible 屏幕阅读器兼容**: Does the component use proper ARIA roles and labels?
  组件是否使用了正确的 ARIA 角色和标签？
- **Focus management 焦点管理**: Is focus trapped correctly in modals? Does it return to trigger on close?
  模态框中焦点是否正确捕获？关闭时是否返回触发元素？
- **Color independence 颜色独立**: Is information conveyed by more than just color?
  信息是否通过颜色以外的方式传达？
- **Touch target size 触控目标大小**: Are interactive elements at least 44x44px on mobile?
  移动端交互元素是否至少44x44px？

---

## 9. Common Anti-patterns 常见反模式

### 9.1 Input Anti-patterns 输入反模式

| Anti-pattern 反模式 | Problem 问题 | Correct Approach 正确做法 |
|---|---|---|
| Dropdown for 2-3 options 2-3个选项用下拉 | Hides options unnecessarily 不必要地隐藏选项 | Use Radio Group 使用单选组 |
| Dropdown for Yes/No 是/否用下拉 | Overkill for binary choice 对二元选择来说过度 | Use Switch or Checkbox 使用开关或复选框 |
| Free text for constrained values 受限值用自由文本 | Increases error rate 增加错误率 | Use Select, DatePicker, etc. 使用下拉选择、日期选择器等 |
| Slider for precise values 精确值用滑块 | Hard to set exact number 难以设定精确数字 | Use InputNumber 使用数字输入 |
| Calendar for birth date 出生日期用日历 | Too many clicks to reach 1980s 太多点击才能到达1980年代 | Use typed date input + validation 使用输入日期+验证 |
| Checkbox for mutually exclusive 互斥选项用复选框 | Allows invalid multi-selection 允许无效的多选 | Use Radio Group 使用单选组 |
| Custom component for standard input 标准输入用自定义组件 | Breaks user expectations 打破用户预期 | Use native/standard components 使用原生/标准组件 |

### 9.2 Display Anti-patterns 展示反模式

| Anti-pattern 反模式 | Problem 问题 | Correct Approach 正确做法 |
|---|---|---|
| Cards for comparison data 对比数据用卡片 | Can't compare across cards 无法跨卡片比较 | Use Table 使用表格 |
| Table for 2-3 items 2-3项用表格 | Overhead of table chrome 表格框架的开销 | Use simple List or Cards 使用简单列表或卡片 |
| Pie chart for 10+ categories 10+类别用饼图 | Unreadable slices 不可读的扇形 | Use Bar Chart 使用柱状图 |
| 3D charts 3D图表 | Distorts proportions 扭曲比例 | Use flat 2D charts 使用平面2D图表 |
| No empty state 无空状态 | Confusing blank screen 令人困惑的空白屏幕 | Design meaningful empty states 设计有意义的空状态 |
| Table without pagination 无分页的表格 | Performance and usability issues 性能和可用性问题 | Add pagination or virtual scroll 添加分页或虚拟滚动 |

### 9.3 Navigation Anti-patterns 导航反模式

| Anti-pattern 反模式 | Problem 问题 | Correct Approach 正确做法 |
|---|---|---|
| Tabs within tabs 标签页嵌套标签页 | Deep nesting disorients users 深层嵌套让用户迷失 | Flatten hierarchy or use breadcrumbs 扁平化层级或使用面包屑 |
| Breadcrumb on flat sites 扁平站点用面包屑 | Adds visual noise 增加视觉噪音 | Remove unnecessary breadcrumbs 移除不必要的面包屑 |
| Hamburger menu on desktop 桌面端用汉堡菜单 | Hides primary navigation 隐藏主要导航 | Use visible top/side navigation 使用可见的顶部/侧边导航 |
| Too many top nav items 过多顶部导航项 | Cognitive overload, wrapping 认知过载、折行 | Max 7 items, use mega-menu or sidebar 最多7项，使用超级菜单或侧边栏 |
| Tabs for sequential flow 顺序流程用标签页 | Tabs imply random-access 标签页暗示随机访问 | Use Steps/Stepper 使用步骤条 |

### 9.4 Feedback Anti-patterns 反馈反模式

| Anti-pattern 反模式 | Problem 问题 | Correct Approach 正确做法 |
|---|---|---|
| Modal for success message 成功消息用模态框 | Disrupts flow for trivial info 为琐碎信息打断流程 | Use Toast/Message 使用吐司/消息 |
| No confirmation for delete 删除无确认 | Irreversible action without safety net 不可逆操作无安全网 | Add confirmation dialog 添加确认对话框 |
| Vague button labels 模糊的按钮标签 | "OK" / "Cancel" unclear 不清楚 | Use descriptive labels: "Delete item" 使用描述性标签："删除项目" |
| System-generated modals 系统生成的模态框 | Interrupts user without trigger 无触发打断用户 | Use toast or inline notification 使用吐司或内联通知 |
| Toast for errors 错误用吐司 | Disappears before user reads 用户阅读前消失 | Use persistent alert or inline error 使用持久警告或内联错误 |
| Alert fatigue 警报疲劳 | Too many notifications 过多通知 | Consolidate, prioritize, batch 合并、优先排序、批量化 |

### 9.5 General Anti-patterns 通用反模式

| Anti-pattern 反模式 | Problem 问题 | Correct Approach 正确做法 |
|---|---|---|
| Reinventing standard components 重新发明标准组件 | Breaks conventions, increases learning 打破惯例，增加学习 | Use design system components 使用设计系统组件 |
| Inconsistent component usage 不一致的组件使用 | Same task, different components 同一任务，不同组件 | Create and follow decision trees 创建并遵循决策树 |
| Ignoring platform conventions 忽略平台惯例 | Alien UX on native platforms 原生平台上的陌生体验 | Follow iOS/Android/Web conventions 遵循平台惯例 |
| Over-engineering simple flows 过度工程化简单流程 | Modal → Drawer → Toast chain 模态框→抽屉→吐司链 | Simplify to fewest components needed 简化到最少所需组件 |

---

## 10. Practical Checklist 实用检查清单

### 10.1 Before Selecting a Component 选择组件之前

- [ ] **Identify the information nature** 确定信息本质
  - Is it input, display, action, navigation, or feedback?
  - 是输入、展示、操作、导航还是反馈？

- [ ] **Count the data scale** 计算数据规模
  - How many options/items/records?
  - 有多少选项/项目/记录？

- [ ] **Assess the frequency** 评估使用频率
  - How often will users interact with this?
  - 用户会多频繁地与此交互？

- [ ] **Evaluate the criticality** 评估关键程度
  - What happens if the user makes a mistake?
  - 如果用户犯错会发生什么？

- [ ] **Check the available space** 检查可用空间
  - Desktop full-width? Sidebar? Card? Mobile?
  - 桌面全宽？侧边栏？卡片？移动端？

### 10.2 During Component Selection 选择组件时

- [ ] **Follow the decision tree** for the component category
  按照组件类别的**决策树**操作

- [ ] **Compare 2-3 alternatives** visually before deciding
  在决定前**视觉对比2-3个替代方案**

- [ ] **Stress test edge cases**: Empty state? Max items? Long labels? Error state?
  **压力测试边界情况**：空状态？最大项数？长标签？错误状态？

- [ ] **Check mobile adaptation**: Does it work on small screens?
  **检查移动适配**：在小屏幕上能用吗？

- [ ] **Verify accessibility**: Keyboard, screen reader, color independence?
  **验证可访问性**：键盘、屏幕阅读器、颜色独立？

### 10.3 After Component Selection 选择组件后

- [ ] **Test with real data**, not just placeholder content
  用**真实数据**测试，不仅仅是占位内容

- [ ] **Validate with users**: Does the component match their mental model?
  **与用户验证**：组件是否匹配他们的心智模型？

- [ ] **Document the decision**: Why this component, not the alternatives?
  **记录决策**：为什么选这个组件，而不是替代方案？

- [ ] **Review consistency**: Is the same component used for the same pattern elsewhere?
  **审查一致性**：同样的模式在其他地方是否使用了同样的组件？

- [ ] **Check performance**: Does the component perform well with expected data volume?
  **检查性能**：组件在预期数据量下表现是否良好？

### 10.4 Quick Reference Card 快速参考卡

```
┌─────────────────────────────────────────────────────┐
│            COMPONENT SELECTION QUICK GUIDE           │
│                  组件选型快速指南                      │
├─────────────────────────────────────────────────────┤
│                                                     │
│  INPUT 输入                                          │
│  ┌─────────────┬──────────────────────────────────┐ │
│  │ Free text   │ Input / Textarea                 │ │
│  │ 2-5 options │ Radio Group                      │ │
│  │ 5-15 opts   │ Select / Dropdown                │ │
│  │ 15+ opts    │ Autocomplete                     │ │
│  │ Boolean     │ Switch (instant) / Checkbox (form)│ │
│  │ Multi-select│ Checkbox Group / Multi-select     │ │
│  │ Number      │ InputNumber (precise) / Slider    │ │
│  │ Date        │ DatePicker                       │ │
│  │ File        │ Upload                           │ │
│  └─────────────┴──────────────────────────────────┘ │
│                                                     │
│  DISPLAY 展示                                        │
│  ┌─────────────┬──────────────────────────────────┐ │
│  │ Comparison  │ Table                            │ │
│  │ Rich browse │ Card Grid                        │ │
│  │ Sequential  │ List                             │ │
│  │ Metrics     │ Statistic                        │ │
│  │ Trend       │ Line Chart                       │ │
│  │ Proportion  │ Pie/Donut Chart                  │ │
│  │ Ranking     │ Bar Chart                        │ │
│  │ Progress    │ Progress Bar / Steps             │ │
│  └─────────────┴──────────────────────────────────┘ │
│                                                     │
│  ACTION 操作                                         │
│  ┌─────────────┬──────────────────────────────────┐ │
│  │ Primary     │ Filled Button (max 1 per area)   │ │
│  │ Secondary   │ Outlined Button                  │ │
│  │ Tertiary    │ Text Button                      │ │
│  │ Danger      │ Danger Button + Confirm          │ │
│  │ Quick       │ Icon Button                      │ │
│  │ Main action │ FAB (max 1 per screen)           │ │
│  │ Batch       │ Dropdown Button                  │ │
│  └─────────────┴──────────────────────────────────┘ │
│                                                     │
│  NAVIGATION 导航                                     │
│  ┌─────────────┬──────────────────────────────────┐ │
│  │ Global (few)│ Top Navigation                   │ │
│  │ Global(many)│ Side Navigation                  │ │
│  │ In-page     │ Tabs (2-7 items)                 │ │
│  │ Hierarchy   │ Breadcrumb (3-5 levels)          │ │
│  │ Sequence    │ Steps / Stepper                  │ │
│  │ Long page   │ Anchor Links                     │ │
│  │ Large data  │ Pagination                       │ │
│  └─────────────┴──────────────────────────────────┘ │
│                                                     │
│  FEEDBACK 反馈                                       │
│  ┌─────────────┬──────────────────────────────────┐ │
│  │ Auto-dismiss│ Toast / Message (3-7s)           │ │
│  │ Needs action│ Modal / Dialog                   │ │
│  │ Detail panel│ Drawer                           │ │
│  │ Brief hint  │ Tooltip                          │ │
│  │ Rich hint   │ Popover                          │ │
│  │ System alert│ Notification / Alert Banner      │ │
│  │ Result      │ Result Page                      │ │
│  └─────────────┴──────────────────────────────────┘ │
│                                                     │
└─────────────────────────────────────────────────────┘
```

---

## 11. Cross-references 交叉引用

### 11.1 Theoretical Foundations 理论基础

| Source 来源 | Key Concept 关键概念 | Application to Component Selection 在组件选型中的应用 |
|---|---|---|
| Don Norman, "Design of Everyday Things" | **Affordances** 示能性 | Components must visually suggest their function. A button looks pressable; a slider looks draggable. 组件必须在视觉上暗示其功能。 |
| Don Norman | **Signifiers** 意符 | Visual cues that indicate where and how to interact. Placeholder text, icons, and labels are signifiers. 表示在哪里以及如何交互的视觉线索。 |
| Don Norman | **Constraints** 约束 | Good components prevent errors by constraining input. DatePicker prevents invalid dates. 好的组件通过约束输入来防止错误。 |
| Don Norman | **Feedback** 反馈 | Every action should produce visible feedback. Toggle switches show state change; buttons show press state. 每个操作都应产生可见反馈。 |
| Steve Krug, "Don't Make Me Think" | **Self-evident UI** 不言自明的UI | Component choice should make the interface self-explanatory. No manual needed. 组件选择应使界面不言自明。 |
| Steve Krug | **Minimize clicks** 最小化点击 | Choose components that require fewer interaction steps for the given task. 选择给定任务需要更少交互步骤的组件。 |
| George Miller | **7±2 Rule** 7±2法则 | Limit visible options, nav items, and tabs to roughly 7 items. 将可见选项、导航项和标签页限制在约7项。 |
| William Hick | **Hick's Law** 希克定律 | More choices = slower decisions. Reduce visible options through progressive disclosure. 更多选择=更慢的决策。通过渐进式披露减少可见选项。 |
| Jakob Nielsen | **Recognition over Recall** 识别优于回忆 | Show options (radio) rather than requiring users to remember them (free text). 展示选项而非要求用户记住它们。 |
| Fitts's Law | **Target Size** 目标大小 | Larger, closer targets are faster to reach. Buttons need adequate size; mobile needs 44px+ targets. 更大、更近的目标更快到达。 |

### 11.2 Design System References 设计系统参考

| Design System 设计系统 | Decision Tree Resources 决策树资源 |
|---|---|
| **Ant Design** (Alibaba) | Navigation patterns, form patterns, data entry, data display guidelines 导航模式、表单模式、数据录入、数据展示指南 |
| **Material Design 3** (Google) | Button hierarchy (5 types), FAB guidelines, component anatomy 按钮层级（5种）、FAB指南、组件解剖 |
| **Carbon Design System** (IBM) | Dialog pattern, notification pattern, form pattern 对话框模式、通知模式、表单模式 |
| **Lightning Design System** (Salesforce) | Feedback spectrum (discreet → urgent), notification patterns 反馈频谱（不打断→紧急）、通知模式 |
| **Fluent 2** (Microsoft) | Toast component guidelines, dialog patterns 吐司组件指南、对话框模式 |
| **Doctolib Design System** | Form component decision tree, help component tree, error design tree, CTA tree 表单组件决策树、帮助组件树、错误设计树、CTA树 |
| **Workday Canvas** | Notification tree, loading UX tree, truncation tree, error/alert tree 通知树、加载UX树、截断树、错误/警告树 |
| **Basis Design System** | Selection controls flowchart (interactive tool) 选择控件流程图（交互工具） |
| **PatternFly** (Red Hat) | Data list vs. table guidelines 数据列表vs.表格指南 |

### 11.3 Key Articles & Resources 关键文章与资源

- Vitaly Friedman, "Decision Trees For UI Components" — Smashing Magazine, 2024
  系统化介绍决策树方法在UI组件选择中的应用
- Runi Goswami (Lyft), "A Better Segmented Control" — Form components decision tree
  Lyft团队的表单组件决策树，将下拉作为最后手段
- UX Patterns Dev — "Dropdown vs Radio vs Checkbox: Choosing the Right Form Input"
  详细对比不同表单输入组件的选择标准
- UX Patterns Dev — "Table vs List vs Cards: When to Use Each Data Display Pattern"
  数据展示模式的选择指南
- Carbon Design System — "Dialog Pattern"
  IBM的对话框设计模式完整指南

---

## Summary 总结

Component selection is fundamentally about **matching the component's affordance to the user's cognitive model and task requirements**. The three most important questions to ask are:
组件选型从根本上是关于**将组件的示能性与用户的认知模型和任务需求相匹配**。最重要的三个问题是：

1. **What is the nature of the interaction?** (Input / Display / Action / Navigation / Feedback)
   **交互的本质是什么？**（输入/展示/操作/导航/反馈）

2. **What is the data scale?** (This single factor determines most component choices)
   **数据规模是多少？**（这个单一因素决定了大多数组件选择）

3. **What is the least disruptive component** that adequately serves the purpose?
   **能充分满足目的的最不打断的组件是什么？**

When in doubt, choose the component that **exposes** information rather than hiding it, **constrains** input rather than allowing free-form, and requires the **fewest interaction steps** to complete the task.
当有疑问时，选择**暴露**信息而非隐藏、**约束**输入而非允许自由格式、需要**最少交互步骤**来完成任务的组件。
