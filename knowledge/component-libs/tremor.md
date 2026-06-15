# Tremor — React Dashboard & Chart Component Library

| Field          | Value                                               |
| -------------- | --------------------------------------------------- |
| Name           | Tremor                                              |
| Publisher      | Tremor Labs (acquired by Vercel)                    |
| URL            | https://tremor.so                                   |
| NPM (classic)  | https://www.npmjs.com/package/@tremor/react          |
| NPM (raw)      | https://npm.tremor.so                                |
| GitHub         | https://github.com/tremorlabs                       |
| Stars          | ~16.5K GitHub stars                                  |
| Downloads      | 300K+ monthly NPM downloads                         |
| License        | Apache-2.0                                           |
| Study Date     | 2026-02-18                                           |
| Author         | zhi.qu                                              |

---

## 1. Overview 概述

Tremor is a **purpose-built React component library for dashboards, analytics, and data-dense interfaces**. Every component was designed to make it trivially easy to build production-quality analytical UIs.

### Key Characteristics 核心特征

- **Dashboard-first (仪表盘优先)**: 35+ components for analytics, KPIs, and data visualization
- **Enterprise adoption (企业级采用)**: Used by Vercel, Stripe, Tinybird, Cal.com
- **Two distribution models (两种分发模型)**:
  - `@tremor/react` — traditional npm package (v3.x), install-and-import
  - Tremor Raw — copy-and-paste components (tremor.so), full source ownership
- **Acquired by Vercel**: accelerated development and ecosystem integration

| Dimension              | Tremor                          | General UI Kits              |
| ---------------------- | ------------------------------- | ---------------------------- |
| Primary use case       | Dashboards & analytics          | General web applications     |
| Chart support          | First-class, built-in           | Requires third-party library |
| Data formatting        | Built-in value formatters       | Manual implementation        |
| Design language        | Data-dense, information-rich    | Content & marketing-focused  |

---

## 2. Architecture 架构

### Technology Stack 技术栈

| Layer               | Technology             | Role                                |
| ------------------- | ---------------------- | ----------------------------------- |
| Styling 样式         | Tailwind CSS (v3/v4)   | Utility-first styling, theming      |
| Primitives 原语      | Radix UI               | Accessible headless UI primitives   |
| Charts 图表          | Recharts               | SVG-based responsive charting       |
| Date Picking 日期选择 | React Day Picker       | Calendar & date range selection     |
| Icons 图标           | Remix Icon             | Icon set via `@remixicon/react`     |

### Two Architecture Models 两种架构模型

**@tremor/react (Component Library)** — `npm install @tremor/react`, then import. Simple, fast to adopt, limited customization depth.

**Tremor Raw (Copy-and-Paste)** — Copy source files into your project. Full customization, no dependency lock-in. Inspired by shadcn/ui: "Sometimes copy and paste can be better than using the wrong abstraction."

| Category 分类         | Count | Examples                                        |
| --------------------- | ----- | ----------------------------------------------- |
| Visualizations 可视化  | 11    | AreaChart, BarChart, LineChart, DonutChart, etc. |
| UI Components UI组件   | 18    | Card, Badge, Button, Table, Dialog, etc.        |
| Input Components 输入  | 8     | TextInput, NumberInput, Select, DatePicker, etc. |
| Layout Components 布局 | 3     | Grid, Flex, Divider                             |

---

## 3. Design Philosophy 设计理念

1. **Beautiful defaults, simple props (优美默认，简单属性)** — Production-ready styling out of the box
2. **Data density over whitespace (数据密度优先)** — Information density appropriate for analytical interfaces
3. **Progressive disclosure (渐进式披露)** — Sparklines summarize, full charts elaborate
4. **Composable building blocks (可组合积木)** — KPI card = Card + Text + Metric + SparkChart
5. **Accessibility first (无障碍优先)** — Radix UI primitives ensure keyboard nav, screen reader support, ARIA

### Design Language 设计语言

- Subtle shadows and borders, muted palette with accent data highlights
- Border-radius: `tremor-small: 0.375rem`, `tremor-default: 0.5rem`, `tremor-full: 9999px`
- Typography scale: `tremor-metric: 1.875rem/2.25rem` for KPI values
- Dark mode as first-class citizen

---

## 4. Chart Components 图表组件

All charts share a common API pattern (通用 API 模式):

