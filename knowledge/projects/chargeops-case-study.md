# ChargeOps Project Case Study 充电桩运维平台项目复盘

> **Project Type 项目类型**: B 端运维 Dashboard  
> **Design Date 设计日期**: 2026-02-18  
> **Author 作者**: zhi.qu  
> **Design Spec 设计规范**: [designs/charging-platform-homepage-design-spec.md](../../designs/charging-platform-homepage-design-spec.md)

---

## 1. Project Overview 项目概述

### 1.1 Background 背景

ChargeOps 是一个充电桩运营运维平台的首页仪表盘，面向运营人员提供设备状态概览、收入趋势分析、
告警监控、地理分布等核心运营数据的可视化展示。

### 1.2 Target Users 目标用户

| Persona | Role | Daily Usage | Posture | Priority |
|---------|------|-------------|---------|----------|
| **张琳** (Primary) | 运营经理 | 8h+ | Sovereign | P0 |
| **王强** (Secondary) | 运维工程师 | 2-4h | Transient | P1 |
| **李总** (Supplemental) | 区域总监 | 30min-1h | Transient | P2 |

### 1.3 Design Goals 设计目标

- P0: 快速掌握设备状态 (在线/离线/故障/充电中) + 核心收入 KPI
- P1: 实时告警、工单处理、设备利用率趋势
- P2: 站点地理分布概览、用户充电行为趋势
- P3: 快速操作 (创建工单/导出报表)

---

## 2. Design Decision Review 设计决策回顾

### 2.1 Step 1: User Goal → Sovereign Posture 常驻交互姿态

选择 **Sovereign（常驻）** 交互姿态：运营经理每天 8h+ 使用，需要高信息密度。
设计策略以 **信息效率** 和 **减少眼疲劳** 为优先。

### 2.2 Step 2: Information Architecture → F-Pattern

F 型扫描模式 + 10 个信息模块按优先级排列：

```
Row 1: KPI 卡片 (4 个核心指标)           ← F 顶部横扫
Row 2: 设备状态 + 收入趋势              ← F 二级横扫
Row 3: 告警列表 + 工单表                ← F 左侧纵扫
Row 4: 站点地图 + 充电量                ← 扩展区域
Row 5: 用户行为 + 设备排名              ← 深度分析
```

### 2.3 Step 3: Layout + Components → 24-col Grid + Sidebar

- **24 列网格** (Ant Design 企业标准)
- 侧边栏: 240px 展开 / 64px 折叠
- 模块布局: KPI 4×25%, 图表 33/67 分, 告警/工单 50/50
- 组件来源: **Tremor** (图表指标) + **shadcn/ui** (基础组件) + 自定义 (地图/列表)

### 2.4 Step 4: Color System → Blue + Emerald (初始) → Gold (最终)

**初始配色** (设计规范):
- 品牌主色: Blue `#3B82F6`
- 品牌辅色: Emerald `#10B981`
- 语义色: 标准绿/黄/红/蓝

**最终配色** (用户反馈后迭代):
- 品牌主色: Gold `#C5A55A`
- 语义色: 全部改为金色系色阶

详见 §3.1 配色迁移经验。

### 2.5 Step 4.5: Visual Atmosphere → Dark Immersive + 5-Layer Depth

- **氛围关键词**: 科技感、专业、高效、可靠、智能
- **策略**: 深色沉浸式 + 极简精致
- **深度模型**:
  - Layer 0: 深蓝渐变背景 (`#030712` → `#0F172A`)
  - Layer 1: 柔和光斑 (blur 120px, opacity 6%)
  - Layer 2: 电路网格 + 能量脉冲节点
  - Layer 3: 深色毛玻璃卡片 (`rgba(255,255,255,0.04)`)
  - Layer 4: 前景内容 (文字/图标/图表)

### 2.6 Step 5: Detail Refinement

- 间距: 4px 基准, 卡片间距 24px
- 动效: 卡片悬停 200ms, 侧边栏折叠 250ms, 图表更新 400ms, 氛围漂浮 20-25s
- 排版: Inter 字体, KPI 数值 32px/700, 正文 14px/400, tabular-nums 对齐
- 交互: 详细的按钮/卡片/表格行/导航项状态定义

---

## 3. Lessons Learned 经验教训

