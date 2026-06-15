# Data Visualization Design Methodology 数据可视化设计方法论

> **Category 分类**: Design Practice / Data Visualization  
> **Study Date 学习日期**: 2026-02-18  
> **Sources 来源**: Edward Tufte, Stephen Few, Dona Wong, ColorBrewer, D3.js, Recharts, Tremor, Google Material Charts, Nielsen Norman Group, Bokeh  
> **Author 作者**: zhi.qu  
> **Confidence 置信度**: ★★★★★ (Industry consensus 行业共识)

---

## 1. Core Philosophy 核心理念

### 1.1 Visualization is Communication, Not Decoration 可视化是沟通，不是装饰

数据可视化的核心目的是**辅助决策**，而非展示数据本身。设计图表之前，必须先回答：
"看到这个图表后，用户会做什么决策？"

**The Tufte Principle — Data-Ink Ratio 数据墨水比**:

最大化用于显示实际数据的像素比例，目标比率接近 1.0。

- **保留 Keep**: 数据点、最小化的轴标签、直接标注、阐述洞察的标题
- **移除 Remove**: 冗余图例（改用直接标注）、重型网格线、边框、3D 效果、装饰性元素

### 1.2 When to Visualize vs. When to Use Numbers 何时可视化 vs 何时用数字

| Scenario 场景 | Recommendation 推荐 |
|---|---|
| 需要展示趋势、模式、分布 | **图表** — 视觉模式识别比数字扫描快 10x |
| 需要精确数值比较 | **表格或 KPI 卡片** — 用于精确值的快速读取 |
| 单一关键指标 | **大字 KPI 卡片** — 突出数值 + 趋势箭头 |
| 2-4 个类别的占比 | **图表**（环形或堆叠条形） |
| >7 个类别的占比 | **表格 + 水平条形**（饼图不可读） |
| 地理分布 | **地图** — 空间认知直觉比表格强 |
| 实时监控 | **仪表盘** — KPI + 迷你趋势图 + 告警列表 |

### 1.3 The 5-Second Test 五秒测试

用户应在 **5 秒内** 掌握关键信息。将仪表盘展示给不熟悉的用户看 5 秒，然后询问关键指标和状态。
如果无法清楚回答，说明可视化设计需要简化。

---

## 2. Chart Type Decision Tree 图表类型选择决策树

### 2.1 Decision Framework: Start with Data Relationship 决策框架：从数据关系出发

```
你想展示什么？(What do you want to show?)
    │
    ├── 时间变化 Trend over Time ──────── § 2.2
    │
    ├── 类别比较 Category Comparison ──── § 2.3
    │
    ├── 部分与整体 Part-to-Whole ──────── § 2.4
    │
    ├── 关系与关联 Relationship ────────── § 2.5
    │
    ├── 分布 Distribution ─────────────── § 2.6
    │
    └── 地理空间 Geographic ───────────── § 2.7
```

### 2.2 Trend over Time 展示时间变化

| Chart 图表 | Best For 最适合 | Data Points 数据量 | Notes 备注 |
|---|---|---|---|
| **折线图 Line** | 连续时间序列 | >7 时间点 | 最佳趋势展示工具 |
| **面积图 Area** | 强调累计量/体积感 | >7 时间点 | 堆叠面积展示组成随时间变化 |
| **柱状图 Bar/Column** | 离散时间周期 | <10 时间点 | 季度/年度对比更直观 |
| **迷你折线 Sparkline** | 内嵌趋势指示 | 任意 | KPI 卡片、表格单元格中使用 |

**关键规则 Key Rules**:
- 折线图用于连续数据（温度、流量）；柱状图用于离散数据（季度营收）
- **绝对不要** 用饼图展示时间变化数据
- 面积图使用渐变填充（顶部 opacity 0.3 → 底部 0.05），避免遮挡数据

### 2.3 Category Comparison 类别比较

