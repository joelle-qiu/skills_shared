# Color System Design Methodology 色彩系统设计方法论

> **Category 分类**: Design Practice / Visual Design  
> **Study Date 学习日期**: 2026-02-18  
> **Sources 来源**: Stripe Design, Material Design, Ant Design, Apple HIG, WCAG 2.1, Imperavi, LogRocket, WebAIM, Matt Ström  
> **Confidence 置信度**: ★★★★★ (Industry consensus 行业共识)

---

## 1. Core Philosophy 核心理念

### 1.1 Color is a System, Not Decoration 颜色是系统，不是装饰

颜色不是随意挑选的装饰元素。在设计系统中，每一种颜色都应该有明确的功能和语义。
就像代码中的变量需要有意义的命名一样，颜色需要有明确的用途定义。

**Key Principles 关键原则**:

- **Intentionality 意图性**: 每个颜色决定都必须有"为什么"——例如，红色专门保留给错误状态
- **Hierarchy 层次性**: 颜色用于构建视觉布局并引导用户注意力
- **Consistency 一致性**: 相同含义的元素使用相同颜色，跨页面、跨主题保持统一
- **Scalability 可扩展性**: 颜色系统必须能够适应不同设备、主题（深色/浅色模式）和品牌

### 1.2 Color Carries Meaning 颜色承载意义

大脑处理颜色的速度比处理文字或形状快80%。颜色感知直接激活杏仁体（大脑的情感处理中心），
这意味着情感反应通常会绕过理性分析。因此，颜色是最强大的视觉沟通工具之一。

**Color IS NOT**: 随意选的好看颜色 / 个人偏好 / 可随意混搭的装饰 / 越多越好

**Color IS**: 有规则有结构的系统 / 功能和语义的编码 / 品牌识别核心载体 / 无障碍基础

---

## 2. Color System Construction Process 色彩系统构建流程

### Step 1: Brand Primary Color Selection 品牌主色选择

#### Color Psychology 色彩心理学

