# Project Case Studies Index 项目案例索引

> **Last updated 最后更新**: 2026-02-18  
> **Total files 文件数**: 2 case studies  
> **Author 作者**: zhi.qu

---

## Case Studies 项目案例

| File 文件 | Project Type 项目类型 | Key Theme 核心主题 | Lines 行数 |
|---|---|---|---|
| [aqualife-case-study.md](aqualife-case-study.md) | C 端内容社区 | 视觉美感从第一版开始、氛围层设计、Anti-AI 模式 | ~300 |
| [chargeops-case-study.md](chargeops-case-study.md) | B 端运维 Dashboard | Token 系统、统一色系、图表高级感、主题切换架构 | ~400 |

---

## Cross-Project Comparison 跨项目对比

### C 端 vs B 端设计差异

| Dimension 维度 | C 端 (AquaLife) | B 端 (ChargeOps) |
|---|---|---|
| **交互姿态** | Transient (瞬态) | Sovereign (常驻) |
| **信息密度** | 低密度，留白多 | 高密度，信息丰富 |
| **视觉策略** | 情感化、品牌表达 | 高效、专业、数据优先 |
| **色彩倾向** | 鲜明、有情感温度 | 沉稳、低饱和、主题统一 |
| **动效目的** | 吸引注意力、增加活力 | 传达状态变化、辅助理解 |
| **布局模式** | Z-Pattern / Layer-Cake | F-Pattern + Sidebar |
| **网格系统** | 12 列 | 24 列 |
| **移动端优先级** | 高 (70% 移动用户) | 低 (桌面优先) |
| **主题模式** | 单主题 (浅色) | 双主题 (浅色/深色) |
| **组件复杂度** | 简单 (卡片/列表) | 复杂 (图表/地图/表格) |
| **Hero 区域** | 全宽沉浸式 | 无 (KPI 卡片行) |
| **导航** | 顶部导航栏 | 左侧侧边栏 |

### C 端设计要点

1. **第一印象 = 视觉氛围** — Hero 区域决定用户是否继续浏览
2. **情感化设计** — 色彩和动效传达品牌个性
3. **移动优先** — 70%+ 流量来自移动端
4. **内容为王** — 组件服务于内容展示
5. **入口清晰** — 所有导航选项直接可见

### B 端设计要点

1. **信息效率 = 核心价值** — KPI 卡片 + F 型扫描
2. **减少眼疲劳** — 深色主题适合长时间使用
3. **数据可视化** — 图表选型和自定义决定"高级感"
4. **主题系统** — 浅色/深色模式是标配
5. **Token 系统** — 品牌色/主题色切换必须基于 Token

---

## Universal Lessons 通用教训清单

以下教训适用于所有项目，无论 C 端还是 B 端：

### Architecture 架构层

| # | Lesson 教训 | Source 来源 |
|---|---|---|
| 1 | **Token 系统是 Day 1 必须项** — 所有色值通过 CSS 变量引用 | ChargeOps: 配色迁移痛苦 |
| 2 | **统一色系 = 所有色都统一** — 包括语义色 | ChargeOps: 金色中混入绿红 |
| 3 | **氛围层 = position: fixed** — 不随页面滚动 | ChargeOps: 背景点滚动 Bug |

### Visual Design 视觉设计

| # | Lesson 教训 | Source 来源 |
|---|---|---|
| 4 | **视觉氛围是第一优先级** — 没有氛围 = 模板化 | AquaLife: 第一版 "AI 味重" |
| 5 | **设计规范要包含具体 CSS 技法** — 不只是关键词 | AquaLife: "清新" ≠ 实现方案 |
| 6 | **占位策略决定第一印象** — emoji << 渐变 << 真实图片 | AquaLife + ChargeOps |
| 7 | **标准图表 ≠ 高级感** — 必须自定义样式 | ChargeOps: 图表 3 次改版 |

### Implementation 实现层

| # | Lesson 教训 | Source 来源 |
|---|---|---|
| 8 | **CSS 动画不混用简写和展开形式** | AquaLife: animation 冲突 |
| 9 | **Leaflet CSS 在全局导入，不在组件内** | ChargeOps: 构建错误 |
| 10 | **构建缓存损坏: 清除 .next 重新构建** | ChargeOps: webpack 错误 |
| 11 | **peer 依赖冲突: --legacy-peer-deps** | ChargeOps: Tremor + React 19 |

### Process 流程

| # | Lesson 教训 | Source 来源 |
|---|---|---|
| 12 | **迭代是正常的** — 图表/配色经历多次改版才达标 | ChargeOps |
| 13 | **从外到内实现** — 全局样式 → 布局 → 氛围 → 组件 → 交互 | 两个项目总结 |
| 14 | **先实现氛围层再实现内容** — 否则氛围层容易被跳过 | AquaLife 教训 |

---

## Usage Guide 使用指南

### 开始新项目前

1. 阅读与目标项目类型相近的案例 (C 端读 AquaLife, B 端读 ChargeOps)
2. 浏览通用教训清单，避免已知陷阱
3. 参考跨项目对比表确定设计方向

### 设计审查时

1. 对照案例中的"有效视觉技法"检查是否遗漏
2. 对照"实现陷阱"检查是否踩坑
3. 用评分表评估当前实现的还原度

### 复盘时

按照案例模板结构进行新项目的复盘，确保经验得以沉淀。

---

*File: knowledge/projects/index.md*  
*Author: zhi.qu*  
*Date: 2026-02-18*