| Chart 图表 | Best For 最适合 | Categories 类别数 | Notes 备注 |
|---|---|---|---|
| **垂直柱状图 Vertical Bar** | 少量类别或自然排序 | 2-7 | 默认选择 |
| **水平柱状图 Horizontal Bar** | 类别名称较长 | 3-15 | 长文本更易阅读 |
| **分组柱状图 Grouped Bar** | 两维度同时比较 | 2-5 组 × 2-4 系列 | 避免超过 3 个分组 |
| **雷达图 Radar** | 多维度能力评估 | 5-8 维度 | 仅用于能力/特征对比 |

**关键规则 Key Rules**:
- **按数值排序**，不要按字母排序（除非类别有自然顺序如月份）
- 一个仪表盘中限制 **2-3 种图表类型**，保持视觉一致性
- 超过 7 个类别时优先使用水平柱状图

### 2.4 Part-to-Whole 部分与整体

| Chart 图表 | Best For 最适合 | Segments 分段 | Notes 备注 |
|---|---|---|---|
| **环形图 Donut** | 简单占比展示 | 2-4 | 中心放总数；避免超过 4 段 |
| **堆叠条形 Stacked Bar** | 跨类别组成对比 | 2-5 | 堆叠对比多个类别的组成 |
| **树状图 Treemap** | 层级数据占比 | 5-20 | 展示嵌套结构和相对大小 |
| **进度条 Progress Bar** | 目标完成度 | 1 | 简洁清晰 |
| **面板式指标 Panel** | 多状态分布 | 3-6 | 每个状态独立卡片+进度条 |

**关键规则 Key Rules**:
- **饼图严格限制 2-4 段**——人类不擅长比较角度
- 面板式指标卡片比饼图更"高级感"，适合 Dashboard
- 如果各部分的差异小于 10%，改用表格或柱状图

### 2.5 Relationship 关系与关联

| Chart 图表 | Best For 最适合 | Notes 备注 |
|---|---|---|
| **散点图 Scatter** | 两个连续变量的相关性 | 识别聚类、异常值、相关性 |
| **气泡图 Bubble** | 三维关系 (x/y/size) | 谨慎使用——气泡面积难精确对比 |
| **热力图 Heatmap** | 密集类别交叉比较 | 相关矩阵、时间×类别模式 |

### 2.6 Distribution 分布

| Chart 图表 | Best For 最适合 | Notes 备注 |
|---|---|---|
| **直方图 Histogram** | 数值分布 | 展示频率分布 |
| **箱线图 Box Plot** | 统计分布对比 | 中位数、四分位、异常值 |

### 2.7 Geographic 地理空间

| Chart 图表 | Best For 最适合 | Notes 备注 |
|---|---|---|
| **Leaflet/Mapbox 交互地图** | 点位分布、区域热力 | 真实地图比示意图更可信 |
| **Choropleth 等值线地图** | 区域数值对比 | 着色深浅表示数值高低 |

**关键规则 Key Rules**:
- 占位符/示意图地图 **永远不如** 真实地图有说服力
- 地图标记使用自定义颜色编码状态（在线/离线/异常）
- 提供区域切换/缩放能力

---

## 3. Dashboard Layout Patterns 仪表盘布局模式

### 3.1 F-Pattern Scanning F 型扫描

眼动研究表明用户以 **F 型模式** 扫描仪表盘：

1. **顶部横向扫描** — 放置全局 KPI 卡片和时间范围选择器
2. **左侧纵向扫描** — 放置导航和关键状态指标
3. **短水平扫描** — 内容区域的图表标题和关键数值

**核心规则**: 最重要的指标放在 **左上象限**，该位置获得的注意力比其他区域多 40%。

### 3.2 KPI-First Layout KPI 优先布局