```tsx
<ChartComponent
  data={data}                              // any[] — data objects
  index="date"                             // string — x-axis key
  categories={["Sales", "Profit"]}         // string[] — data series
  colors={["blue", "emerald"]}             // color palette
  valueFormatter={(v) => `$${v}`}          // y-axis formatting
  showLegend={true} showTooltip={true} showGridLines={true}
  showAnimation={false} animationDuration={900}
  customTooltip={CustomTooltipComponent}   // override tooltip
  onValueChange={(v) => handleClick(v)}    // click interaction
/>
```

### 4.1 AreaChart 面积图

Best for: trends over time, volume comparison, cumulative data.

```tsx
<AreaChart
  data={data} index="date" categories={["Sales", "Profit"]}
  colors={["blue", "emerald"]}
  showGradient={true}       // gradient fill below line
  curveType="linear"        // "linear" | "natural" | "monotone" | "step"
  stack={false}             // stacked areas (堆叠)
  connectNulls={false}      // bridge null gaps
  autoMinValue={false}      // auto y-axis min
  startEndOnly={false}      // show only first/last x labels
  yAxisWidth={56}
  rotateLabelX={{ angle: -45, verticalShift: 15 }}
/>
```

Variants: Stacked (`stack={true}`), Percentage (`stack + relative`), Gradient (`showGradient`), Sparkline (`SparkAreaChart`)

### 4.2 BarChart 柱状图

Best for: categorical comparison, ranking, part-to-whole.

```tsx
<BarChart
  data={data} index="category" categories={["Revenue", "Cost"]}
  layout="horizontal"   // "horizontal" (vertical bars) | "vertical" (horizontal bars)
  stack={false}          // stack bars (堆叠)
  relative={false}       // 100% stacked (百分比堆叠)
/>
```

Variants: Vertical, Stacked, Grouped, 100% Stacked, Conditional formatting, Gradient bars

### 4.3 LineChart 折线图

Best for: trends, multi-series comparison over continuous axis.

```tsx
<LineChart
  data={data} index="month" categories={["Desktop", "Mobile"]}
  curveType="monotone"   // line interpolation
  connectNulls={true}    // bridge null data
/>
```

### 4.4 DonutChart 环形图

Best for: part-to-whole relationships, distribution.

```tsx
<DonutChart
  data={[{ name: "Desktop", value: 1230 }, ...]}
  index="name"
  category="value"           // singular, not categories[]
  variant="donut"            // "donut" | "pie"
  label="Total Traffic"      // center label (donut only)
  showLabel={true}
/>
```

### 4.5 ScatterChart 散点图

Best for: correlation, outlier detection, multi-dimensional comparison.

```tsx
<ScatterChart
  data={data}
  x="gdpPerCapita"          // x-axis key (not index)
  y="lifeExpectancy"         // y-axis key
  category="continent"       // color grouping
  size="population"          // bubble size (optional)
  sizeRange={[1, 1000]}      // bubble size range
  showOpacity={true}         // for overlapping points
  xAxisLabel="GDP" yAxisLabel="Life Expectancy"
/>
```

### 4.6 FunnelChart 漏斗图

Best for: conversion funnels, pipeline stages, drop-off analysis.

```tsx
<FunnelChart
  data={[{ name: "Visitors", value: 5000 }, { name: "Sign-ups", value: 2500 }, ...]}
  calculateFrom="first"       // "first" | "previous" — drop-off base
  evolutionGradient={false}    // gradient between bars
  variant="center"             // "center" | "base" — alignment
  showArrow={true}             // arrow indicators
  barGap="20%"
/>
```

### 4.7 ComboChart 组合图

Best for: comparing metrics with different scales (bar + line overlay).

```tsx
<ComboChart
  data={data} index="month" enableBiAxial={true}
  barSeries={{ categories: ["Revenue"], colors: ["blue"] }}
  lineSeries={{ categories: ["Conversion Rate"], colors: ["emerald"] }}
/>
```

### 4.8 SparkChart 迷你图

Compact inline trend indicators for KPI cards.

```tsx
<SparkAreaChart data={data} index="date" categories={["Sales"]} colors={["emerald"]} className="h-8 w-20" />
<SparkLineChart data={data} index="date" categories={["Sales"]} colors={["blue"]} className="h-8 w-20" />
<SparkBarChart  data={data} index="date" categories={["Sales"]} colors={["amber"]} className="h-8 w-20" />
```

### 4.9 Chart Customization 图表定制

