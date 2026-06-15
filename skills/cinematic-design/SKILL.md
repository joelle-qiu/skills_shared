---
name: cinematic-design
description: Cinematic web design skill using film director workflows. Use when the user asks for a cinematic site, movie-style landing page, director-inspired UI, premium showcase page, or high-end visual website. Walks through director selection, film research, storyboard, compiled spec, and implementation. Integrates with design-decision-chain for user goals and design-to-code for implementation.
---

# Cinematic Design Skill (电影化网页设计)

A reasoning-first web design methodology that uses film directors and movies as visual inspiration sources. Researches a real film's visual language, then translates it into page narrative, composition, motion, and implementable web specs.

> 灵感来源：[cinematic-ui](https://github.com/akseolabs-seo/cinematic-ui) (MIT License)

## When to Use 使用时机

Trigger this skill when the user says:
- "设计一个电影风格的网站" / "Design a cinematic website"
- "做一个导演风格的着陆页" / "Build a director-inspired landing page"
- "高端展示型网站" / "Premium showcase website"
- "电影感设计" / "Film-noir / sci-fi / thriller style page"
- "不要模板化的设计" / "Something that doesn't look like a template"

Do NOT use for:
- B 端工具型产品 → 使用 design-decision-chain
- 数据密集型界面 → 使用 design-decision-chain
- 普通企业后台 → 使用 design-decision-chain

## Integration with Other Skills 与其他技能的协作

```
design-decision-chain (Step 1-2)   →   cinematic-design (Phase 1-3)   →   design-to-code (Implementation)
用户目标 + 信息架构                     电影化视觉方案                       代码实现
                                            ↓
                                   design-review (验证)
```

- 用户目标和信息架构仍遵循 design-decision-chain 的 Step 1-2
- 视觉层面由本技能的电影化工作流接管
- 实现阶段交给 design-to-code 的 outside-in 流程
- 审查阶段使用 design-review

## Start Questionnaire 启动问卷

每次调用必须先完成启动问卷，不得跳过：

1. **启动方式**
   - `截图参考`：从截图或 URL 反推视觉参考
   - `分步选择`：让用户选择类型、导演、电影
   - `随机惊喜`：自动选择一组新的组合

2. **是否需要图片占位符**

3. **网站行业领域和页面列表**

Phase 1 仅在所有问卷项都回答或明确推断后才开始。

## Operating Model 工作模型

四个严格阶段，不得跳过，每个阶段产出独立的 markdown 文件。

### Phase 1: Decisions 决策

**参考知识文件**: `knowledge/cinematic/directors.md`

1. 用户选择（或随机推荐）导演和电影
2. 当可以联网时，**必须**研究该导演和电影的视觉语言：
   - 电影调色和光影行为
   - 摄影模式、构图逻辑、场景节奏
   - 美术设计或材质线索
   - 导演签名技术
   - 同行业 2-3 个高端网站参考
3. 执行唯一性审计（见 Demo Uniqueness Protocol）
4. 输出 `decisions.md`

**Film Selection 电影选择三问**（防止联想式选择）：
1. 这部电影为这个行业解决了什么**具体的视觉问题**？
2. 同一部电影是否能同样适用于三个不相关的行业？如果是，选择太泛了
3. 你是在选择电影本身，还是在选择电影的名气？

### Phase 2: Storyboard 分镜

**参考知识文件**:
- `knowledge/cinematic/hero-archetypes.md`
- `knowledge/cinematic/compositions.md`
- `knowledge/cinematic/section-archetypes.md`

固定内部顺序：
1. 定义全站电影语法（page-shell、导航姿态、构图规则、密度节奏）
2. 为每个主要页面角色写一个独立的场景论文
3. 锁定每个页面一个不可替代的签名构图
4. 仅在页面构图明确后才推导共享系统

输出内容：
- **导演简报**: 一句话视觉论文 + 3 个签名技术的 Web 翻译 + 色彩令牌 + 字体方向 + 动效规则
- **Premium Calibration 检查**: 见下方"高级感校准"
- **每页场景论文**: 页面视觉论文 + hero 主导声明 + 克制声明 + 材质论文 + 签名构图
- 输出 `storyboard.md`

### Phase 3: Compiled Spec 编译规范

**参考知识文件**:
- `knowledge/cinematic/interactions.md`
- `knowledge/cinematic/camera-effects.md`
- `knowledge/cinematic/color-grades.md`
- `knowledge/cinematic/typography-cinema.md`
- `knowledge/cinematic/textures.md`

1. 锁定每页的签名构图后再推导共享布局原语
2. 严格交互预算：
   - 每页最多 1 个重型交互
   - 每页最多 2 个抢眼的揭示动效
   - 其余动效必须服从于页面视觉论文
3. 创建入场动效地图（Entrance Map）：
   - 相邻 section 不得使用相同入场类型
   - `fadeUp` / `opacity + translateY` 每页最多出现 2 次
   - 每页至少 4 种不同入场类型
4. 提取完整 CSS（布局、入场、交互）
5. JS 必要的交互效果必须包含完整 JS 代码
6. 输出 `compiled-spec.md`

### Phase 4: Build & Verify 构建与验证

1. 严格按照 `compiled-spec.md` 实现，不得即兴发挥新布局
2. 添加 reduced-motion 处理和响应式行为
3. 通过 Anti-Garbage Checklist 验证
4. 交给 design-to-code 技能的 outside-in 流程实现
5. 交给 design-review 技能验证

## Demo Uniqueness Protocol 唯一性协议

当同一用户已经使用本技能创建过其他网站时：

1. 审查之前的产出，记录重复特征（如"左文右图 hero"、"暗色奢华配色"等）
2. 写一个 **Shell-ban list**：明确禁止让新作品与旧作品过于相似的布局特征
3. 选择一个不同的 **Primary composition family**（如：full-bleed stage、corridor、vertical tower、archive wall 等）
4. 新项目在灰度线框图层面必须与之前的项目明显不同

## Premium Calibration 高级感校准

在进入 Phase 3 之前，必须回答以下问题：

1. 3 秒后观众记住的一件事是什么？
2. 什么是刻意缺席的？
3. 哪个细节让页面感觉昂贵而非装饰？
4. 如果去掉 30% 的效果，页面会不会更强？
5. 这个页面感觉像自己的电影场景，还是首页的弱化版？
6. 如果把调色和字体都换成中性值，页面是否仍然有导演感？
7. 如果页面变成普通的 2×2 或 3 列卡片布局，什么核心理念会被打破？

**高级感信号** — 追求这些：
- 自信的尺度
- 有纪律的留白
- 清晰的层次
- 有控制的对比
- 有目的的构图
- 材质深度
- 克制的动效
- 有编辑感的色彩使用

**高级感失败模式** — 拒绝这些：
- 带电影调色的 Framer 模板
- 没有层次的动效展示
- 穿着电影外衣的 SaaS 页面
- 一堆漂亮部件但没有主导理念

## Anti-Garbage Checklist 反垃圾清单

代码实现前的最终检查：

### 拒绝这些默认模式
- [ ] 通用居中 hero + 渐变背景，没有空间概念
- [ ] 每个 section 都用 `translateY + fade`
- [ ] 每个卡片同样的 hover 效果
- [ ] 可见的 2×2 或 3 列卡片矩阵
- [ ] 平坦的页面节奏（每个 section 同样高度和密度）
- [ ] 通用 section 顺序：Hero → Features → Stats → Testimonials → CTA
- [ ] 太多强调色争夺注意力

### 要求电影化结构
- [ ] 每页有清晰的节奏：壮观、信息、呼吸、高潮
- [ ] 先定义全站电影语法
- [ ] 然后定义每个主要页面角色为自己的场景
- [ ] 然后锁定每页的不可替代构图
- [ ] 最后才推导共享系统
- [ ] 让导演参考影响构图，不只是颜色

### 视觉密度规则
- [ ] Hero: 文字之外至少 3 个视觉元素
- [ ] 普通内容 section: 至少 1-2 个辅助视觉元素
- [ ] 空白只在刻意的呼吸节拍时使用

### 动效规则
- [ ] 相邻 section 不重复相同入场方式
- [ ] 每页最多 1 个重型交互
- [ ] 每页最多 2 个明显的动效亮点
- [ ] 如果动效去掉后无损失，就去掉它

## Anti-Convergence System 反趋同系统

防止跨项目或跨页面使用相同的 shell/rhythm/section 逻辑：

1. **Hash-Based Selection**: 当参考库提供多个导演兼容选项时，用站点名称的 hash 作为起始位置选择，而非总选最明显的那个
2. **Cross-Page Rules**: 同一功能类型在不同页面应使用不同的 archetype；同一 archetype id 在全站最多出现 2 次
3. **Required Checks**: 每页至少 2 个 section 在结构上与默认营销布局不同

## Reference Protocol 参考协议

当用户提供参考截图或 URL 时：

**允许借鉴的维度**: 节奏、密度、字体态度、图片处理、材质感、构图、交互克制度、导航姿态

**禁止借鉴**: 复制完整 section 顺序、重建相同的 hero 构图、克隆同样的卡片系统

**安全参考法**: 多个参考时，给每个分配角色：
- 参考 A: 节奏和节奏感
- 参考 B: 材质和表面处理
- 参考 C: 字体和编辑态度

然后通过选定的电影和导演重写所有三个。

## Output Templates 产出模板

### decisions.md

```markdown
# Design Decisions

- Entry mode:
- Genre:
- Director:
- Film:
- Niche:
- Pages:
- Image placeholders:

## Film Selection Reasoning
1. What visual problem does this film solve for this niche:
2. Would this film work for 3 unrelated niches (should be no):
3. Picking the film or its reputation:

## Demo Uniqueness Audit
- Previous-work audit:
- Shell-ban list:
- Primary composition family:

## Research Notes
### Film Palette
- Primary / Secondary / Accent / Shadow / Text

### Director Signatures
1. [Signature technique → Web translation]
2. [Signature technique → Web translation]
3. [Signature technique → Web translation]

### Film Translation Notes
- Framing / Rhythm / Lighting / Space / Materiality
```

### storyboard.md

```markdown
# Director's Treatment

## Director Brief
- Visual thesis:
- Signature technique 1 → Web translation:
- Signature technique 2 → Web translation:
- Signature technique 3 → Web translation:
- Motion rules:
- Typography rules:

## Site Cinematic Grammar
- Page-shell logic:
- Navigation posture:
- Framing discipline:
- Density cadence:
- Recurring material layers:

## Page Arc: [Page Name]
- Page scene thesis:
- One big idea:
- Hero dominance statement:
- Restraint statement:
- Material thesis:
- Signature composition:
- Grid fallback test:
- Section sequence:

### Scene 1
- Beat / Function / Archetype / Composition ref / Camera ref / Interaction ref
```

### compiled-spec.md

```markdown
# Compiled Spec

## Page: [Name]
- Page scene thesis:
- Signature composition:
- One big idea:
- Heavy interaction (max 1):
- Showy reveals (max 2):

## Entrance Map
- Scene 1: [entrance type]
- Scene 2: [different type]
- Scene 3: [different type]

### Scene 1
- Beat / Function / Entrance / Interaction

[CSS: layout, entrance, interaction]
[JS: only if interaction requires it]

## Derived Global Tokens
:root { ... }
```

## Hard Rules 硬性规则

- 通过色彩、字体、间距、构图和动效保持选定的导演和电影语言
- 导演名、电影名、阶段标签等工作流元数据不出现在最终 UI 中
- 变化 section 节奏：壮观、密集信息、呼吸空间的混合
- 每页至少 4 种不同入场模式
- 相邻 section 不得以相同方式揭示
- 每页围绕一个大视觉理念保持可读性
- 先全站电影语法，后页面场景，后签名构图，最后共享系统
- 内页必须像同一部电影的新场景，而非首页的简化版
- 把 grid 当作基础设施，不是构图本身
- 克制是一种设计工具：高端作品往往是去掉 20% 的显而易见的动作

---

*Skill: cinematic-design*
*Author: zhi.qu*
*Date: 2026-04-16*
*Inspired by: cinematic-ui (MIT License, by akseolabs-seo)*