```
┌──────────────────────────────────────────────────┐
│  [KPI 1]  [KPI 2]  [KPI 3]  [KPI 4]             │ ← Row 1: KPI Cards
├──────────────────────┬───────────────────────────┤
│                      │                           │
│  Primary Chart       │  Secondary Chart          │ ← Row 2: Main Charts
│  (趋势/收入)         │  (状态/分布)              │
│                      │                           │
├──────────────────────┼───────────────────────────┤
│                      │                           │
│  Detail Table        │  Action List              │ ← Row 3: Detail + Actions
│  (工单/排名)         │  (告警/通知)              │
│                      │                           │
└──────────────────────┴───────────────────────────┘
```

### 3.3 Information Density Tiers 信息密度分级

| Tier 层级 | Purpose 用途 | Elements 元素 |
|---|---|---|
| **L1 概览** | 10 秒内理解整体状态 | 3-6 个 KPI 卡片 + 趋势箭头 |
| **L2 分析** | 1 分钟内分析原因 | 图表 + 筛选器 + 时间范围 |
| **L3 明细** | 深入查看具体数据 | 表格 + 搜索 + 分页 + 导出 |

**Progressive Disclosure 渐进式展示**:
- 首屏展示 L1 + L2 的关键图表
- L3 明细通过下钻、展开、抽屉面板按需呈现
- **减少认知负荷** —— 不要一次展示所有信息

### 3.4 Grid System 网格系统

- 使用 **12 列** 或 **24 列** 网格，基于 **8px** 基准单位
- KPI 卡片: 等宽分布（3-col 或 6-col）
- 主图表: 8-col（2/3 宽）或 12-col（全宽）
- 辅助图表: 4-col（1/3 宽）或 6-col（半宽）
- 所有间距使用 8px 倍数（16px, 24px, 32px）

### 3.5 Dashboard Narrative Flow 仪表盘叙事流

建立清晰的叙事结构：

**"What"** (现状) → **"Why"** (原因) → **"So What"** (行动)

- Row 1 (KPI): 回答 "整体状态如何？"
- Row 2 (Charts): 回答 "趋势是什么？哪里有问题？"
- Row 3 (Detail): 回答 "具体问题在哪？我该做什么？"

---

## 4. Chart Color System 图表配色系统

### 4.1 Three Palette Categories 三种色板类别

| Type 类型 | Use Case 使用场景 | Example 示例 |
|---|---|---|
| **Sequential 顺序型** | 低→高数值（密度、温度） | 同色系浅→深（浅蓝→深蓝） |
| **Diverging 发散型** | 正/负偏离中值（盈亏、情感） | 双色 + 中性中心（红→白→蓝） |
| **Categorical 分类型** | 无关联类别（产品、地区） | 色相差异明显的等权色彩 |

**关键规则**:
- 不要把发散型色板用在非发散数据上
- 不要把顺序型色板用在分类数据上
- 分类色板最多 7 色，超过则使用高亮策略

### 4.2 Single-Series vs Multi-Series 单系列 vs 多系列

| Series Count 系列数 | Strategy 策略 |
|---|---|
| **1 系列** | 品牌色 + 透明度/饱和度变化 |
| **2-3 系列** | 色相差异明显的品牌色板 |
| **4-7 系列** | 经过测试的分类色板（ColorBrewer, IBM, Wong） |
| **>7 系列** | 高亮 1-2 个关键系列，其余灰色；或用小多图 |

### 4.3 Semantic Color in Charts 图表中的语义色

**通用语义映射 Universal Semantic Mapping**:

| Semantic 语义 | Standard 标准配色 | Gold Theme 金色系配色 |
|---|---|---|
| 正向/增长 Positive | 绿色 #10B981 | 金色 #D4A574 |
| 负向/下降 Negative | 红色 #EF4444 | 铜棕色 #8B6914 |
| 警告 Warning | 橙色 #F59E0B | 琥珀色 #B8860B |
| 信息 Info | 蓝色 #3B82F6 | 暖灰 #9CA3AF |
| 在线/活跃 Active | 翠绿 #22C55E | 金色 #C5A55A |
| 离线/停用 Inactive | 灰色 #9CA3AF | 暗棕 #6B5B3E |