**Custom Tooltip (自定义提示框):**
```tsx
const CustomTooltip = ({ payload, active, label }) => {
  if (!active || !payload) return null;
  return (
    <div className="rounded-tremor-default border bg-white p-2 shadow-tremor-dropdown">
      <p className="font-medium">{label}</p>
      {payload.map((item, idx) => (
        <p key={idx}>{item.dataKey}: {item.value}</p>
      ))}
    </div>
  );
};
```

**Value Formatters (值格式化器):**
```tsx
const currency  = (v: number) => `$${Intl.NumberFormat("en-US").format(v)}`;
const compact   = (v: number) => Intl.NumberFormat("en", { notation: "compact" }).format(v);
const percent   = (v: number) => `${v.toFixed(1)}%`;
```

**Default color palette**: `blue`, `emerald`, `violet`, `amber`, `gray`, `cyan`, `pink`, `lime`, `fuchsia`. Custom HEX supported: `colors={["blue", "#ffcc33"]}` (requires Tailwind safelist).

---

## 5. UI Components UI 组件

### Data Display 数据展示

```tsx
// Card (卡片) — primary dashboard container
<Card decoration="top" decorationColor="blue">
  <Text>Revenue</Text>
  <Metric>$71,465</Metric>
</Card>

// Table (表格) — full subcomponent control
<Table>
  <TableHead><TableRow><TableHeaderCell>Name</TableHeaderCell></TableRow></TableHead>
  <TableBody>
    <TableRow><TableCell>Acme</TableCell></TableRow>
  </TableBody>
</Table>

// Badge (标记), BarList (条形列表), Tracker (追踪器)
<Badge color="emerald">Active</Badge>
<BarList data={[{ name: "/home", value: 843 }]} valueFormatter={(v) => `${v} visits`} />
<Tracker data={[{ color: "emerald", tooltip: "OK" }, { color: "rose", tooltip: "Down" }]} />

// CategoryBar (分类条) with marker
<CategoryBar values={[35, 25, 40]} colors={["emerald", "amber", "rose"]} markerValue={68} />

// ProgressBar (进度条), ProgressCircle (进度环)
<ProgressBar value={72} color="blue" />
<ProgressCircle value={75} size="md"><span>75%</span></ProgressCircle>

// List (列表), Legend (图例)
<List><ListItem><span>Revenue</span><span>$45K</span></ListItem></List>
<Legend categories={["Sales", "Costs"]} colors={["blue", "rose"]} />
```

### Data Input 数据输入

```tsx
<TextInput placeholder="Search..." icon={SearchIcon} />
<NumberInput min={0} max={1000} step={10} enableStepper={true} />
<Select defaultValue="1"><SelectItem value="1">Option 1</SelectItem></Select>
<MultiSelect><MultiSelectItem value="a">A</MultiSelectItem></MultiSelect>
<SearchSelect placeholder="Search...">{items.map(i => <SearchSelectItem key={i.id} value={i.id}>{i.name}</SearchSelectItem>)}</SearchSelect>
<DatePicker enableYearNavigation={true} />
<DateRangePicker enableSelect={true} />
```

### Navigation, Feedback, Layout 导航、反馈、布局

```tsx
// Tabs (标签页)
<TabGroup>
  <TabList variant="line"><Tab>Overview</Tab><Tab>Detail</Tab></TabList>
  <TabPanels><TabPanel>...</TabPanel><TabPanel>...</TabPanel></TabPanels>
</TabGroup>

// Callout (提示框)
<Callout title="Alert" color="rose">Revenue dropped 15%</Callout>

// Dialog (对话框) — built on Radix UI
<Dialog><DialogTrigger>Open</DialogTrigger>
  <DialogPanel><DialogTitle>Confirm</DialogTitle></DialogPanel>
</Dialog>

// Layout: Grid, Flex, Divider
<Grid numItems={1} numItemsSm={2} numItemsLg={4} className="gap-6">...</Grid>
<Flex justifyContent="between" alignItems="center">...</Flex>
<Divider />

// Typography: Metric, Title, Subtitle, Text, Bold, Italic, Icon
<Title>Dashboard</Title>
<Metric>$45,231</Metric>
```

---

## 6. KPI Patterns KPI 模式

### Basic KPI Card 基础 KPI

