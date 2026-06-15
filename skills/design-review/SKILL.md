---
name: design-review
description: Systematic design review and fidelity audit skill. Use when reviewing a design implementation against its specification, or performing a general UX design review. Outputs a structured review report with fidelity scores and actionable fix recommendations.
---

# Design Review Skill (设计审查技能)

A systematic methodology for auditing design implementations. Provides two review modes: specification-based fidelity review and general UX design review.

## When to Use 使用时机

Trigger this skill when the user says:
- "审查设计" / "Review the design"
- "检查还原度" / "Check design fidelity"
- "对比规范和实现" / "Compare spec vs implementation"
- "设计审查" / "Design audit"
- "这个页面做得怎么样" / "How well is this page done"

## Mode Selection 模式选择

### Mode A: Spec-vs-Implementation Review (规范对比审查)
**Prerequisites**: A design specification document + a running/built page
**Purpose**: Measure how faithfully the implementation matches the design spec

### Mode B: General Design Review (通用设计审查)
**Prerequisites**: A running/built page (no spec needed)
**Purpose**: Evaluate the design quality based on UED theory and best practices

---

## Mode A: Spec-vs-Implementation Review 规范对比审查

### Step 1: Preparation 准备

1. Read the full design specification document
2. Open the implemented page (dev server or production URL)
3. Take screenshots or use browser tools to inspect the implementation

### Step 2: Review Dimensions 审查维度

#### A1. Layout Fidelity 布局还原 (Weight: 15%)

| Check Item 检查项 | Method 方法 |
|---|---|
| Grid system matches spec | Compare column ratios, span values |
| Content area widths | Measure actual widths vs spec values |
| Section ordering | Verify information hierarchy matches |
| Spacing between sections | Inspect gap/margin values vs spacing tokens |
| Sidebar width & behavior | Verify collapse behavior, width values |
| Header height & sticky behavior | Scroll and verify |

**Score criteria 评分标准**:
- 90-100: All grid ratios, widths, and spacing match exactly
- 70-89: Minor deviations in spacing, overall structure correct
- 50-69: Some sections in wrong order or wrong proportions
- <50: Layout significantly different from spec

#### A2. Color Fidelity 色彩还原 (Weight: 20%)

| Check Item 检查项 | Method 方法 |
|---|---|
| Brand/accent colors match | Extract colors via DevTools, compare hex values |
| Background colors match | Check page-bg, card-bg, surface colors |
| Text colors match | Primary, secondary, muted text |
| Semantic colors match theme | Success/error/warning in correct color system |
| Dark mode colors implemented | Toggle theme, verify all tokens switch |
| Gradient directions & stops | Compare gradient CSS vs spec |

**Score criteria 评分标准**:
- 90-100: All colors use tokens from spec, both themes perfect
- 70-89: Colors mostly correct, minor deviations
- 50-69: Some hardcoded colors, theme partially works
- <50: Significant color mismatches or broken theme

#### A3. Typography Fidelity 排版还原 (Weight: 10%)

| Check Item 检查项 | Method 方法 |
|---|---|
| Font family loaded correctly | Inspect computed font-family |
| Heading sizes follow hierarchy | Measure h1 > h2 > h3 sizes |
| Body text size & line-height | Compare with spec typography tokens |
| Font weights match | Bold/semibold/medium usage per spec |
| Letter spacing | Verify tracking values |

#### A4. Component Fidelity 组件还原 (Weight: 15%)

| Check Item 检查项 | Method 方法 |
|---|---|
| Component types match spec | Each component is the specified type |
| Component props/variants correct | Card styles, button variants, etc. |
| Data display format correct | Number formatting, units, currency |
| Chart types match spec | Line/bar/area/donut as specified |
| Chart customization applied | Gradient fills, custom tooltips, rounded bars |

#### A5. Visual Atmosphere Fidelity 视觉氛围还原 (Weight: 20%)

| Check Item 检查项 | Method 方法 |
|---|---|
| Depth layers implemented | Check for ambient/texture/decoration layers |
| Background effects present | Gradients, blur, particles |
| Card/container style matches | Glass effect, border, shadow, opacity |
| Ambient layer is `position: fixed` | Scroll page — ambient should not scroll |
| Theme-specific atmosphere | Light vs dark ambient effects |

**Score criteria 评分标准**:
- 90-100: All depth layers present, atmosphere creates clear mood
- 70-89: Basic atmosphere implemented, some layers missing
- 50-69: Flat design with minimal atmosphere
- <50: No visual atmosphere, "template" appearance

#### A6. Interaction State Fidelity 交互状态还原 (Weight: 10%)

| Check Item 检查项 | Method 方法 |
|---|---|
| Hover states on all interactive elements | Mouse over each button, link, card |
| Active/pressed states | Click and hold |
| Focus states (keyboard navigation) | Tab through the page |
| Disabled state styling | If applicable |
| Loading/skeleton states | If applicable |
| Transition timing matches | Compare duration/easing with spec |

#### A7. Responsive Fidelity 响应式还原 (Weight: 5%)

| Check Item 检查项 | Method 方法 |
|---|---|
| Breakpoints match spec | Resize browser, check at each breakpoint |
| Layout reflows correctly | Columns stack, sidebar collapses |
| Charts adapt for mobile | Simplified or scrollable |
| Touch targets ≥ 44px | Inspect button/link sizes on mobile |

#### A8. Anti-AI Checklist 反 AI 清单 (Weight: 5%)

Check all 12 items from the design spec's Anti-AI list. Each "yes" = 1 point.

