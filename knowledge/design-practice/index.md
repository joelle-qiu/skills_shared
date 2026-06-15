# Design Practice Knowledge Base Index

> Last updated: 2026-02-18
> Total files: 8
> Total lines: ~7,275

## Decision Chain Flow

The six knowledge files map directly to the UED design decision chain, covering the practical "how-to" steps that bridge theory and implementation:

```
User Goal (用户目标)                      ← covered by books (Cooper, Garrett)
    │
Information Architecture (信息架构)       ← covered by books (Garrett Structure Plane)
    │
    ├── Layout Patterns (布局设计)        ← layout-patterns.md
    │
    ├── Component Selection (组件选择)    ← component-selection.md
    │   └── Data Visualization (数据可视化) ← data-visualization.md  [Step 3b: 图表选型]
    │
    ├── Color System (色彩系统)           ← color-system.md
    │   └── Design Tokens (设计令牌)      ← design-tokens.md       [Step 4a: Token 架构]
    │
    ├── Icon System (图标系统)            ← icon-system.md
    │
    ├── Visual Craft (视觉工艺) ⭐        ← visual-craft.md    [Step 4.5: 视觉氛围]
    │
    └── Detail Refinement (细节打磨)      ← detail-refinement.md
            │
        Design Delivery (设计交付)        ← covered by agent workflow
```

## Files Catalog

| File | Decision Chain Step | Lines | Core Content |
|------|-------------------|-------|-------------|
| [layout-patterns.md](layout-patterns.md) | Step 3a: Layout Design | 1,018 | Visual scanning patterns (F/Z/Gutenberg), grid systems (12/24-col), 8 page archetypes, responsive breakpoints, Gestalt principles |
| [component-selection.md](component-selection.md) | Step 3b: Component Selection | 908 | Master decision tree (input/display/action/nav/feedback), selection principles (cognitive load, data scale, frequency), anti-patterns |
| [color-system.md](color-system.md) | Step 4a: Color System | 796 | 6-step palette construction, 60-30-10 rule, semantic color assignment, WCAG contrast, dark mode strategy, color tokens |
| [icon-system.md](icon-system.md) | Step 4b: Icon System | 871 | Need decision tree, style selection (line/fill/duotone), sizing grid, visual consistency rules, semantic accuracy, library comparison |
| [visual-craft.md](visual-craft.md) | Step 4.5: Visual Atmosphere ⭐ | 1,175 | Visual atmosphere definition, 5-layer depth model, 10 CSS atmosphere techniques, 12-theme visual mapping, placeholder strategies, card/container craft, section transitions, anti-AI checklist, 6 atmosphere recipes |
| [data-visualization.md](data-visualization.md) | Step 3b: Data Visualization | 900 | Chart type decision tree (trend/comparison/composition/distribution/geographic), dashboard layout patterns (F-pattern, KPI-first), chart color system (sequential/diverging/categorical), visual craft (gradient/tooltip/grid), interaction patterns, responsive strategy, anti-patterns |
| [design-tokens.md](design-tokens.md) | Step 4a: Design Tokens | 800 | Three-tier token architecture (primitive/semantic/component), theme switching (data-theme + color-scheme), Tailwind CSS v4 @theme integration, multi-brand strategy, token naming convention (CTI/Primer), migration guide, W3C DTCG standard |
| [detail-refinement.md](detail-refinement.md) | Step 5: Detail Refinement | 806 | Spacing system (4/8px), motion design (duration/easing), 11 interaction states, typography refinement, shadow hierarchy, accessibility |

## Cross-Reference: Practice ↔ Theory

| Practice File | Norman (Cognitive) | Krug (Usability) | Cooper (Interaction) | Garrett (UX Strategy) |
|--------------|-------------------|------------------|---------------------|----------------------|
| Layout | Mapping, Conceptual Models | Billboard Design, Scanning | Application Posture | Skeleton Plane |
| Component | Affordances, Signifiers | Don't Make Me Think | Goal-Directed Design | Structure Plane |
| Data Visualization | Conceptual Models (mental model of data) | Don't Make Me Think (5-second test) | Goal-Directed Design (action-oriented dashboards) | Skeleton Plane (information design) |
| Color | Feedback (color as signal) | Convention over Innovation | Polite Software | Surface Plane |
| Design Tokens | Consistency (systematic constraints) | Convention over Innovation (reusable patterns) | Reduce Excise (efficient theming) | Structure Plane (design architecture) |
| Icon | Signifiers, Constraints | Self-Evidence | Reduce Excise | Surface Plane |
| Visual Craft | Aesthetic-Usability Effect | Reservoir of Goodwill (visual trust) | Polite Software (emotional quality) | Surface Plane (sensory design) |
| Detail | Feedback, Error Prevention | Reservoir of Goodwill | Rich Feedback | Surface Plane |

## Cross-Reference: Practice ↔ Design Systems

| Practice File | Apple HIG | Material Design 3 | Ant Design 5 | Arco Design |
|--------------|-----------|-------------------|--------------|-------------|
| Layout | Auto Layout, Size Classes | Responsive columns, Canonical layouts | 24-col Grid, ProLayout | 24-col Grid, Arco Pro |
| Component | UIKit/SwiftUI native | ~30 core components | 60+ components | 67+ components |
| Data Visualization | Charts framework, SF Symbols data | Material Charts | Ant Design Charts, G2 | Arco Charts |
| Color | Semantic colors, P3 gamut | Dynamic Color, HCT | 10-step algorithm, Daybreak Blue | 14 preset palettes |
| Design Tokens | Design tokens, Platform adaptations | Material Theme Builder, M3 tokens | Ant Design tokens, ConfigProvider | Arco Design tokens, GlobalStyle |
| Icon | SF Symbols | Material Symbols | Ant Design Icons | IconBox |
| Visual Craft | Vibrancy, Materials, Depth | Elevation, Tonal surfaces, Motion | Layer system, Shadow tokens | Shadow, Gradient presets |
| Detail | Dynamic Type, Haptics | Motion system, States | Motion tokens, Spacing | Spacing system, Transitions |

## Usage Guide

### When designing a new page
Read files in decision chain order: layout → component → color → icon → **visual craft** → detail

### When solving a specific problem
Read only the relevant file:
- "Which component should I use?" → `component-selection.md`
- "Which chart type should I use?" → `data-visualization.md` §2
- "How to design a dashboard?" → `data-visualization.md` §3
- "How to build a color palette?" → `color-system.md`
- "How to set up design tokens?" → `design-tokens.md`
- "How to implement theme switching?" → `design-tokens.md` §4
- "What icon style fits?" → `icon-system.md`
- "How to organize the page?" → `layout-patterns.md`
- "How to define visual atmosphere?" → `visual-craft.md` ⭐
- "How to make the design look beautiful?" → `visual-craft.md` ⭐
- "How to avoid AI-looking designs?" → `visual-craft.md` (Anti-AI Checklist)
- "How to polish the details?" → `detail-refinement.md`

### When reviewing a design
Use each file's checklist section as a review tool, walking through all 6 areas systematically.