```tsx
<Card>
  <Text>Total Revenue</Text>
  <Metric>$845,500</Metric>
  <Flex className="mt-4"><Text>32% of target</Text><Text>$2.6M</Text></Flex>
  <ProgressBar value={32} className="mt-2" />
</Card>
```

### KPI with Delta 带变化指标

```tsx
<Card decoration="top" decorationColor="emerald">
  <Flex justifyContent="start" className="gap-2">
    <Badge color="emerald" size="xs">+12.3%</Badge><Text>vs. last month</Text>
  </Flex>
  <Metric className="mt-2">$71,465</Metric>
</Card>
```

### KPI with Sparkline 带迷你图

```tsx
<Card>
  <Flex alignItems="start">
    <div><Text>Active Users</Text><Metric>12,450</Metric></div>
    <SparkAreaChart data={last30Days} index="date" categories={["users"]} colors={["emerald"]} className="h-10 w-24" />
  </Flex>
  <Badge color="emerald" className="mt-4">↑ 8.2%</Badge>
</Card>
```

### KPI Grid 网格

```tsx
<Grid numItems={1} numItemsSm={2} numItemsLg={4} className="gap-6">
  {kpis.map((kpi) => (
    <Card key={kpi.title}>
      <Text>{kpi.title}</Text>
      <Flex justifyContent="start" alignItems="baseline" className="gap-2 mt-1">
        <Metric>{kpi.metric}</Metric>
        <Badge color={kpi.deltaColor} size="xs">{kpi.delta}</Badge>
      </Flex>
    </Card>
  ))}
</Grid>
```

---

## 7. Dashboard Layout Patterns 仪表盘布局模式

### Overview Dashboard 概览仪表盘 (most common 最常见)

KPI row → primary chart → secondary charts → detail table:

```tsx
<main className="mx-auto max-w-7xl p-4 md:p-10">
  {/* KPI Row */}
  <Grid numItems={1} numItemsSm={2} numItemsLg={4} className="gap-6">
    <KPICard title="Revenue" value="$845K" delta="+12%" />
    {/* ... more KPIs */}
  </Grid>
  {/* Primary Chart */}
  <Card className="mt-6">
    <AreaChart className="h-72 mt-4" data={revenueData} index="date" categories={["Revenue"]} />
  </Card>
  {/* Secondary Charts */}
  <Grid numItems={1} numItemsLg={2} className="gap-6 mt-6">
    <Card><DonutChart data={channelData} index="name" category="value" /></Card>
    <Card><BarList data={pageData} /></Card>
  </Grid>
  {/* Detail Table */}
  <Card className="mt-6"><Table>...</Table></Card>
</main>
```

### Comparison Dashboard 对比仪表盘

TabGroup with side-by-side period/segment views:

```tsx
<TabGroup>
  <TabList><Tab>This Month</Tab><Tab>Last Month</Tab><Tab>YoY</Tab></TabList>
  <TabPanels><TabPanel>
    <Grid numItems={1} numItemsLg={2} className="gap-6 mt-6">
      <Card><BarChart data={currentData} /></Card>
      <Card><BarChart data={previousData} /></Card>
    </Grid>
  </TabPanel></TabPanels>
</TabGroup>
```

### Detail Dashboard 详情仪表盘

Entity header → tabbed metrics → supplementary data:

```tsx
<Card>
  <Flex><div><Title>Customer: Acme Corp</Title></div><Badge color="emerald">Active</Badge></Flex>
  <Grid numItems={3} className="gap-6 mt-6">
    <div><Text>MRR</Text><Metric>$12,450</Metric></div>
    <div><Text>Users</Text><Metric>234</Metric></div>
    <div><ProgressCircle value={85} size="sm" color="emerald"><span>85</span></ProgressCircle></div>
  </Grid>
</Card>
<TabGroup><TabList><Tab>Usage</Tab><Tab>Billing</Tab></TabList>
  <TabPanels><TabPanel><LineChart data={usageData} /></TabPanel></TabPanels>
</TabGroup>
```

### Responsive Grid 响应式网格

```tsx
<Grid numItems={1} numItemsSm={2} numItemsLg={4} className="gap-6">  {/* 1→2→4 columns */}
<Grid numItems={1} numItemsLg={2} className="gap-6">                  {/* 1→2 columns */}
```

---

## 8. Data Formatting 数据格式化

