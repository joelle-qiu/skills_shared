# UED Agent — UX/UI 设计专家智能体

> 一个基于 Cursor Agent Skills 构建的 UX/UI 设计专家智能体，融合经典设计理论与实战经验，提供从设计决策到代码实现的全流程指导。

## 项目结构

```
ued-agent/
├── agents/                          # 智能体定义（Subagent Definition）
│   └── ued-expert.md                # UED 专家 subagent 核心配置
│
├── skills/                          # 智能体技能（Subagent Skills）
│   ├── design-decision-chain/       # 设计思维决策链
│   │   └── SKILL.md
│   ├── design-reference/            # 设计参考与灵感
│   │   ├── SKILL.md
│   │   └── platforms.md             # 参考平台目录
│   ├── design-review/               # 设计审查与还原度审计
│   │   └── SKILL.md
│   ├── design-to-code/              # 设计到代码实现指导
│   │   └── SKILL.md
│   ├── cinematic-design/            # 电影化网页设计（融合 cinematic-ui）
│   │   └── SKILL.md
│   └── read-books/                  # 书籍阅读与知识提取
│       ├── SKILL.md
│       └── reference.md             # 知识文件模板
│
├── scripts/                         # 一键安装到 Cursor
│   ├── install-to-cursor.sh         # macOS / Linux
│   └── install-to-cursor.ps1        # Windows PowerShell
│
└── knowledge/                       # 知识库
    ├── books/                       # 设计书籍笔记
    │   ├── index.md
    │   ├── about-face.md            # About Face — 交互设计精髓
    │   ├── design-of-everyday-things.md  # 设计心理学
    │   ├── dont-make-me-think.md    # Don't Make Me Think
    │   └── elements-of-user-experience.md  # 用户体验要素
    │
    ├── component-libs/              # 组件库参考
    │   ├── index.md
    │   ├── shadcn-ui.md
    │   ├── radix-themes.md
    │   ├── nextui.md
    │   ├── tremor.md
    │   └── daisyui.md
    │
    ├── design-practice/             # 设计实践指南
    │   ├── index.md
    │   ├── color-system.md          # 色彩系统
    │   ├── layout-patterns.md       # 布局模式
    │   ├── component-selection.md   # 组件选择
    │   ├── icon-system.md           # 图标系统
    │   ├── visual-craft.md          # 视觉工艺
    │   ├── detail-refinement.md     # 细节打磨
    │   ├── data-visualization.md    # 数据可视化
    │   └── design-tokens.md         # 设计令牌
    │
    ├── design-systems/              # 设计系统研究
    │   ├── index.md
    │   ├── material-design-3.md     # Material Design 3
    │   ├── ant-design-5.md          # Ant Design 5
    │   ├── apple-hig.md             # Apple Human Interface Guidelines
    │   └── arco-design.md           # Arco Design
    │
    ├── icon-libs/                   # 图标库参考
    │   ├── index.md
    │   ├── lucide-icons.md
    │   ├── phosphor-icons.md
    │   └── material-symbols.md
    │
    ├── cinematic/                   # 电影化设计参考库（融合 cinematic-ui）
    │   ├── index.md                 # 索引与使用指南
    │   ├── directors.md             # 210+ 导演风格库
    │   ├── hero-archetypes.md       # 30 个 Hero 骨架结构
    │   ├── compositions.md          # 80 个布局构图（含 CSS）
    │   ├── interactions.md          # 55+ 交互效果（含 CSS/JS）
    │   ├── camera-effects.md        # 55 个入场动效（含 CSS）
    │   ├── color-grades.md          # 100+ 电影色彩预设
    │   ├── typography-cinema.md     # 40+ 电影化文字处理
    │   ├── font-moods.md            # 30+ 字体情绪配对
    │   ├── textures.md              # 30+ 表面纹理技术
    │   ├── background-techniques.md # 50+ 背景氛围层技术
    │   ├── visual-elements.md       # 40 个视觉装饰元素
    │   ├── narrative-beats.md       # 25 叙事节拍 + 导演弧线
    │   ├── section-archetypes.md    # 91+ Section 结构变体
    │   └── section-functions.md     # 50 个 Section 功能类型
    │
    └── projects/                    # 项目案例研究
        ├── index.md
        ├── aqualife-case-study.md
        └── chargeops-case-study.md
```

## Skills 技能说明

### 1. Design Decision Chain 设计思维决策链

系统化的页面级 UI/UX 设计方法论，从用户目标到设计交付的完整决策链：

```
用户目标 → 信息架构 → 布局+组件 → 色彩+图标 → 视觉氛围 → 细节打磨 → 设计交付 → 实现验证
```

融合了 Cooper 目标导向设计、Garrett 五层模型、Norman 认知原则、Krug 可用性法则。

### 2. Design Reference 设计参考与灵感

三种模式获取设计参考：