| # | Check Item 检查项 | Pass? |
|---|---|---|
| 1 | Uses real icons, not emoji | |
| 2 | Custom illustrations or themed visuals, not stock | |
| 3 | Unique color palette, not default framework colors | |
| 4 | Irregular/asymmetric layout elements | |
| 5 | Multi-layer depth (ambient + content + decoration) | |
| 6 | Custom hover/interaction micro-animations | |
| 7 | Themed placeholder strategy | |
| 8 | Gradient/texture atmosphere, not flat white/dark | |
| 9 | Consistent visual metaphor throughout | |
| 10 | Custom card/container styles, not default borders | |
| 11 | Section transitions (not abrupt cuts) | |
| 12 | Typography with personality (weight, tracking variety) | |

### Step 3: Calculate Overall Score 计算总分

```
Overall Score = 
  A1 (Layout)        × 0.15 +
  A2 (Color)          × 0.20 +
  A3 (Typography)     × 0.10 +
  A4 (Component)      × 0.15 +
  A5 (Visual Atmosphere) × 0.20 +
  A6 (Interaction)    × 0.10 +
  A7 (Responsive)     × 0.05 +
  A8 (Anti-AI)        × 0.05
```

| Score Range | Rating | Description |
|---|---|---|
| 90-100 | Excellent 优秀 | Near-pixel-perfect implementation |
| 75-89 | Good 良好 | High fidelity with minor deviations |
| 60-74 | Acceptable 合格 | Noticeable deviations but usable |
| <60 | Needs Work 需要改进 | Significant gaps between spec and implementation |

---

## Mode B: General Design Review 通用设计审查

When no design specification exists, evaluate against UED theory framework:

### B1. Usability Review — Krug's Three Laws (可用性审查)

| Check Item 检查项 | Source 来源 |
|---|---|
| Don't Make Me Think — Is navigation self-evident? | Krug |
| Can users accomplish their goal in minimal clicks? | Krug |
| Visual hierarchy guides the eye naturally? | Krug |
| Page passes the 5-second test? | Krug |

### B2. Cognitive Review — Norman's Six Principles (认知审查)

| Check Item 检查项 | Source 来源 |
|---|---|
| Affordances — Do interactive elements look clickable? | Norman |
| Signifiers — Are labels and icons clear? | Norman |
| Feedback — Do actions produce visible responses? | Norman |
| Constraints — Are errors prevented by design? | Norman |
| Mapping — Does layout match user's mental model? | Norman |
| Consistency — Are patterns used uniformly? | Norman |

### B3. Interaction Review — Cooper's Goals (交互审查)

| Check Item 检查项 | Source 来源 |
|---|---|
| Goal-directed — Does the design serve user goals? | Cooper |
| Polite — Does the interface respect user attention? | Cooper |
| Reduce excise — Are unnecessary steps eliminated? | Cooper |

### B4. Strategy Review — Garrett's Five Planes (策略审查)

| Check Item 检查项 | Plane 层面 |
|---|---|
| Clear business + user goals? | Strategy |
| Information organized logically? | Structure |
| Layout supports efficient scanning? | Skeleton |
| Visual design communicates brand? | Surface |

### B5. Visual Craft Review — Anti-AI Assessment (视觉工艺审查)

Use the Anti-AI checklist from Mode A (§A8) to evaluate visual craftsmanship.

→ Reference: [visual-craft.md](../../knowledge/design-practice/visual-craft.md) (Anti-AI Checklist)

---

## Review Report Template 审查报告模板

Output the review in this structured format:

```markdown
# Design Review Report 设计审查报告

**Project**: [project name]
**Date**: [date]
**Mode**: [A: Spec-vs-Implementation / B: General Review]
**Overall Score**: [0-100] ([Rating])

## Score Breakdown 分项评分

| Dimension 维度 | Score 得分 | Weight 权重 | Weighted 加权 |
|---|---|---|---|
| Layout 布局 | /100 | 15% | |
| Color 色彩 | /100 | 20% | |
| Typography 排版 | /100 | 10% | |
| Component 组件 | /100 | 15% | |
| Visual Atmosphere 视觉氛围 | /100 | 20% | |
| Interaction 交互 | /100 | 10% | |
| Responsive 响应式 | /100 | 5% | |
| Anti-AI 反 AI | /12 items | 5% | |
| **Total 总分** | | | **/100** |

## Critical Issues 必须修复 (🔴)

1. [Issue description + location + spec requirement + actual + fix]

## Warnings 建议修复 (🟡)

1. [Issue description + location + spec requirement + actual + fix]

## Suggestions 可以考虑 (🟢)

1. [Suggestion description + rationale + implementation hint]

## Positive Observations 优秀表现 (⭐)

1. [What was done well and why]
```

### Issue Format 问题格式

Each issue should include:

```
**[Dimension] Issue Title**
- Location: [file path or page area]
- Spec Requirement: [what the spec says]
- Actual Implementation: [what was actually built]
- Impact: [Critical / Warning / Suggestion]
- Fix: [specific code change recommendation]
```

---

## Integration with Design Decision Chain 与设计决策链的集成

This skill is the **Step 7: Implementation Verification** of the design decision chain:

```
Step 6: Design Delivery → Implementation (using design-to-code skill)
Step 7: Implementation Verification (using this design-review skill)
    │
    ├── If score ≥ 90: Ship ✓
    ├── If score 75-89: Fix critical issues, then ship
    └── If score < 75: Major revision needed
```

→ Reference: [design-decision-chain/SKILL.md](../design-decision-chain/SKILL.md) Step 7

---

*Skill: design-review*
*Author: zhi.qu*
*Date: 2026-02-18*