```tsx
// Currency 货币
const currency = (v: number) => new Intl.NumberFormat("en-US", { style: "currency", currency: "USD", minimumFractionDigits: 0 }).format(v);

// Compact 紧凑
const compact = (v: number) => new Intl.NumberFormat("en", { notation: "compact" }).format(v);

// Percentage 百分比
const pct = (v: number) => `${v.toFixed(1)}%`;

// Chinese yuan 人民币
const cny = (v: number) => new Intl.NumberFormat("zh-CN", { style: "currency", currency: "CNY", minimumFractionDigits: 0 }).format(v);

// Chinese compact 中文紧凑
const cnCompact = (v: number) => {
  if (v >= 1e8) return `${(v / 1e8).toFixed(1)}亿`;
  if (v >= 1e4) return `${(v / 1e4).toFixed(1)}万`;
  return v.toLocaleString("zh-CN");
};
```

Apply via `<AreaChart valueFormatter={currency} />` for y-axis, or `customTooltip` for tooltip-specific formatting.

---

## 9. Theming & Customization 主题定制

### Theme Tokens 主题令牌

Tremor uses semantic tokens in `tailwind.config.js`:

```js
tremor: {
  brand:      { faint: blue[50], muted: blue[200], subtle: blue[400], DEFAULT: blue[500], emphasis: blue[700], inverted: white },
  background: { muted: gray[50], subtle: gray[100], DEFAULT: white, emphasis: gray[700] },
  border:     { DEFAULT: gray[200] },
  content:    { subtle: gray[400], DEFAULT: gray[500], emphasis: gray[700], strong: gray[900], inverted: white },
}
// Parallel "dark-tremor" tokens for dark mode
"dark-tremor": {
  brand:      { faint: "#0B1229", DEFAULT: blue[500], emphasis: blue[400] },
  background: { muted: "#131A2B", DEFAULT: gray[900] },
  // ...
}
```

### Dark Mode 深色模式

| Strategy            | Configuration                         | Mechanism              |
| ------------------- | ------------------------------------- | ---------------------- |
| System preference   | Default (no config)                   | `prefers-color-scheme` |
| Manual toggle       | `darkMode: "class"` in tailwind.config | `.dark` class on `<html>` |

Recommended: `next-themes` for Next.js apps.

### Custom Chart Colors 自定义图表颜色

Named Tailwind colors work out of the box. Custom HEX needs safelist:

```js
// tailwind.config.js safelist
["[#ffcc33]"].flatMap((c) => [
  `bg-${c}`, `fill-${c}`, `stroke-${c}`, `text-${c}`,
  `border-${c}`, `ring-${c}`, `hover:bg-${c}`,
]),
```

### chartColors Utility 颜色工具

Centralized in `chartUtils.ts`: maps color names to `bg`, `stroke`, `fill`, `text` classes. Helpers: `constructCategoryColors()`, `getColorClassName()`, `getYAxisDomain()`.

### Typography & Sizing 排版尺寸

| Token            | Size              | Usage             |
| ---------------- | ----------------- | ----------------- |
| `tremor-label`   | 0.75rem / 1rem    | Axis labels       |
| `tremor-default` | 0.875rem / 1.25rem | Body text         |
| `tremor-title`   | 1.125rem / 1.75rem | Section headers   |
| `tremor-metric`  | 1.875rem / 2.25rem | KPI values        |

---

## 10. Integration Patterns 集成模式

### Next.js Server Component 服务端组件

```tsx
// app/dashboard/page.tsx — Server Component
export default async function DashboardPage() {
  const data = await getRevenueData(); // direct DB query
  return <DashboardCharts data={data} />;
}

// app/dashboard/charts.tsx — Client Component (needed for interactivity)
"use client";
export function DashboardCharts({ data }) {
  return <AreaChart data={data} index="date" categories={["revenue"]} onValueChange={(v) => console.log(v)} />;
}
```

### Real-Time Data 实时数据

```tsx
"use client";
export function RealtimeMetrics() {
  const [data, setData] = useState([]);
  useEffect(() => {
    const interval = setInterval(async () => {
      const res = await fetch("/api/metrics");
      const pt = await res.json();
      setData((prev) => [...prev.slice(-59), pt]); // rolling 60 points
    }, 5000);
    return () => clearInterval(interval);
  }, []);
  return <AreaChart data={data} index="timestamp" categories={["value"]} showAnimation={false} />;
}
```

### SWR / React Query

