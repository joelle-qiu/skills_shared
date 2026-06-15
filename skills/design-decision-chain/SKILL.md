---
name: design-decision-chain
description: Systematic design thinking decision chain for page-level UI/UX design. Use when designing a new page, redesigning an existing page, or evaluating a page design. Walks through the full chain from user goals to design delivery with actionable knowledge at each step.
---

# Design Decision Chain (设计思维决策链)

A systematic, step-by-step methodology for page-level design. Each step builds on the previous one, progressing from abstract to concrete.

## The Chain

```
用户目标 → 信息架构 + 任务流程 → 布局设计 + 组件选择 → 色彩系统 + 图标系统 → 视觉氛围 → 细节打磨 → 设计交付
```

**Core principle**: Every design decision must answer "why" — not "does it look good."

## Step 1: User Goal Analysis (用户目标分析)

**Theory**: Cooper's Goal-Directed Design + Garrett's Strategy Plane

1. **Who** is the user? → Define persona (primary, secondary)
2. **What** is the user trying to accomplish? → End goals, experience goals
3. **What type** of page is this? → Determine page category:

| Page Type | Core Goal | Design Strategy |
|-----------|----------|----------------|
| Display (展示型) | Brand + conversion | Large visuals, emotional design |
| Tool (工具型) | Task efficiency | Clear structure, minimal distraction |
| Content (内容型) | Immersive reading | Typography-first, clean |
| List (列表型) | Browse + filter | Moderate density, scan-friendly |
| Data (数据型) | Quick insight | Visualization, clear hierarchy |
| Conversational (对话型) | Real-time exchange | Clear messages, easy input |

**Deliverable**: Page type classification + user goal statement

## Step 2: Information Architecture (信息架构 + 任务流程)

**Theory**: Garrett's Structure Plane + Norman's Conceptual Models

1. **Extract** all information from PRD
2. **Classify** — group related information
3. **Prioritize** — rank by user task importance
4. **Organize** — determine visual flow pattern:
   - Desktop: F-pattern (left-to-right, top-to-bottom)
   - Mobile: Linear (top-to-bottom)
5. **Map task flows** — identify core paths, branches, error states

**Deliverable**: Information grouping + priority ranking + task flow diagram

## Step 3: Layout + Component Selection (布局设计 + 组件选择)

**Knowledge files**:
- `knowledge/design-practice/layout-patterns.md` — Grid systems, page layouts, responsive patterns, visual flow
- `knowledge/design-practice/component-selection.md` — Component decision trees, selection principles
- `knowledge/design-practice/data-visualization.md` — Chart type decision tree, dashboard layout, chart color/interaction (for Data pages)

### Layout Process
1. Choose grid system based on platform and content density
2. Define page zones (navigation, primary content, secondary content, actions)
3. Apply visual hierarchy within zones
4. Plan responsive breakpoints

### Component Process
1. For each information group, determine the nature: input / display / action / navigation / feedback
2. Walk the component decision tree to select appropriate components
3. Validate against principles: cognitive load, data scale, frequency, mobile adaptation
4. **For Data/Dashboard pages**: Use the chart type decision tree from `data-visualization.md` §2 to select chart types based on data relationships

**Deliverable**: Wireframe layout + component specification per zone

## Step 4: Color + Icon System (色彩系统 + 图标系统)

**Knowledge files**:
- `knowledge/design-practice/color-system.md` — Palette construction, semantic colors, dark mode, WCAG
- `knowledge/design-practice/icon-system.md` — Icon selection, sizing, style consistency
- `knowledge/design-practice/design-tokens.md` — Token architecture, theme switching, naming convention

### Color Process
1. Define brand primary color (or inherit from design system)
2. Generate 10-step tonal palette from primary
3. Define neutral gray scale (not pure black/white)
4. Assign functional colors: success, warning, error, info
5. Define background hierarchy
6. Apply 60-30-10 distribution rule
7. Validate WCAG contrast ratios
8. **构建 Token 架构** — 同时将色值组织为 Primitive → Semantic → Component 三层令牌，参考 `design-tokens.md`

### Icon Process
1. Decide if icons are needed (text alone may suffice)
2. Choose icon style matching project tone (line / fill / duotone)
3. Define icon size system (16/20/24/32/48px)
4. Ensure semantic accuracy and visual weight consistency
5. Maintain uniform stroke width and corner style

**Deliverable**: Color token table + icon specification

## Step 4.5: Visual Atmosphere (视觉氛围) ⭐ CRITICAL

**Theory**: Norman's Aesthetic-Usability Effect — users perceive beautiful designs as more usable, even when objective usability is equivalent. Visual craft communicates quality, trust, and brand identity.