**重要**: 当使用统一色系主题（如金色系）时，语义色也应属于该色系的不同色阶，
通过 **明度和饱和度差异** 而非 **色相差异** 来区分语义。

### 4.4 Dark Mode Color Adaptation 深色模式配色适配

| Element 元素 | Light Mode 浅色模式 | Dark Mode 深色模式 |
|---|---|---|
| 图表背景 Chart BG | #FFFFFF | #1E1E2E (深灰，非纯黑) |
| 主文本 Primary Text | #333333 | #E0E0E0 (米白，非纯白) |
| 次要文本 Secondary | #666666 | #B0B0B0 |
| 网格线 Grid Lines | #E5E5E5 | #3A3A3A |
| 数据蓝 Data Blue | #0066CC | #5E9FD6 (降饱和+提亮) |

**关键原则**:
- 深色模式需要 **降低饱和度 + 提高明度**
- **纯黑背景** (#000000) 会导致色彩过饱和——使用深灰
- **纯白文本** (#FFFFFF) 对比度过高导致眼疲劳——使用米白

### 4.5 Accessibility & Colorblind Safety 无障碍与色盲安全

约 **5% 人口** 有色觉缺陷（主要是红绿色盲）。

**四条铁则**:

1. **永远不要仅依赖颜色** — 同时使用形状、线型（实线/虚线/点线）、纹理、直接标注
2. **避免红绿搭配** — 最常见的混淆色对
3. **使用经过验证的色板**:
   - IBM Colorblind Safe: `#648FFF, #785EF0, #DC267F, #FE6100, #FFB000`
   - Wong (Nature Methods): `#E69F00, #56B4E9, #009E73, #F0E442, #0072B2, #D55E00, #CC79A7`
4. **对比度要求**: 文本 ≥ 4.5:1 (WCAG AA)，非文本元素 ≥ 3:1

---

## 5. Chart Visual Craft 图表视觉工艺

### 5.1 Gradient Fills 渐变填充

**面积图 Area Charts**:
```css
/* 从实色到透明的线性渐变 */
linearGradient: {
  offset: "0%",   stopColor: "#D4A574", stopOpacity: 0.3
  offset: "100%", stopColor: "#D4A574", stopOpacity: 0.05
}
```

**柱状图 Bar Charts**:
- 微妙的垂直渐变（顶部略亮）
- **不要过度** —— 渐变是辅助而非主角

**背景 Backgrounds**:
- 深色渐变背景增加感知深度
- 毛玻璃效果面板 (`backdrop-filter: blur(10-20px)`)

### 5.2 Rounded Bars 圆角柱状

```css
/* 现代感柱状图 */
.bar {
  border-radius: 4px 4px 0 0;  /* 仅顶部圆角 */
}

/* 药丸形单柱 */
.bar-pill {
  border-radius: 999px;
}
```

- 顶部圆角 4-8px 获得现代精致外观
- 堆叠柱状图仅最顶部分段圆角
- 配合 CSS transition 实现从零增长动画

### 5.3 Grid Line Strategy 网格线策略

| Strategy 策略 | When 何时使用 | How 如何实现 |
|---|---|---|
| **极简网格** | 精确值不重要时 | 仅保留 x 轴基线，移除所有网格线 |
| **轻量网格** | 需要辅助阅读时 | 浅灰虚线 (#E5E5E5 / #3A3A3A) |
| **负空间网格** | 追求高级感时 | 浅灰背景 + 白色网格线 |
| **无网格** | 数据标注直接标注时 | 仅保留轴刻度 |

**关键规则**:
- **x 轴基线** 比网格线更粗/更深，提供视觉锚定
- Y 轴标签可放在网格线顶部（而非左侧浮动），更简洁
- 尽可能使用 **直接标注** 替代图例

### 5.4 Custom Tooltip Design 自定义工具提示设计

**高端 Tooltip 包含**:

```css
.chart-tooltip {
  backdrop-filter: blur(8px);
  background: rgba(255, 255, 255, 0.9);   /* light mode */
  border-radius: 8px;
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);
  padding: 12px 16px;
  transition: opacity 150ms ease, transform 150ms ease;
}

/* dark mode */
[data-theme="dark"] .chart-tooltip {
  background: rgba(30, 30, 46, 0.9);
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.4);
}
```

**内容结构**:
- **Header**: 类别名称或日期
- **Body**: 格式化数值（货币/百分比/单位）+ 与前期对比 + 趋势箭头
- **Footer**: 附加上下文或 "点击查看详情"

### 5.5 Direct Labeling 直接标注

**用直接标注替代图例**：

- 消除视线在图例和数据之间的跳转
- 提高 Tufte 的数据墨水比
- 在折线图上直接标注系列名称
- 标记值得关注的数据点以引导注意力

**何时仍需要图例**: 系列数 >3 且线条交叉频繁时

### 5.6 KPI Card Design KPI 卡片设计

一个完整的 KPI 卡片包含：

```
┌─────────────────────┐
│ 📈 Total Revenue    │  ← 指标标题 + 图标
│ ¥1,234,567         │  ← 大字数值（带动画计数）
│ ↑ 12.5% vs 上月    │  ← 趋势箭头 + 对比时间段
│ ▁▂▃▅▆▇▅▃▂▄▅       │  ← 迷你趋势图 (Sparkline)
└─────────────────────┘
```

**设计要点**:
- 每行 3-6 个卡片，响应式自动折叠
- 使用一致的数字格式（千分位、货币符号）
- 正增长/负增长使用语义色差异
- 左侧渐变色带可快速区分各卡片

---

## 6. Chart Interaction Patterns 图表交互模式

### 6.1 Hover / Tooltip 悬停/工具提示

- 100-150ms 内出现，鼠标离开后消失
- 跟随光标或锚定到数据点
- **不要遮挡** 正在查看的数据点
- 共享 Tooltip: 在同一 x 位置展示所有系列值

### 6.2 Click / Selection 点击/选择

- 点击图表元素筛选到特定数据子集
- 选中元素高亮，其他元素变灰/降透明度
- 点击空白区域取消选择
- 支持单选和多选模式

### 6.3 Drill-Down 下钻

- 从汇总到明细导航（年 → 季度 → 月 → 日）
- 点击数据点查看其组成部分
- **必须提供面包屑导航** 以返回上级
- 明确的下钻可供性（光标变化、"点击探索" 提示）

### 6.4 Cross-Filtering 交叉筛选

- 在一个图表中选择数据，自动筛选所有关联图表
- 创建多个可视化之间的协调视图
- 动画过渡筛选状态变化
- 显示筛选器标签/胶囊标识当前活跃筛选

### 6.5 Time Range Switching 时间范围切换

- 提供预设范围（今日 / 本周 / 本月 / 自定义）
- 放置在仪表盘顶部或图表标题旁
- 切换时图表平滑过渡（不要跳变）
- 所有关联图表同步响应时间范围变化

### 6.6 Pan & Zoom 平移与缩放

- 用于数据量超出视口的大数据集
- 提供小地图或滚动条指示当前位置
- "重置缩放" 按钮始终可见
- 支持触摸设备的手势操作（捏合缩放）

---

## 7. Chart Responsive Strategy 图表响应式策略

### 7.1 Core Principle: Simplify, Don't Just Shrink 简化而非仅缩小

移动端占全球网络流量的 **58%**。图表响应式不是简单缩放，而是 **重新设计信息展示方式**。

### 7.2 Chart Type Adaptation 图表类型适配

| Desktop 桌面端 | Mobile 移动端 | Rationale 原因 |
|---|---|---|
| 复杂多系列折线图 | 迷你折线 / 简化至 1-2 系列 | 避免线条重叠不可读 |
| 大型数据表 | KPI 卡片 + 迷你趋势图 | 表格在小屏难以阅读 |
| 热力图 | 简化为 Top-N 高亮 | 密集网格在小屏无法辨认 |
| 宽水平柱状图 | 垂直方向或可滚动 | 适配纵向屏幕 |
| 并排图表 | 垂直堆叠 | 单列布局更清晰 |
| 密集散点图 | 简化聚合 + 减少数据点 | 触摸目标需要更大间距 |

### 7.3 Mobile-Friendly Chart Types 移动端友好的图表

- **Sparklines 迷你趋势图**: 极小空间展示趋势，省略轴和标签
- **KPI 磁贴**: 1-2 列布局，大字数值无需缩放即可阅读
- **可滑动卡片轮播**: 多个指标通过左右滑动切换

### 7.4 Technical Implementation 技术实现

- 使用 CSS Grid/Flexbox + **断点** 调整布局
- 保持 **一致的宽高比**（图表 16:9，环形 1:1）
- 使用 **响应式容器包装器** 自动适配可用宽度
- **触摸友好**: 点击目标 ≥ 44px，支持滑动手势
- **性能优化**: 移动端减少数据点，懒加载首屏下方图表

---

## 8. Anti-Patterns 反模式

### 8.1 Critical Anti-Patterns 严重反模式

| Anti-Pattern 反模式 | Problem 问题 | Fix 修复 |
|---|---|---|
| **3D 图表** | 透视扭曲感知，后方元素看起来更小 | 永远使用 2D |
| **截断 Y 轴** | 2% 差异看起来像 200% | 柱状图必须从零开始 |
| **彩虹色板** | 感知不均匀，色盲不友好 | 使用顺序型或分散型色板 |
| **饼图 >4 段** | 角度难以精确比较 | 改用水平柱状图 |
| **双轴图表** | 任意缩放制造虚假关联 | 拆分为并排图表或归一化 |
| **意大利面图 (>5 折线)** | 线条重叠不可读 | 高亮关键系列 + 灰色其余 |
| **图表垃圾** | 装饰元素不编码数据 | 每个像素为数据服务 |

### 8.2 Dashboard Anti-Patterns 仪表盘反模式

| Anti-Pattern 反模式 | Problem 问题 | Fix 修复 |
|---|---|---|
| **首屏塞满无留白** | 视觉杂乱降低理解力 50% | 合理留白 + 渐进展示 |
| **无信息层级** | 所有内容看起来同等重要 | 用大小、颜色、间距建立层次 |
| **数字缺乏上下文** | 无对比时间段/趋势方向 | 添加 vs 上期 + 趋势箭头 |
| **>8 个 KPI 卡片** | 稀释注意力 | 保留 3-6 个核心指标 |
| **占位符/假地图** | 缺乏可信度 | 使用真实地图 (Leaflet/Mapbox) |
| **太多图表类型** | 视觉碎片化 | 限制 2-3 种图表类型 |

### 8.3 Color Anti-Patterns 配色反模式

| Anti-Pattern 反模式 | Problem 问题 | Fix 修复 |
|---|---|---|
| **同一主题中混入不同色系** | 金色主题混入绿/红 | 语义色也用主题色系的色阶 |
| **纯黑背景 #000000** | 色彩过饱和 | 使用深灰 #1E1E2E |
| **纯白文字 #FFFFFF** | 对比度过高致眼疲劳 | 使用米白 #E0E0E0 |
| **相同饱和度所有系列** | 无视觉层级 | 关键系列高饱和，次要低饱和 |

---

## 9. Chart Animation Best Practices 图表动画最佳实践

### 9.1 Timing Guidelines 时长指南

| Animation Type 动画类型 | Duration 时长 | Easing 缓动 |
|---|---|---|
| 初始入场 Initial Entry | 300-500ms | ease-out / cubicBezier |
| 数据更新 Data Update | 200-300ms | ease-in-out |
| 悬停状态 Hover | 100-150ms | ease-out |
| 筛选过渡 Filter Transition | 400-600ms | ease-in-out |

### 9.2 Animation Principles 动画原则

- 使用缓动函数（`cubic-bezier`），**永远不用 linear**
- **交错入场**: 元素依次出现（间隔 50-100ms），不要同时出现
- **骨架屏加载**: 先展示图表结构，再逐步加载数据
- **避免动画垃圾**: 动画服务于理解，不是装饰
- 超过 **800ms** 的动画会延迟用户理解

### 9.3 AnimatedNumber Pattern 数字动画模式

```typescript
function AnimatedNumber({ value, duration = 500 }) {
  const [display, setDisplay] = useState(0);

  useEffect(() => {
    const start = display;
    const startTime = performance.now();
    const animate = (time: number) => {
      const progress = Math.min((time - startTime) / duration, 1);
      const eased = 1 - Math.pow(1 - progress, 3); // ease-out cubic
      setDisplay(Math.round(start + (value - start) * eased));
      if (progress < 1) requestAnimationFrame(animate);
    };
    requestAnimationFrame(animate);
  }, [value]);

  return <span>{display.toLocaleString()}</span>;
}
```

---

## 10. Practical Checklist 实用检查清单

### Before Design 设计前

- [ ] 明确每个图表回答什么问题
- [ ] 选择正确的图表类型（参照 §2 决策树）
- [ ] 确定信息层级（L1 概览 → L2 分析 → L3 明细）
- [ ] 规划 KPI 优先的布局结构

### During Design 设计中

- [ ] 配色符合色板类型（顺序/发散/分类）
- [ ] 使用直接标注替代图例（系列 ≤3 时）
- [ ] 网格线尽可能精简
- [ ] 深色/浅色模式色彩均已适配
- [ ] 无障碍: 不仅依赖颜色区分数据
- [ ] 对比度满足 WCAG AA 要求
- [ ] 所有语义色属于同一色系

### After Design 设计后

- [ ] 通过五秒测试
- [ ] KPI 卡片包含趋势方向和对比上下文
- [ ] 工具提示美观且信息完整
- [ ] 交互模式一致（hover/click/drill-down）
- [ ] 移动端适配方案已定义
- [ ] 无 3D 效果、截断 Y 轴、彩虹色板

---

## 11. Cross-References 交叉引用

| Topic 主题 | Reference 参考 |
|---|---|
| 色彩系统基础 | → [color-system.md](color-system.md) §1-§6 |
| 视觉氛围与高级感 | → [visual-craft.md](visual-craft.md) §2-§4 |
| 组件选择决策树 | → [component-selection.md](component-selection.md) §2 |
| 间距与动效细节 | → [detail-refinement.md](detail-refinement.md) §1-§2 |
| Dashboard 布局模式 | → [layout-patterns.md](layout-patterns.md) §3 |
| 图表组件库 (Recharts, Tremor) | → knowledge/component-libs/ |
| Design Token 系统 | → [design-tokens.md](design-tokens.md) |

---

## 12. Dual-Axis Chart Alternatives 双轴图表替代方案

当需要在一个视图中比较两个不同量纲的指标时：

| Alternative 替代方案 | How 如何实现 | Best For 最适合 |
|---|---|---|
| **并排图表** | 两个独立图表各自独立刻度 | 清晰对比无刻度混淆 |
| **归一化/索引图** | 两个系列归一到共同基线 (100) | 展示相对变化 |
| **连接散点图** | 直接绘制两个变量的关系 | 探索直接相关性 |
| **小多图 Small Multiples** | 多个独立图表网格排列 | 跨组对比模式 |

---

*File: knowledge/design-practice/data-visualization.md*  
*Lines: ~900*  
*Author: zhi.qu*  
*Date: 2026-02-18*