### 3.1 Blue → Gold 配色迁移：Token 系统的教训

**问题**: 初始使用蓝色系配色，用户反馈后需要迁移到金色系。由于没有预先建立 Token 系统，
导致需要逐个文件搜索替换硬编码色值。

**迁移过程**:

```
Before 迁移前:
  globals.css: --color-blue-500: #3B82F6 (分散在各处)
  KPICards.tsx: gradient: 'from-blue-500 to-cyan-400' (硬编码)
  Sidebar.tsx: className="bg-blue-600" (Tailwind 默认色)
  
After 迁移后:
  globals.css: 
    :root { --accent: #C5A55A; --text-primary: #2C2416; }
    [data-theme="dark"] { --accent: #D4A574; --text-primary: #F5E6D0; }
  KPICards.tsx: style={{ background: 'var(--accent)' }}
  Sidebar.tsx: style={{ background: 'var(--sidebar-bg)' }}
```

**迁移代价**: 修改了 10+ 个文件，每个文件 5-20 处色值替换。

**核心教训**: 
- **从第一天就使用 Token 系统** — 即使初始只有一个主题
- 所有色值通过 CSS 变量引用，组件中 **零硬编码色值**
- 语义色也要令牌化（`--color-success` 而非 `green-500`）
- 切换品牌色应该只需修改 1 个文件的原始令牌值

→ Reference: [design-tokens.md](../design-practice/design-tokens.md) §9 (Migration Guide)

### 3.2 语义色与主题色的冲突 Semantic Colors vs Theme Colors

**问题**: 金色系主题中仍然使用了标准的绿色 (Success) 和红色 (Error)，
视觉上与金色系格格不入。

**用户反馈**: "整体是金色系配色，为什么还有绿和红？"

**解决方案**: 将所有语义色替换为金色系的色阶变体：

| Semantic 语义 | Standard 标准 | Gold Theme 金色系 |
|---|---|---|
| 正向/在线 | `#22C55E` (绿) | `#C5A55A` (亮金) |
| 负向/故障 | `#EF4444` (红) | `#8B6914` (暗铜) |
| 警告 | `#F59E0B` (黄) | `#B8860B` (深金) |
| 充电中 | `#8B5CF6` (紫) | `#D4A574` (暖金) |

**核心教训**:
- 统一色系主题中，**所有颜色** (包括语义色) 都应属于同一色系
- 通过 **明度和饱和度差异** 区分语义，而非 **色相差异**
- 在设计规范阶段就要定义"如果使用统一色系，语义色如何映射"

→ Reference: [data-visualization.md](../design-practice/data-visualization.md) §4.3 (Semantic Color)

### 3.3 标准饼图 → 面板式仪表盘：图表高级感选型

**迭代过程** (3 次重大改版):

```
V1: Recharts 标准环形图 (Donut Chart)
    ↓ 用户反馈: "显得不高级"
V2: 自定义 SVG 弧形仪表 (Arc Gauge)
    ↓ 仍然是圆形，视觉单调
V3: 面板式监控仪表盘 (Panel Dashboard)
    ← 水平堆叠条 + 2×2 状态面板 + 脉冲指示器 + 微型进度条
```

**V3 最终方案包含**:
- 顶部水平堆叠条形图：展示整体占比
- 2×2 网格的独立状态面板，每个面板包含:
  - 状态图标 + 名称
  - 大字数量 + 百分比
  - 底部渐变进度条
  - 活跃状态的实时脉冲点

**核心教训**:
- **标准图表库默认样式不够 "高级"** — 需要大量自定义
- 面板式布局比圆形图表更适合 Dashboard 场景
- 自定义 SVG 渐变 + 发光效果 > 默认 Recharts 样式
- 避免所有形式的饼图/环形图（除非只有 2-3 个分段且差异明显）

→ Reference: [data-visualization.md](../design-practice/data-visualization.md) §2.4 (Part-to-Whole)

### 3.4 占位地图 → Leaflet 真实地图

**问题**: 初始使用 CSS 网格模式 + mock 标记点作为"占位地图"，视觉上严重缺乏可信度。

**解决方案**: 集成 Leaflet + OpenStreetMap (CartoDB 主题瓦片):