**Knowledge file**: `knowledge/design-practice/visual-craft.md` — CSS atmosphere techniques, theme-to-visual mapping, anti-AI patterns

**Input**: Brand colors from Step 4 + project theme from Step 1

### Atmosphere Process

1. **Extract mood keywords** — Derive 3-5 emotional keywords from the project theme
   - Example (aquarium): "深邃·沉浸·清澈·自然·宁静"
   - Example (SaaS): "专业·清爽·信任·创新·效率"
   - Example (e-commerce): "活力·温暖·信任·丰富·愉悦"

2. **Choose dominant visual strategy**:
   | Strategy | When to Use | Key Characteristics |
   |----------|-------------|---------------------|
   | Dark immersive (深邃沉浸) | Nature, gaming, luxury, creative | Dark gradients, glowing accents, atmospheric depth |
   | Light airy (明亮通透) | SaaS, medical, education | Clean whites, subtle mesh, floating cards |
   | Warm cozy (温暖舒适) | Food, social, lifestyle | Earth tones, rounded shapes, textured surfaces |
   | Bold vibrant (大胆鲜明) | E-commerce, entertainment, youth | Saturated colors, dynamic layouts, animated elements |
   | Minimal sophisticated (极简精致) | Finance, enterprise, portfolio | Restrained palette, generous whitespace, sharp typography |

3. **Plan depth layers** — Define what exists at each visual plane:
   - Layer 0: Background (gradient/mesh/pattern/solid)
   - Layer 1: Ambient effects (light orbs, blur halos, grain texture)
   - Layer 2: Decorative elements (particles, shapes, illustrations, wave dividers)
   - Layer 3: Content containers (cards, sections with their visual strategy)
   - Layer 4: Foreground content (text, CTAs, icons)
   - Minimum: 3 layers for any page. Landing pages: 4-5 layers.

4. **Specify theme-specific decorative elements** — Choose 2-3 CSS decorative elements that connect to the project theme (not generic):
   - Aquarium: floating bubbles, caustic light, wave SVG dividers
   - SaaS: grid pattern, gradient orbs, geometric shapes
   - E-commerce: confetti particles, warm radial glows, curved sections

5. **Define card/container visual strategy** — NOT "use a Card component." Specify:
   - Card surface (gradient cover / glassmorphism / accent border / dark card / outlined)
   - Hover behavior (lift + shadow / glow / scale / reveal content)
   - Placeholder strategy (gradient composition / geometric pattern / icon + gradient — NEVER emoji)

6. **Define section transitions** — How sections connect visually:
   - Wave SVG divider / diagonal cut / gradient fade / curved arch / mesh overlap
   - Each transition should feel natural for the chosen visual strategy

### Anti-AI Checklist (validate before proceeding)

| Check | Pass Criteria |
|-------|---------------|
| No emoji placeholders | All visual placeholders use gradients, textures, or patterns |
| Visual depth exists | At least 3 depth layers are defined |
| Bold color zones | Color follows 60-30-10 with confidence, not timid single-shade |
| Theme connection | 2+ decorative elements directly relate to project theme |
| Section transitions | No hard-cut boundaries between sections |
| Card craft defined | Cards have explicit surface, hover, and placeholder strategies |
| No generic defaults | Design choices are intentional, not "whatever the component gives" |

**Deliverable**: Visual atmosphere specification (mood keywords + visual strategy + depth layers + decorative elements + card strategy + section transitions + anti-AI validation)

## Step 5: Detail Refinement (细节打磨)

**Knowledge file**: `knowledge/design-practice/detail-refinement.md` — Spacing, motion, states, micro-interactions

1. **Spacing**: Apply base-unit spacing system (4px or 8px grid)
2. **Motion**: Define transition durations and easing curves
3. **States**: Specify all interaction states per component (default, hover, active, focused, disabled, loading, error, empty, success)
4. **Typography details**: Line height, letter spacing, number formatting
5. **Responsive polish**: Touch targets, mobile-specific adaptations
6. **Accessibility**: Contrast, keyboard navigation, screen reader support

**Deliverable**: Detailed design specification with all states and edge cases

## Step 6: Design Delivery (设计交付)

**Theory**: Cooper's Support Phase

1. Document design decisions with rationale (cite which principle/framework)
2. Annotate specifications for development (spacing, colors, typography, states)
3. Provide interaction state matrix
4. Include responsive adaptation rules
5. Note accessibility requirements
6. **同时构建 Token 架构** — 在交付中包含完整的 Design Token 定义（Primitive → Semantic → Component），参考 `knowledge/design-practice/design-tokens.md`

**Deliverable**: Complete design specification document (including token architecture)

After design delivery, use the **design-to-code** skill (`~/.cursor/skills/design-to-code/SKILL.md`) to guide high-fidelity implementation.