| Color 颜色 | Meaning 含义 | Industry Use 行业应用 | Hex Example |
|---|---|---|---|
| **Blue 蓝色** | Trust 信任, Stability 稳定, Security 安全 | 金融、社交媒体、科技 (Facebook, PayPal, IBM) | `#1677FF` |
| **Red 红色** | Urgency 紧迫, Excitement 兴奋, Passion 热情 | 食品、娱乐、新闻 (YouTube, Netflix, CNN) | `#F5222D` |
| **Green 绿色** | Growth 成长, Safety 安全, Health 健康 | 健康、金融、环保 (Spotify, WhatsApp, Robinhood) | `#52C41A` |
| **Yellow 黄色** | Optimism 乐观, Warmth 温暖, Attention 注意 | 儿童、食品、警告标识 (McDonald's, Snapchat) | `#FADB14` |
| **Purple 紫色** | Luxury 奢华, Creativity 创造力, Wisdom 智慧 | 美妆、科技、高端品牌 (Twitch, Cadbury) | `#722ED1` |
| **Orange 橙色** | Energy 活力, Friendliness 友好, Confidence 自信 | 电商、娱乐、食品 (Amazon, Etsy, Fanta) | `#FA8C16` |
| **Black 黑色** | Elegance 优雅, Power 力量, Sophistication 精致 | 奢侈品、时尚 (Chanel, Nike) | `#000000` |
| **White 白色** | Clarity 清晰, Simplicity 简洁, Purity 纯净 | 科技、医疗 (Apple, Google) | `#FFFFFF` |

#### Cultural Context 文化背景

**⚠ 重要提醒**: 颜色含义因文化而异。

- **红色**: 西方 = 危险/警告；东方 = 繁荣/好运/喜庆
- **白色**: 西方 = 纯洁/婚礼；东方 = 丧葬/哀悼
- **黄色**: 西方 = 快乐/注意；部分欧洲地区 = 嫉妒；非洲 = 地位

#### Selection Criteria 选择标准

1. 优先从品牌视觉识别系统中选取
2. 确保在 UI 组件（按钮、链接、标签）中有良好对比度
3. 通过 WCAG AA 对比度测试（见 Section 6）
4. 在真实组件上测试，而非仅看色板
5. 如果颜色太亮或太暗，调整饱和度和明度

---

### Step 2: Tonal Palette Generation 色调板生成

#### The 10-Step Shade System 10 级色阶系统

现代设计系统通常采用 0-100 或 0-1000 的编号系统（称为 Scale Numbers / Magic Numbers）。
这种方式灵活且可扩展——如果最初使用 500 和 700，后来需要中间值，直接添加 600 即可。

**标准 11 级色阶** (以 Blue 为例):

| Scale | Lightness | Hex | Usage 用途 |
|-------|-----------|-----|-----------|
| 50 | 95% | `#E6F4FF` | 极浅背景 lightest bg |
| 100 | 90% | `#BAE0FF` | 浅色背景 light bg |
| 200 | 80% | `#91CAFF` | 悬停背景 hover bg |
| 300 | 70% | `#69B1FF` | 边框 border |
| 400 | 60% | `#4096FF` | 次强调 secondary accent |
| **500** | **50%** | **`#1677FF`** | **基准色 base / default** |
| 600 | 40% | `#0958D9` | 悬停态 hover state |
| 700 | 30% | `#003EB3` | 按下态 active/pressed |
| 800 | 20% | `#002C8C` | 深色强调 deep accent |
| 900 | 10% | `#001D66` | 最深色 darkest |

> **原则**: 基准色 (500) 是最常用于按钮、链接、徽章的颜色，无论蓝色、红色还是黄色，
> 基准色索引应保持一致。这使得系统可预测且易于使用。

#### HSL/HSB Manipulation HSL/HSB 色彩操控

**HSL (Hue, Saturation, Lightness) 色相-饱和度-明度**:

- **Hue 色相** (0-360°): 色轮上的纯色位置
- **Saturation 饱和度** (0-100%): 颜色的纯度/鲜艳度
- **Lightness 明度** (0-100%): 颜色的明暗程度，50% 为标准

**基本生成算法**:
```
固定 Hue 和 Saturation → 按等间距递增 Lightness (0% → 100%)
```

**⚠ HSL 的局限性**: HSL 并非感知均匀的色彩空间。相同的明度差在不同色相下，
人眼感受到的差异完全不同。例如蓝色在 50% 明度下可读性很好，
但黄色在 50% 明度下几乎无法阅读。

#### Perceptually Uniform Color Spaces 感知均匀色彩空间

为了解决 HSL 的问题，现代设计系统使用更先进的色彩空间：

| Color Space | 特点 | 适用场景 |
|---|---|---|
| **OKHsl** | 感知均匀、无越界色 (out-of-gamut)、直觉式操控 | 生成设计系统色阶 (推荐) |
| **HSLuv** | 基于 CIELUV、感知均匀、API 简洁 (2kb) | 前端动态生成色板 |
| **CIECAM02** | 色相/饱和度变化时表现最佳 | 渐变、数据可视化 |
| **HCT** | Google Material You 使用，结合 CAM16 + CIE Lab | 动态颜色主题 |

**OKHsl 的优势** (Stripe 设计团队推荐):
- 饱和度 0-1 范围内不会产生不可显示的颜色
- 等间距明度变化产生等感知差异
- 可通过数学函数批量生成整套色阶

**Bezold-Brücke Hue Shift 色相偏移补偿**:
人眼在暗色调下感知偏紫，在亮色调下感知偏黄。
补偿公式: `H(n) = H_base + 5 × (1 - n)`
其中 n 为归一化色阶值，这样生成的色阶视觉上更一致。

**Saturation Curve 饱和度曲线**:
颜色在明度中间区域达到最大色度。推荐使用抛物线函数:
`S(n) = -4n² + 4n`
这样中间色阶最鲜艳，两端（极亮和极暗）自然柔和。

---

### Step 3: Neutral Color System 中性色系统

#### Why Not Pure Black/White 为什么不用纯黑/纯白

- **纯黑 `#000000`** 作为背景时对比度过于刺眼，尤其在深色模式下亮色文字会产生光晕效果 (halation)
- **纯白 `#FFFFFF`** 在深色背景上过于刺眼，会导致眼睛疲劳
- 混合品牌色和黑色可以创建更和谐、有品牌感的中性色

#### Gray Scale Construction 灰度色阶构建

**推荐方法**: 给中性色一个微妙的色相倾向（冷灰或暖灰），
通过极低饱和度 (5-10%) + 品牌色色相实现。

| Level | Cool Gray (冷灰) | Warm Gray (暖灰) | Usage 用途 |
|-------|-----------------|-----------------|-----------|
| 50 | `#FAFAFA` | `#FAFAF8` | 页面背景 |
| 100 | `#F5F5F5` | `#F5F5F0` | 卡片背景 |
| 200 | `#E8E8E8` | `#E8E8E0` | 分割线 divider |
| 300 | `#D9D9D9` | `#D9D9D0` | 边框 border |
| 400 | `#BFBFBF` | `#BFBFB0` | 禁用文字 disabled |
| 500 | `#8C8C8C` | `#8C8C80` | 次要文字 secondary text |
| 600 | `#595959` | `#595950` | 辅助文字 caption |
| 700 | `#434343` | `#434340` | 正文文字 body text |
| 800 | `#262626` | `#262620` | 标题文字 heading |
| 900 | `#141414` | `#141410` | 最深色 / 深色模式背景 |

> **技巧**: 中性色的色阶值应比其他颜色更多（至少 12-17 级），
> 因为界面中 60%+ 的面积都是中性色。

---

### Step 4: Functional Colors 功能色

功能色 (也叫 State Colors / Semantic Colors) 代表交互状态和信息反馈。

| Function 功能 | Color 颜色 | Base Hex | Light BG | Usage 使用规则 |
|---|---|---|---|---|
| **Success 成功** | Green 绿色 | `#52C41A` | `#F6FFED` | 成功提示、正向趋势、完成状态 |
| **Warning 警告** | Orange 橙色 | `#FAAD14` | `#FFFBE6` | 需要注意的信息、即将过期、风险提示 |
| **Error 错误** | Red 红色 | `#FF4D4F` | `#FFF2F0` | 错误消息、删除操作、负面趋势、必填项 |
| **Info 信息** | Blue 蓝色 | `#1677FF` | `#E6F4FF` | 一般提示、当前/选中状态、链接 |
| **Disabled 禁用** | Gray 灰色 | `#D9D9D9` | `#F5F5F5` | 不可交互元素、占位符 |

**使用规则**:
1. 功能色必须在所有平台和主题中保持一致含义
2. 错误红不能用于非错误场景（如装饰性背景）
3. 成功绿不能用于品牌强调（除非品牌色本身是绿色）
4. 每种功能色需要完整色阶（至少 5 级: 极浅背景、边框、基准、悬停、按下）
5. 功能色应避免与品牌主色混淆

**Complete Functional Color Scale 完整功能色色阶** (以 Error Red 为例):

| Level | Hex | Usage |
|-------|-----|-------|
| bg | `#FFF2F0` | 错误提示背景 |
| border | `#FFCCC7` | 错误输入框边框 |
| base | `#FF4D4F` | 错误图标、徽章 |
| hover | `#FF7875` | 错误按钮悬停 |
| active | `#D9363E` | 错误按钮按下 |

---

### Step 5: Background Hierarchy 背景层级

界面的背景不是单一颜色，而是有层次的系统：

| Layer 层级 | Light Mode | Dark Mode | Purpose 目的 |
|---|---|---|---|
| **Page Background 页面背景** | `#F0F2F5` | `#000000` | 最底层，界面画布 |
| **Container 容器背景** | `#FFFFFF` | `#141414` | 卡片、面板、模态框 |
| **Elevated Surface 悬浮面** | `#FFFFFF` + shadow | `#1F1F1F` | 弹窗、下拉菜单 |
| **Section Background 区块背景** | `#FAFAFA` | `#1D1D1D` | 区分内容区域 |
| **Input Background 输入背景** | `#FFFFFF` | `#141414` | 表单控件 |
| **Hover Background 悬停背景** | `#F5F5F5` | `#262626` | 交互反馈 |
| **Selected Background 选中背景** | `#E6F4FF` | `#111A2C` | 选中/激活状态 |

---

### Step 6: Usage Rules and Scoping 使用规则与范围

**核心原则**:
1. **一色一义**: 每种颜色在系统中只有一个含义
2. **范围限定**: 功能色只用于其定义的功能范围
3. **层级控制**: 通过颜色深浅表达信息层级
4. **最小使用**: 尽量使用最少的颜色表达最多的信息
5. **可预测**: 用户看到某颜色就知道代表什么

---

## 3. The 60-30-10 Rule 60-30-10 法则

### 原理 Principle

这是室内设计领域的经典配色法则，被广泛应用于 UI 设计中：

```
┌──────────────────────────────────────────┐
│                                          │
│   60% Dominant Color 主色调               │
│   (Backgrounds, body areas)              │
│   中性色：白、浅灰、或深灰（深色模式）        │
│                                          │
│   ┌──────────────────────────────┐       │
│   │                              │       │
│   │  30% Secondary Color 辅助色   │       │
│   │  (Cards, sidebars, headers)  │       │
│   │  支撑色：灰色变体、品牌浅色     │       │
│   │                              │       │
│   │  ┌──────────────┐           │       │
│   │  │ 10% Accent   │           │       │
│   │  │ 强调色        │           │       │
│   │  │ (CTA, icons) │           │       │
│   │  │ 品牌色、动作色  │           │       │
│   │  └──────────────┘           │       │
│   └──────────────────────────────┘       │
└──────────────────────────────────────────┘
```

### Application 应用方式

| Proportion | Role 角色 | Examples 示例 | Colors 颜色 |
|---|---|---|---|
| **60% Dominant** | 设定整体基调，不喧宾夺主 | 页面背景、内容区域、大面积留白 | 白色、浅灰、深灰 |
| **30% Secondary** | 补充主色，增加视觉层次 | 侧边栏、导航、卡片、页眉 | 灰色变体、品牌浅色 |
| **10% Accent** | 吸引注意力，指导用户行动 | CTA 按钮、通知、关键图标、链接 | 品牌主色、鲜艳色 |

### Real-World Examples 实际案例

| Product | 60% Dominant | 30% Secondary | 10% Accent |
|---|---|---|---|
| **Google Material** | White `#FFFFFF` | Light Gray `#F1F3F4` | Blue `#1A73E8` |
| **Apple iOS** | White `#FFFFFF` | Light Gray `#F2F2F7` | Blue `#007AFF` |
| **Spotify** | Black `#000000` | Dark Gray `#121212` | Green `#1DB954` |
| **Barber Shop App** | `#EDF2F4` | `#343434` | `#EF233C` |

### Anti-Patterns 反模式

| Anti-Pattern | Problem 问题 | Fix 修复 |
|---|---|---|
| 所有颜色均等使用 | 没有视觉层级，用户不知道看哪里 | 严格遵循 60-30-10 |
| 强调色超过 15% | 视觉噪音过大，什么都不突出 | 将强调色控制在 10% |
| 主色调使用高饱和色 | 大面积高饱和导致眼睛疲劳 | 主色调使用中性色或低饱和色 |
| 深色模式使用单一纯黑 | 元素融为一体，缺乏深度 | 使用多层深灰色 |

> **注意**: 60-30-10 是视觉指导原则，不是像素级精确测量。允许合理浮动 (±5%)。

---

## 4. Semantic Color Assignment 语义色彩分配

### Every Color Must Have a Defined Purpose 每种颜色必须有定义的用途

```
Color → Meaning 颜色 → 含义映射:

Blue    (蓝)  → Primary / Interactive    主色 / 可交互
Green   (绿)  → Success / Positive       成功 / 正向
Red     (红)  → Danger / Error           危险 / 错误
Orange  (橙)  → Warning / Caution        警告 / 注意
Yellow  (黄)  → Notice / Highlight       提醒 / 高亮
Gray    (灰)  → Disabled / Secondary     禁用 / 次要
Purple  (紫)  → Premium / Creative       高级 / 创意
Cyan    (青)  → Info / Link              信息 / 链接
```

### Semantic Token Mapping 语义令牌映射

| Semantic Name | Light Value | Dark Value | Purpose |
|---|---|---|---|
| `color-text-primary` | `#141414` | `#E5E5E5` | 主要文字 |
| `color-text-secondary` | `#595959` | `#8C8C8C` | 次要文字 |
| `color-text-tertiary` | `#8C8C8C` | `#595959` | 三级文字 |
| `color-text-disabled` | `#BFBFBF` | `#434343` | 禁用文字 |
| `color-text-link` | `#1677FF` | `#4096FF` | 链接文字 |
| `color-bg-page` | `#F0F2F5` | `#000000` | 页面背景 |
| `color-bg-container` | `#FFFFFF` | `#141414` | 容器背景 |
| `color-bg-elevated` | `#FFFFFF` | `#1F1F1F` | 悬浮背景 |
| `color-border-primary` | `#D9D9D9` | `#434343` | 主要边框 |
| `color-border-secondary` | `#F0F0F0` | `#303030` | 次要边框 |

### Anti-Pattern: Decorative Color Without Meaning 反模式：无意义的装饰色

**错误做法**:
- 用红色边框纯粹为了"好看"（用户会以为出错了）
- 用绿色图标装饰非成功场景
- 给不同页面随意分配不同强调色
- 在信息架构中使用颜色作为唯一区分方式

**正确做法**:
- 每种颜色都有对应的 Design Token 和文档说明
- 颜色变化总是传达状态变化
- 装饰性元素使用中性色或品牌色的极浅变体

---

## 5. Accessibility & Contrast 无障碍与对比度

### WCAG 2.1 Requirements WCAG 2.1 要求

#### Level AA (最低标准，法规通常要求)

| Element 元素 | Contrast Ratio 对比度 | Note 说明 |
|---|---|---|
| **Normal Text 正常文字** | ≥ **4.5:1** | 小于 18pt 或小于 14pt 粗体 |
| **Large Text 大号文字** | ≥ **3:1** | ≥ 18pt (24px) 或 ≥ 14pt (18.67px) 粗体 |
| **UI Components 界面组件** | ≥ **3:1** | 按钮边框、输入框、图标等 |
| **Graphical Objects 图形元素** | ≥ **3:1** | 图表、图标中传达信息的部分 |

#### Level AAA (增强标准)

| Element 元素 | Contrast Ratio 对比度 |
|---|---|
| Normal Text | ≥ **7:1** |
| Large Text | ≥ **4.5:1** |

#### Key Exceptions 例外情况

- **Logo 标志**: 品牌名称无对比度要求
- **Decorative 装饰性**: 纯装饰文字无要求
- **Inactive 非活跃态**: 禁用按钮等无要求
- **Incidental 偶然性**: 照片中衬衫上的名字等

#### Contrast Ratio Reference 对比度参考

| Foreground | Background | Ratio | Passes |
|---|---|---|---|
| `#000000` | `#FFFFFF` | 21:1 | AAA ✅ |
| `#767676` | `#FFFFFF` | 4.54:1 | AA ✅ (刚好通过) |
| `#777777` | `#FFFFFF` | 4.47:1 | ❌ (不通过，常见错误!) |
| `#FFFFFF` | `#1677FF` | 4.68:1 | AA ✅ |
| `#000000` | `#FAAD14` | 10.5:1 | AAA ✅ |

> **⚠ 重要**: 不能对对比度值四舍五入。`#777777` (4.47:1) 虽然接近 4.5:1，但不通过 AA。

### Contrast Checking Tools 对比度检查工具

| Tool 工具 | URL | Feature 特点 |
|---|---|---|
| **WebAIM Contrast Checker** | webaim.org/resources/contrastchecker | 最常用、WCAG 标准 |
| **Chrome DevTools** | 内置 | 实时检查页面元素 |
| **Figma Plugins** | Stark / Contrast | 设计阶段检查 |
| **Adobe Leonardo** | leonardocolor.io | 基于对比度生成色板 |
| **Colour Contrast Analyser** | TPGi 出品 | 桌面应用、色盲模拟 |

### Color-Blind Safe Strategies 色盲安全策略

全球约 8% 的男性和 0.5% 的女性有某种程度的色觉缺陷。

| Type 类型 | Affected 受影响 | Issue 问题 | Prevalence 患病率 |
|---|---|---|---|
| **Deuteranopia 红色盲** | Red-Green | 红绿难以区分 | ~6% 男性 |
| **Protanopia 绿色盲** | Red-Green | 红绿难以区分 | ~2% 男性 |
| **Tritanopia 蓝黄色盲** | Blue-Yellow | 蓝黄难以区分 | <1% |

**设计策略**:

1. **永远不要仅靠颜色传达信息** — 使用图标、文字标签、图案作为辅助
2. **避免红-绿直接组合** — 这是最常见的色觉缺陷
3. **使用明度差异** — 即使色相无法区分，明暗差异仍然可辨
4. **优先选择红和蓝** — 在大多数色觉缺陷中仍可区分
5. **使用色盲模拟工具测试** — 在所有三种色觉缺陷类型下检查你的设计

**推荐的色盲安全调色板**:
- Paul Tol's Color Schemes: 经过测试的定性/发散/顺序色板
- IBM Design Language: 预制的色盲安全色板
- Glasbey library: 支持 `colorblind_safe=True` 参数

---

## 6. Dark Mode Strategy 深色模式策略

### NOT Simple Inversion 不是简单反转

深色模式绝对不是"把浅色模式的颜色反转"。自动反转会导致颜色失真、图像异常、
整体感觉不自然。深色模式需要独立、细致的设计。

### Core Principles 核心原则

#### Background 背景

| Element | Recommended | Avoid | Reason |
|---|---|---|---|
| Page BG | `#000000` 或 `#0A0A0A` | — | 最深层画布 |
| Container | `#141414` | `#000000` | 提供层次感 |
| Elevated | `#1F1F1F` | `#000000` | 通过更浅表面表达高度 |
| Hover | `#262626` | — | 交互反馈 |

**真实案例**:
- Figma: `#1E1E1E`
- YouTube: `#181818`
- Slack: `#1D1D1D`
- Spotify: `#121212` (前景) + `#000000` (背景) + `#1F1F1F` (导航)

#### Text 文字

| Element | Recommended | Avoid | Reason |
|---|---|---|---|
| Primary Text | `#E5E5E5` 或 `#FFFFFFD9` (85% 透明白) | `#FFFFFF` | 纯白在暗底上产生光晕 |
| Secondary Text | `#A6A6A6` 或 `#FFFFFF73` (45% 透明白) | — | 次要层级 |
| Disabled Text | `#595959` 或 `#FFFFFF40` (25% 透明白) | — | 禁用状态 |

#### Primary Color Adjustment 主色调整

深色模式下品牌色需要调整：

| Property | Light Mode | Dark Mode | Why |
|---|---|---|---|
| Saturation 饱和度 | 原始值 | 降低 10-20% | 高饱和在暗底上刺眼 |
| Brightness 亮度 | 原始值 | 提高 10-15% | 确保可见性 |

**Material Design 推荐**: 在深色模式中使用去饱和 (desaturated) 的颜色变体（色阶 200 而非 500）

#### Elevation 高度表达

**浅色模式**: 通过阴影 (shadow) 表达层级  
**深色模式**: 通过更亮的表面色 (lighter surfaces) 表达层级

```
深色模式高度层级:
Level 0:  #121212  ← 基础面
Level 1:  #1E1E1E  ← dp 1 (+ overlay 5%)
Level 2:  #232323  ← dp 3 (+ overlay 7%)
Level 3:  #272727  ← dp 6 (+ overlay 8%)
Level 4:  #2C2C2C  ← dp 8 (+ overlay 9%)
Level 5:  #323232  ← dp 12 (+ overlay 11%)
```

#### Borders 边框

深色模式中边框应略亮于背景，而非使用阴影：

| Element | Light Mode | Dark Mode |
|---|---|---|
| Primary Border | `#D9D9D9` | `#434343` |
| Subtle Border | `#F0F0F0` | `#303030` |
| Divider | `#F0F0F0` | `#252525` |

### Design System Comparison 设计系统对比

| System | BG Strategy | Contrast | Adaptive |
|---|---|---|---|
| **Material Design** | 表面层级 + 高度叠层 | ≥ 4.5:1 | 系统设置自动切换 |
| **Apple HIG** | OLED 纯黑 / 一般深灰 | ≥ 7:1 body | 系统级深色模式 |
| **Fluent Design** | Mica/Acrylic 材质 | 对比友好色调 | Windows 设置联动 |
| **IBM Carbon** | 分层 Token 系统 | 高对比 + 品牌一致 | 模块化组件适配 |

---

## 7. Color Tokens Architecture 色彩令牌架构

### Three-Tier Token System 三层令牌系统

```
Reference Tokens (原始令牌)
    ↓ maps to
System/Semantic Tokens (语义令牌)
    ↓ maps to
Component Tokens (组件令牌)
```

#### Tier 1: Reference / Global Tokens 原始令牌

原始值，无语义含义，纯粹描述颜色本身。

```
color.blue.50:    #E6F4FF
color.blue.100:   #BAE0FF
color.blue.200:   #91CAFF
color.blue.300:   #69B1FF
color.blue.400:   #4096FF
color.blue.500:   #1677FF
color.blue.600:   #0958D9
color.blue.700:   #003EB3
color.blue.800:   #002C8C
color.blue.900:   #001D66

color.red.500:    #FF4D4F
color.green.500:  #52C41A
color.gray.100:   #F5F5F5
...
```

#### Tier 2: System / Semantic Tokens 语义令牌

映射原始令牌到 UI 角色，支持主题切换。

```
color.primary:         → color.blue.500 (light) / color.blue.400 (dark)
color.primary.hover:   → color.blue.400 (light) / color.blue.300 (dark)
color.success:         → color.green.500
color.danger:          → color.red.500
color.warning:         → color.orange.500

color.text.primary:    → color.gray.900 (light) / color.gray.100 (dark)
color.text.secondary:  → color.gray.600 (light) / color.gray.400 (dark)
color.bg.page:         → color.gray.50 (light) / #000000 (dark)
color.bg.container:    → #FFFFFF (light) / color.gray.900 (dark)
color.border.default:  → color.gray.300 (light) / color.gray.700 (dark)
```

#### Tier 3: Component Tokens 组件令牌

特定组件的样式，继承自语义令牌。

```
button.primary.bg:         → color.primary
button.primary.bg.hover:   → color.primary.hover
button.primary.text:       → #FFFFFF
button.danger.bg:          → color.danger
input.border:              → color.border.default
input.border.focus:        → color.primary
card.bg:                   → color.bg.container
card.border:               → color.border.default
```

### Naming Conventions 命名规范

| Pattern 模式 | Example 示例 | Description 说明 |
|---|---|---|
| `color-{hue}-{shade}` | `color-blue-500` | 原始令牌 |
| `color-{role}` | `color-primary` | 语义令牌 (角色) |
| `color-{category}-{property}` | `color-text-primary` | 语义令牌 (分类) |
| `{component}-{property}` | `button-background` | 组件令牌 |
| `color-{role}-{state}` | `color-primary-hover` | 带状态的语义令牌 |

### Scaling Consideration 规模考量

- **推荐**: 优先使用原始令牌 + 语义令牌两层结构
- **谨慎**: 组件令牌会指数级增长（Atlassian 曾达到 37,000 个令牌）
- **原则**: 令牌名称应跨团队可发现、可理解

### Tools 工具链

| Tool | Purpose | 特点 |
|---|---|---|
| **Tokens Studio** (Figma) | 设计端令牌管理 | 分组、别名、主题、多品牌 |
| **Style Dictionary** (Amazon) | 令牌转代码 | 多平台输出 (CSS/iOS/Android) |
| **Theo** (Salesforce) | 令牌管理 | 转换和格式化 |

---

## 8. Industry Standard Palettes 行业标准色板参考

### Ant Design Color System

- **Seed Tokens 种子令牌**: `colorPrimary` 等核心令牌，影响大量派生值
- **Derived Tokens 派生令牌**: `colorBgContainer` 等窄范围令牌
- **Algorithms 算法**: `defaultAlgorithm`, `darkAlgorithm`, `compactAlgorithm`
- **Primary Blue**: `#1677FF`
- **色阶命名**: `blue-1` 到 `blue-10`

### Material Design (Google)

- **四色令牌**: `main`, `light`, `dark`, `contrastText`
- **六个语义类别**: `primary`, `secondary`, `success`, `info`, `warning`, `error`
- **Material You**: 使用 HCT 色彩空间实现 Dynamic Color
- **Primary**: `#1A73E8` → 派生 light `#4FC3F7` / dark `#0D47A1`

### Apple Human Interface Guidelines

- **Semantic Colors 语义色**: `.label`, `.secondaryLabel`, `.systemBackground`
- **Adaptive Colors 自适应色**: 自动适配深色/浅色模式
- **System Colors**: `.systemBlue`, `.systemGreen`, `.systemRed` 等
- **OLED 优化**: 推荐纯黑背景以节省电量
- **对比度标准**: body text ≥ 7:1 (高于 WCAG AA)

### Key Differences 关键差异

| Aspect | Ant Design | Material Design | Apple HIG |
|---|---|---|---|
| 色阶生成 | 算法派生 (seed→derived) | 手动定义 (light/dark variants) | 系统预设 + 语义 |
| 主题切换 | ConfigProvider | ThemeProvider | 系统级 |
| 色彩空间 | HSV 基础 | HCT (CAM16 + Lab) | Display-P3 |
| 令牌层级 | Seed → Map → Alias | Reference → System | Semantic only |

---

## 9. Common Anti-Patterns 常见反模式

### 9.1 Over-Saturation 过度饱和

**问题**: 使用过于鲜艳的颜色，尤其在大面积应用时导致视觉疲劳。

**表现**: 纯红 `#FF0000` 按钮、霓虹绿 `#00FF00` 背景  
**修复**: 使用去饱和版本，如 `#FF4D4F` 代替 `#FF0000`

### 9.2 Too Many Hues 色相过多

**问题**: 使用超过 5-6 种不同色相，界面看起来像彩虹。

**表现**: 每个功能模块一种完全不同的颜色  
**修复**: 限制在 3-5 种色相内，通过明度/饱和度变化创造多样性

### 9.3 Inconsistent Usage 不一致使用

**问题**: 同一颜色在不同页面代表不同含义。

**表现**: 蓝色在 A 页面表示"信息"，在 B 页面表示"危险"  
**修复**: 建立颜色使用文档，严格执行

### 9.4 Ignoring Context 忽略上下文

**问题**: 没有测试颜色在不同背景、不同尺寸下的表现。

**表现**: 颜色在设计稿里好看，在真实界面中不可读  
**修复**: 始终在真实组件和多种背景上测试

### 9.5 Manual Color Picking 手动选色

**问题**: 不使用系统化的色阶生成方法，每次手动选色。

**表现**: 同一项目中出现 `#333`, `#3A3A3A`, `#393939` 三种近似灰色  
**修复**: 建立固定的色阶系统，所有颜色从系统中选取

### 9.6 Insufficient Dark Mode Colors 深色模式颜色不足

**问题**: 简单反转浅色模式颜色，或只有一层深色背景。

**表现**: 所有元素在深色模式下融为一体  
**修复**: 为深色模式建立独立的多层背景系统

### 9.7 Color as Only Differentiator 颜色作为唯一区分

**问题**: 仅用颜色区分信息（违反 WCAG 1.4.1）。

**表现**: 表格中仅用背景色标记状态，没有文字或图标  
**修复**: 始终提供非颜色的辅助标识（图标、文字、图案）

---

## 10. Quick Reference Checklist 快速检查清单

### Color System Review 色彩系统审查

**Foundation 基础**:
- [ ] 是否有明确的品牌主色？
- [ ] 主色是否通过 WCAG AA 对比度测试 (4.5:1)？
- [ ] 是否使用系统化方法（非手动）生成色阶？
- [ ] 每种颜色是否有 5+ 级色阶变体？
- [ ] 中性色是否带有品牌色相倾向？

**Functional Colors 功能色**:
- [ ] 是否定义了 Success / Warning / Error / Info 四种功能色？
- [ ] 功能色是否有完整的色阶（背景、边框、基准、悬停、按下）？
- [ ] 功能色含义是否全局一致？

**Hierarchy 层级**:
- [ ] 是否遵循 60-30-10 法则？
- [ ] 背景是否有多个层级（页面、容器、悬浮、选中）？
- [ ] 文字是否有 primary / secondary / tertiary / disabled 四级？

**Accessibility 无障碍**:
- [ ] 所有文字是否满足 4.5:1 对比度 (AA)？
- [ ] 大号文字是否满足 3:1？
- [ ] UI 组件边框/图标是否满足 3:1？
- [ ] 颜色是否从不作为唯一信息传达方式？
- [ ] 是否在色盲模拟工具中测试过？

**Dark Mode 深色模式**:
- [ ] 是否有独立的深色模式色板（非简单反转）？
- [ ] 背景是否使用深灰（如 `#141414`）而非纯黑？
- [ ] 文字是否使用柔白（如 `#E5E5E5`）而非纯白？
- [ ] 品牌色是否做了去饱和处理？
- [ ] 层级高度是否通过更亮表面（而非阴影）表达？

**Tokens 令牌**:
- [ ] 是否建立了原始令牌 → 语义令牌的映射？
- [ ] 令牌命名是否一致且有意义？
- [ ] 主题切换是否只改变令牌值，不改变令牌名？
- [ ] 组件令牌数量是否可控？

**Testing 测试**:
- [ ] 是否在真实组件上测试过所有颜色？
- [ ] 是否在浅色和深色模式下都测试过？
- [ ] 是否检查了渐变和半透明区域的对比度？
- [ ] 是否考虑了悬停、聚焦等状态下的颜色变化？

---

## 11. Cross-References 交叉参考

### Design System Resources 设计系统资源

| System | Color Palette Tool | Documentation |
|---|---|---|
| **Ant Design** | Ant Design Colors | ant.design/docs/spec/colors |
| **Material You** | Material Theme Builder | m3.material.io/theme-builder |
| **Apple HIG** | System Colors | developer.apple.com/design/human-interface-guidelines/color |
| **IBM Carbon** | Carbon Color Tokens | carbondesignsystem.com/guidelines/color/tokens |
| **Tailwind CSS** | Default Colors | tailwindcss.com/docs/customizing-colors |
| **Shopify Polaris** | Polaris Colors | polaris.shopify.com/design/colors |
| **Atlassian** | Design Tokens | atlassian.design/tokens |

### Palette Generation Tools 色板生成工具

| Tool | URL | Method |
|---|---|---|
| **Adobe Leonardo** | leonardocolor.io | CIECAM02, contrast-based |
| **Colorbox** (Lyft) | colorbox.io | Easing curves |
| **Huey** | huey.design | Lab-based scaling |
| **Chroma.js** | gka.github.io/chroma.js | Multi-space (LAB, LCH, CMYK) |
| **HSLuv** | hsluv.org | Perceptually uniform HSL |
| **Coolors** | coolors.co | Quick palette generation |

### Related Knowledge Files 相关知识文件

- Typography System → `knowledge/design-practice/typography-system.md`
- Design Tokens Architecture → `knowledge/design-practice/design-tokens.md`

---

## 12. Key Formulas & Algorithms 关键公式与算法

### WCAG Contrast Ratio 对比度公式

```
R = (L1 + 0.05) / (L2 + 0.05)

L1 = 较亮颜色的相对亮度
L2 = 较暗颜色的相对亮度
R = 对比度比值 (1:1 至 21:1)
```

### OKHsl Palette Generation OKHsl 色板生成

```
For each scale number n (0 to 1):
  Hue:        H(n) = H_base + 5 × (1 - n)          // Bezold-Brücke 补偿
  Saturation: S(n) = -4(S_max - S_min)n² + 4(S_max - S_min)n + S_min
  Lightness:  L(n) = 1 - n (light mode) 或 n (dark mode)
```

### Accessible Scale Numbers 无障碍色阶编号

```
当两个色阶编号之差 ≥ 500 时 (以 0-1000 范围为例):
→ 颜色组合自动满足 WCAG AA 4.5:1 对比度要求

Example: neutral.0 + neutral.500 = ✅ AA
         blue.200 + blue.700   = ✅ AA
```

### Contrast Ratio from Scale Number 从色阶编号计算对比度

```
r(x) = e^(3.04x)

x = 归一化色阶值 (0-1)
r(x) = 目标对比度比值

Example: x = 0.5 → r = e^1.52 ≈ 4.57 (> 4.5, 满足 AA)
```

---

*Last updated: 2026-02-18*
*This knowledge file is part of the UX-UI design knowledge base.*