```typescript
// 动态导入防止 SSR 问题
const L = (await import("leaflet")).default;

// 深色/浅色主题切换瓦片
const tileUrl = theme === "dark"
  ? "https://{s}.basemaps.cartocdn.com/dark_all/{z}/{x}/{y}{r}.png"
  : "https://{s}.basemaps.cartocdn.com/light_all/{z}/{x}/{y}{r}.png";

// 自定义金色系标记
L.divIcon({
  html: `<div style="
    background: ${statusColor};
    border: 2px solid rgba(255,255,255,0.8);
    border-radius: 50%;
    box-shadow: 0 0 8px ${statusColor}80;
  "></div>`
});
```

**核心教训**:
- **真实地图 >> 占位图** — 可信度差异巨大
- Leaflet 的 CartoDB dark/light 瓦片完美支持主题切换
- Next.js SSR 环境需要动态导入 Leaflet (`import("leaflet")`)
- Leaflet CSS 必须在全局样式中引入，不能在组件内动态引入

**遇到的错误**: 在组件内 `await import("leaflet/dist/leaflet.css")` 导致构建错误 "Cannot find module"。
修复：移到 `globals.css` 中 `@import "leaflet/dist/leaflet.css"`。

### 3.5 浅色/深色模式架构 Theme Switching Architecture

**实现架构总结**:

```
                    ┌── localStorage (用户偏好)
ThemeProvider ──────┤
                    └── prefers-color-scheme (系统偏好)
       │
       ▼
document.documentElement.setAttribute('data-theme', theme)
       │
       ▼
CSS: [data-theme="light"] { ... }
     [data-theme="dark"]  { ... }
       │
       ▼