```tsx
const { data, isLoading } = useSWR("/api/sales", fetcher, { refreshInterval: 30000 });
if (isLoading) return <Card className="h-72 animate-pulse" />;
return <BarChart data={data} index="region" categories={["sales"]} />;
```

### Installation 安装

```bash
# @tremor/react
npm install @tremor/react

# Tremor Raw — install deps, then copy components from tremor.so
npm install tailwind-variants clsx @remixicon/react
npm install @radix-ui/react-dialog @radix-ui/react-select  # per component
```

---

## 11. Best Practices 最佳实践

### Choosing the Right Chart 选择正确的图表

| Data Question 数据问题             | Chart 图表                 | Component                     |
| --------------------------------- | ------------------------- | ----------------------------- |
| Change over time 随时间变化         | Area / Line               | `AreaChart` / `LineChart`     |
| Compare categories 分类比较        | Bar                       | `BarChart`                    |
| Rank items 排名                    | Horizontal bar            | `BarChart layout="vertical"` / `BarList` |
| Part of whole 占比                 | Donut / Pie               | `DonutChart`                  |
| Correlation 相关性                 | Scatter                   | `ScatterChart`                |
| Conversion funnel 转化漏斗         | Funnel                    | `FunnelChart`                 |
| Inline trend 趋势                  | Spark                     | `SparkAreaChart`              |
| Status timeline 状态               | Tracker                   | `Tracker`                     |
| Goal progress 目标进度             | Progress                  | `ProgressBar` / `ProgressCircle` |
| Multi-scale metrics 多量纲指标     | Combo                     | `ComboChart`                  |

### Dashboard Design Principles 仪表盘设计原则

1. **Hierarchy (层级)**: KPIs top → charts middle → tables bottom. Scan top-down.
2. **Limit density (控制密度)**: Max 4-6 charts per viewport. Use tabs for more.
3. **Consistent formatting (统一格式)**: Same `valueFormatter` for related metrics.
4. **Color with purpose (有意图用色)**: `emerald`=positive, `rose`=negative, `amber`=warning, `gray`=neutral.
5. **Responsive (响应式)**: Grid handles breakpoints. Charts need explicit height (`h-72`).
6. **Loading states (加载状态)**: Skeleton cards (`animate-pulse`) while fetching.
7. **Intentional interactivity (有意图的交互)**: `onValueChange` for drill-down, not decoration.

### Performance 性能

- Fetch/aggregate in Server Components, render interactive charts in Client Components
- `showAnimation={false}` for frequently updating charts
- Don't send 10K rows to render 30 data points — aggregate server-side
- Virtualize 100+ row tables

### Common Pitfalls 常见陷阱

| Pitfall 陷阱                              | Solution 解决方案                           |
| ---------------------------------------- | ------------------------------------------ |
| `h-full` chart height doesn't work       | Use fixed: `h-72`, `h-[500px]`             |
| Custom HEX colors not rendering          | Add to Tailwind safelist                    |
| Dark mode colors wrong                   | Configure `dark-tremor` tokens             |
| Server component error with onValueChange | Wrap in `"use client"` component           |
| Legend wraps awkwardly                    | `enableLegendSlider={true}`                |
| X-axis labels overlap                    | `rotateLabelX` or `startEndOnly`           |

### When NOT to Use Tremor 何时不用

- Heavy custom viz (maps, network graphs, complex D3)
- Non-dashboard UIs (marketing, e-commerce — use shadcn/ui)
- Pixel-perfect branded charts beyond token customization
- Non-React stacks

---

## 12. Comparison Reference 对比参考

| Feature 特性              | Tremor              | Recharts           | Chart.js            | D3.js              |
| ------------------------ | ------------------- | ------------------ | ------------------- | ------------------ |
| Abstraction level 抽象层级 | High (dashboard)   | Medium (chart)     | Medium (chart)      | Low (primitives)   |
| React-native             | Yes                 | Yes                | Wrapper needed      | Wrapper needed     |
| Tailwind integration      | Native              | Manual             | Manual              | Manual             |
| Non-chart UI             | 25+                 | None               | None                | None               |
| Dark mode                | Built-in            | Manual             | Manual              | Manual             |
| Learning curve 学习曲线   | Low                 | Medium             | Medium              | High               |
| Best for 最佳用途        | Analytics dashboards | Custom charts      | Simple charts       | Complex custom viz |

---

*Last updated: 2026-02-18 | Source: tremor.so, npm.tremor.so, GitHub*