## Step 7: Implementation Verification (实现验证) 🆕

**Skill**: `~/.cursor/skills/design-review/SKILL.md` — Design review and fidelity audit

After the design has been implemented in code, perform a systematic fidelity review:

1. **Select review mode**:
   - Mode A: Spec-vs-Implementation — when design spec exists
   - Mode B: General Design Review — when no spec, evaluate against UED theory
2. **Audit 8 dimensions**: Layout, Color, Typography, Component, Visual Atmosphere, Interaction, Responsive, Anti-AI
3. **Calculate overall score** (0-100, weighted by dimension importance)
4. **Output review report** with Critical Issues, Warnings, and Suggestions
5. **Iterate** until score ≥ 90 (excellent) or ≥ 75 (good, ship with known issues)

**Deliverable**: Design review report with score and actionable fix recommendations

## Using the Chain

### Full Chain (New Page Design)
Walk all 8 steps sequentially (1 → 2 → 3 → 4 → 4.5 → 5 → 6 → 7). Each step's output feeds the next.

### Partial Chain (Specific Tasks)
- Redesigning layout only → Start at Step 3
- Adding color to wireframes → Start at Step 4
- Defining visual atmosphere → Start at Step 4.5
- Polishing an existing design → Start at Step 5
- Implementing from a design spec → Use Step 6 deliverable + design-to-code skill
- Reviewing a design implementation → Use Step 7 (design-review skill)
- Evaluating a design → Walk the chain as a checklist (include Step 4.5 Anti-AI Checklist)

### Integration with Design Systems
At Steps 3-5, reference the appropriate design system knowledge:
- `knowledge/design-systems/apple-hig.md` — for Apple platform targets
- `knowledge/design-systems/material-design-3.md` — for Android/cross-platform
- `knowledge/design-systems/ant-design-5.md` — for Chinese enterprise B-end
- `knowledge/design-systems/arco-design.md` — for enterprise quick scaffold

### Integration with Theory
At Steps 1-2, reference the foundational books:
- `knowledge/books/about-face.md` — Goal-directed design, personas
- `knowledge/books/elements-of-user-experience.md` — Five planes framework
- `knowledge/books/dont-make-me-think.md` — Usability heuristics
- `knowledge/books/design-of-everyday-things.md` — Cognitive foundations

### Integration with Cinematic Design
When the page type is **Display (展示型)** and the user requests cinematic/premium/film-inspired style:
- Complete Steps 1-2 of this chain (user goals + information architecture)
- Then switch to `~/.cursor/skills/cinematic-design/SKILL.md` for Steps 3-6 (visual design via director workflow)
- Return to Step 7 of this chain for implementation verification

## Quality Gates (防退化质量关卡)

Borrowed from cinematic design methodology's anti-degradation mechanisms. Apply these checks at key stages to prevent generic output.

### Gate 1: After Step 3 (Layout) — Anti-Template Check

| Check | Question |
|-------|----------|
| Section Order | 是否使用了默认的 Hero → Features → Stats → CTA 排列？如果是，重新考虑叙事节奏 |
| Layout Variety | 相邻的 section 是否使用了不同的布局模式？至少 3 种不同的构图方式 |
| Grid Dependency | 页面是否过度依赖 2×2 或 3 列卡片布局？如果去掉这些布局页面会不会失去特色？ |
| Rhythm | 是否包含壮观、信息、呼吸空间的节奏变化？ |

### Gate 2: After Step 4.5 (Visual Atmosphere) — Premium Calibration

| Check | Question |
|-------|----------|
| One Big Idea | 3 秒后观众记住的一件事是什么？ |
| Intentional Absence | 什么是刻意缺席的？ |
| Expensive Detail | 哪个细节让页面感觉昂贵而非装饰？ |
| Subtraction Test | 如果去掉 30% 的效果，页面会不会更强？ |
| Material Depth | 表面是否有材质深度（不只是平面色块）？ |
| Motion Budget | 每页的动效是否控制在预算内？（最多 1 个重型交互 + 2 个亮点动效） |

### Gate 3: After Step 6 (Design Delivery) — Anti-AI Final Check

| Check | Question |
|-------|----------|
| Entrance Variety | 每页是否至少有 4 种不同的入场动效？相邻 section 不重复？ |
| Unique Identity | 如果把这个设计和你的上一个项目放在一起（去掉颜色），线框图层面是否有明显不同？ |
| Director Test | 如果把调色和字体都换成中性值，页面是否仍然有独特的构图和节奏？ |
| Interior Pages | 内页是否像首页的简化版？还是各自有独立的场景感？ |

这些质量关卡是可选的，但强烈建议在展示型页面和高端项目中使用。