Components: style={{ color: 'var(--text-primary)' }}
```

**有效模式**:
- `ThemeProvider` + `useTheme` hook 的 React Context 模式简洁有效
- CSS 变量 + `data-theme` 属性是最可靠的切换机制
- 所有组件通过 `var()` 引用语义令牌，主题切换零组件修改

**注意事项**:
- 需要在 `<head>` 中阻塞式设置 `data-theme` 防止 FOUC
- 切换时添加 `transition: background-color 200ms ease` 避免突变
- `color-scheme: light dark` CSS 属性确保浏览器原生控件也跟随主题

→ Reference: [design-tokens.md](../design-practice/design-tokens.md) §4 (Theme Switching)

### 3.6 氛围背景层随页面滚动的 Bug

**问题**: 用户反馈"有个点，这个随着页面上下滑动"。

**原因**: 初始实现中 AmbientBackground 组件包含电路网格、能量脉冲节点和电力流动线条，
其中某些装饰元素的定位不正确（使用 `absolute` 而非 `fixed`），导致随页面滚动。

**修复**: 
1. 移除了电路网格、脉冲节点和流动线条（视觉效果过于复杂）
2. 仅保留柔和光斑 (blurred orbs)
3. 确认 `position: fixed` + `pointer-events: none`

**核心教训**:
- 氛围层 **必须** `position: fixed`，永远不随内容滚动
- 装饰元素宁少勿多 — 2-3 个柔和光斑 > 10 个复杂装饰
- 复杂的装饰动画（电路网格、脉冲节点）在实际项目中往往会被简化或移除

### 3.7 Webpack 缓存损坏 Build Cache Corruption

**问题**: 修改多个组件后出现 `Cannot find module './778.js'` 运行时错误。

**原因**: `.next` 构建缓存在频繁修改后损坏。

**修复**: `rm -rf .next && npm run dev`

**教训**: 出现莫名其妙的 webpack 运行时错误时，首先尝试清除 `.next` 缓存。

---

## 4. Extracted Design Patterns 提炼的设计模式

### 4.1 B 端 Dashboard 通用模式

| Pattern 模式 | Rule 规则 |
|---|---|
| **KPI Row** | 首行放 3-6 个 KPI 卡片，大字数值 + 趋势箭头 + 对比上期 |
| **Left Sidebar** | 240px 展开 / 64px 折叠，logo + 导航项 + 折叠按钮 |
| **Sticky Header** | 毛玻璃效果，搜索 + 通知 + 用户头像 + 主题切换 |
| **Grid Layout** | 主图表占 2/3，辅助占 1/3；或 1/2 + 1/2 |
| **Alert List** | 按严重度排序，实时脉冲标记，点击展开详情 |
| **Data Table** | 固定表头，悬停行高亮，状态 Badge 配色 |
| **Map View** | 真实地图 + 自定义标记 + 状态着色 + 图例 |

### 4.2 有效的视觉技法 Effective Visual Techniques

| Technique 技法 | Effectiveness | Notes |
|---|---|---|
| **深色毛玻璃卡片** | ★★★★★ | Dashboard 场景的"高级感"核心 |
| **KPI 左侧渐变色带** | ★★★★★ | 快速区分不同指标，颜色辅助记忆 |
| **AnimatedNumber 数字动画** | ★★★★☆ | KPI 数值增长动画增加动态感 |
| **状态脉冲点** | ★★★★☆ | "在线/充电中"的实时感指示 |
| **水平堆叠条** | ★★★★★ | 比饼图更易读的占比展示 |
| **自定义地图标记** | ★★★★★ | 状态着色 + 发光效果 = 信息 + 美感 |
| **柔和光斑背景** | ★★★★☆ | 增加深度感但不干扰内容 |

### 4.3 实现中的陷阱 Implementation Pitfalls

| Pitfall 陷阱 | How to Avoid 如何避免 |
|---|---|
| 硬编码色值导致主题迁移困难 | 第一天就用 Token 系统 |
| 语义色与主题色冲突 | 统一色系主题中所有色都用同色系色阶 |
| 标准图表库默认样式 | 自定义渐变/Tooltip/圆角/网格线 |
| 占位地图缺乏可信度 | 使用真实地图库 (Leaflet/Mapbox) |
| 复杂装饰动画随页面滚动 | 氛围层用 `position: fixed` |
| Next.js 动态导入 CSS 失败 | CSS 在全局样式文件中 `@import` |
| Webpack 缓存损坏 | 清除 `.next` 目录重新构建 |

---

## 5. Tech Stack Evaluation 技术栈评价

| Technology 技术 | Rating | Notes |
|---|---|---|
| **Next.js 15 (App Router)** | ★★★★★ | 适合全栈 Dashboard 应用 |
| **Tailwind CSS v4** | ★★★★☆ | CSS 变量集成好，但 v4 部分 grid 类需要自定义 |
| **Recharts** | ★★★☆☆ | 默认样式需要大量自定义才"高级"；考虑自定义 SVG |
| **Leaflet** | ★★★★★ | 免费、灵活、CartoDB 瓦片主题切换完美 |
| **Lucide React** | ★★★★★ | 图标丰富，与金色系主题配合良好 |
| **Tremor** | ★★★☆☆ | 方便快捷但自定义受限，与 React 19 有 peer 依赖冲突 |
| **clsx + tailwind-merge** | ★★★★★ | `cn()` 工具函数是 Tailwind 项目的标配 |

**Tremor + React 19 的 peer 依赖冲突**:
Tremor 3.x 要求 React 18，项目使用 React 19。解决方案: `npm install --legacy-peer-deps`。
未来应考虑在 Tremor 适配 React 19 之前使用替代方案。

---

## 6. Key Takeaways 核心收获

1. **Token 系统是 Day 1 必须项** — 不是 "以后再加"，是项目基础设施
2. **统一色系 = 所有色都统一** — 包括语义色，不能混入其他色相
3. **标准图表 ≠ 高级感** — Dashboard 的 "高级感" 来自自定义视觉效果，不是默认组件
4. **真实数据展示 > 占位符** — 地图、图表都要用真实或逼真的数据
5. **氛围层是固定层** — `position: fixed`，不随页面滚动
6. **主题切换要从架构层设计** — CSS 变量 + data-theme + ThemeProvider
7. **B 端设计密度高** — Sovereign Posture 允许更高的信息密度
8. **迭代是正常的** — 图表经历 3 次改版才达到"高级感"标准

→ Cross-reference: [aqualife-case-study.md](aqualife-case-study.md) (C 端对比)
→ Cross-reference: [design-tokens.md](../design-practice/design-tokens.md) (Token 系统)
→ Cross-reference: [data-visualization.md](../design-practice/data-visualization.md) (数据可视化)

---

*File: knowledge/projects/chargeops-case-study.md*  
*Author: zhi.qu*  
*Date: 2026-02-18*
