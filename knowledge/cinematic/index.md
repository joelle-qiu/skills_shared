# 电影化设计知识库 Cinematic Design Knowledge

> 电影导演视觉语言到网页设计的翻译参考库。配合 `skills/cinematic-design/SKILL.md` 使用。
> 灵感来源：[cinematic-ui](https://github.com/akseolabs-seo/cinematic-ui) (MIT License)

## 使用原则

- **按阶段按需加载**，不要一次性读取所有文件
- 使用 `rg` 搜索特定导演、效果或构图，而非打开整个文件
- 每个文件都包含完整的 CSS/JS 实现代码

## 文件索引

### Phase 1: Decisions 决策阶段

| 文件 | 内容 | 数据量 |
|------|------|--------|
| `directors.md` | 世界导演风格库，按类型分类，含 Web 翻译建议 | 210+ 导演，20+ 类型 |

### Phase 2: Storyboard 分镜阶段

| 文件 | 内容 | 数据量 |
|------|------|--------|
| `hero-archetypes.md` | Hero 区域骨架结构，含导演适配度分级 | 30 个 archetype，5 大家族 |
| `narrative-beats.md` | 叙事节拍库 + 导演弧线模板 | 25 个节拍 + 18 个导演模板 |
| `section-functions.md` | 功能性 section 类型定义 | 50 个功能类型 |
| `section-archetypes.md` | 每个功能类型的结构变体 | 91+ 个结构变体 |

### Phase 3: Compiled Spec 编译规范阶段

| 文件 | 内容 | 数据量 |
|------|------|--------|
| `compositions.md` | 布局构图模式，含完整 CSS Grid/Flex 代码 | 80 个构图模式 |
| `interactions.md` | 交互效果库（hover/click/scroll），含完整 CSS/JS | 55+ 个效果 |
| `camera-effects.md` | 入场和揭示动效，含完整 CSS | 55 个效果 |
| `color-grades.md` | 电影色彩预设到 CSS filter 的翻译 | 100+ 个预设 |
| `typography-cinema.md` | 电影化文字处理技术 | 40+ 个处理方式 |
| `font-moods.md` | 按情绪配对的字体组合 | 30+ 个组合 |
| `textures.md` | 表面纹理技术（grain, grid, dust 等） | 30+ 个技术 |
| `background-techniques.md` | Hero 背景和氛围层技术 | 50+ 个技术 |
| `visual-elements.md` | 视觉装饰元素（badge, orb, divider 等） | 40 个元素 |
| `visual-styles.md` | 视觉风格交叉检查参考 | 多种风格 |
| `image-direction.md` | 图片方向指导（仅当设计含图片占位时使用） | 图片处理指南 |

## 搜索示例

```bash
# 按导演搜索
rg -n "Villeneuve|Nolan|Fincher" knowledge/cinematic/directors.md

# 按 Hero 类型搜索
rg -n "^##|^###|Hero|split|sticky" knowledge/cinematic/hero-archetypes.md

# 按交互效果搜索
rg -n "spotlight|tilt|magnetic|scramble" knowledge/cinematic/interactions.md

# 按背景技术搜索
rg -n "grain|mesh|orb|fog|grid" knowledge/cinematic/background-techniques.md

# 按色彩风格搜索
rg -n "noir|warm|cold|neon" knowledge/cinematic/color-grades.md
```

## 与其他知识库的关系

| 本库 | 互补知识库 | 关系 |
|------|-----------|------|
| `directors.md` (视觉灵感) | `design-systems/` (系统规范) | 灵感层 vs 规范层 |
| `compositions.md` (构图) | `design-practice/layout-patterns.md` (布局) | 电影化构图 vs 通用布局 |
| `interactions.md` (动效) | `design-practice/visual-craft.md` (视觉工艺) | 电影化动效 vs 通用交互 |
| `color-grades.md` (电影色彩) | `design-practice/color-system.md` (色彩系统) | 情感色彩 vs 系统色彩 |
| `typography-cinema.md` (电影排版) | `design-practice/design-tokens.md` (设计令牌) | 表现层 vs 系统层 |