| 模式 | 用途 | 来源 |
|------|------|------|
| Study 知识沉淀 | 系统学习设计系统 | Apple HIG、Material Design、Ant Design |
| Search 搜索参考 | 竞品分析、模式查找 | Stripe、Linear、Notion、Vercel |
| Browse 实时浏览 | 视觉灵感 | Dribbble、Mobbin、Godly.website |

### 3. Design Review 设计审查

两种审查模式：

- **Mode A**: 规范对比审查 — 对比设计规范与实现的还原度（8 个维度，100 分制）
- **Mode B**: 通用设计审查 — 基于 UED 理论评估设计质量

### 4. Design-to-Code 设计到代码

从设计规范到高保真代码的实现指导，遵循 outside-in 实现顺序：

```
全局基础 → 布局骨架 → 氛围层 → 组件实现 → 交互动效
```

### 5. Cinematic Design 电影化网页设计

基于电影导演工作流的网页视觉设计方法论（融合 [cinematic-ui](https://github.com/akseolabs-seo/cinematic-ui)，MIT License）：

| 阶段 | 工作内容 | 产出物 |
|------|---------|--------|
| Phase 1 | 选择导演+电影，研究视觉语言 | `decisions.md` |
| Phase 2 | 全站电影语法、页面场景论文、签名构图 | `storyboard.md` |
| Phase 3 | 摄影机、交互、构图、纹理的详细规范 | `compiled-spec.md` |
| Phase 4 | 实现代码 + 反垃圾检查 | HTML/CSS/JS |

包含防退化机制：Anti-Garbage（反垃圾清单）、Anti-Convergence（反趋同系统）、Premium Calibration（高级感校准）、Demo Uniqueness Protocol（唯一性协议）。

### 6. Read Books 书籍阅读

通过网络搜索提取书籍知识，生成结构化知识文件。

## Knowledge 知识库说明

### 设计理论 (books/)

| 书籍 | 作者 | 核心价值 |
|------|------|---------|
| About Face | Alan Cooper | 目标导向设计、人物画像 |
| 用户体验要素 | Jesse James Garrett | 五层模型框架 |
| Don't Make Me Think | Steve Krug | 可用性三定律 |
| 设计心理学 | Donald Norman | 认知心理学六原则 |

### 设计实践 (design-practice/)

覆盖色彩系统、布局模式、组件选择、图标系统、视觉工艺、细节打磨、数据可视化、设计令牌等完整实践指南。

### 设计系统 (design-systems/)

深度研究 Material Design 3、Ant Design 5、Apple HIG、Arco Design 四大主流设计系统。

### 组件库 & 图标库 (component-libs/ & icon-libs/)

shadcn/ui、Radix Themes、NextUI、Tremor、DaisyUI 组件库以及 Lucide、Phosphor、Material Symbols 图标库的完整参考。

## 如何使用

### 一键安装到 Cursor（推荐）

解压或克隆本仓库后，在仓库根目录执行：

**macOS / Linux**

```bash
chmod +x scripts/install-to-cursor.sh
./scripts/install-to-cursor.sh
# 可选：同时把 knowledge 拷到你的业务项目根目录
./scripts/install-to-cursor.sh --knowledge /path/to/your-app
# 仅预览将要执行的操作
./scripts/install-to-cursor.sh --dry-run
```

**Windows（PowerShell）**

```powershell
Set-ExecutionPolicy -Scope CurrentUser RemoteSigned -Force   # 若尚未允许本地脚本，仅需一次
.\scripts\install-to-cursor.ps1
# 可选：把 knowledge 拷到业务项目根目录
.\scripts\install-to-cursor.ps1 -KnowledgeTarget "D:\work\my-app"
```

脚本会写入 Cursor 默认路径：`~/.cursor/agents/`、`~/.cursor/skills/`（Windows 为 `%USERPROFILE%\.cursor\...`）。完成后请**重启 Cursor** 或新开窗口。

### 在 Cursor 中手动使用

1. 将 `agents/ued-expert.md` 复制到 `~/.cursor/agents/` 目录（注册 subagent）
2. 将 `skills/` 下的技能文件复制到 `~/.cursor/skills/` 目录
3. 将 `knowledge/` 目录放在项目工作区中
4. Cursor Agent 会自动识别并使用这些技能，可通过 `/ued-expert` 调用

### 技能触发示例

```
"设计一个充电桩管理平台首页"      → 触发 design-decision-chain
"参考 Linear 的设计风格"          → 触发 design-reference (Search 模式)
"审查设计还原度"                  → 触发 design-review
"基于设计规范开发首页"            → 触发 design-to-code
"做一个电影风格的着陆页"          → 触发 cinematic-design
"高端展示型网站"                  → 触发 cinematic-design
"读一下《交互设计精髓》"          → 触发 read-books
```

## 作者

**zhi.qu**

## 日期

2026-02-25
