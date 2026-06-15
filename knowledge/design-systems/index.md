# Design Systems Knowledge Base Index

> Last updated: 2026-02-18
> Total systems: 4

## Systems Overview

| System | Publisher | Focus | File | Lines |
|--------|-----------|-------|------|-------|
| Apple HIG | Apple | Multi-platform (iOS/macOS/visionOS), consumer UX gold standard | [apple-hig.md](apple-hig.md) | 800 |
| Material Design 3 | Google | Cross-platform, personalization, dynamic color | [material-design-3.md](material-design-3.md) | 723 |
| Ant Design 5 | Ant Group (Alibaba) | Enterprise B-end, data-intensive, Chinese ecosystem leader | [ant-design-5.md](ant-design-5.md) | 797 |
| Arco Design | ByteDance | Enterprise B-end, pragmatic, strong toolchain | [arco-design.md](arco-design.md) | 817 |

## Cross-Reference Comparison

### Design Philosophy

| Dimension | Apple HIG | Material Design 3 | Ant Design 5 | Arco Design |
|-----------|-----------|-------------------|--------------|-------------|
| Core Values | Clarity, Deference, Depth, Consistency | Personal, Adaptive, Expressive | Natural, Certain, Meaningful, Growing | A(Art)·R(Real)·C(Comprehensive)·O(Open) |
| Philosophy | Technology serves people | User authenticity + personalization | Joyful enterprise work | Pragmatic Romanticism (务实浪漫主义) |
| Target | Consumer apps, all Apple platforms | Cross-platform apps | Enterprise B-end applications | Enterprise B-end applications |
| Stance | Prescriptive, platform-specific | Flexible, adaptive | Systematic, comprehensive | Lightweight, customizable |

### Color System

| Aspect | Apple HIG | Material Design 3 | Ant Design 5 | Arco Design |
|--------|-----------|-------------------|--------------|-------------|
| Approach | Semantic color roles | Dynamic color from wallpaper | Algorithmic 10-step palette | 14 preset + algorithmic palette |
| Brand Color | System blue + customizable tint | Key color → 5 key colors scheme | Daybreak Blue (#1677FF) | Arco Blue (#165DFF) |
| Dark Mode | Semantic colors auto-adapt | Tonal elevation + scheme switch | Token-level inversion | Token-level switch |
| Neutral Palette | Gray semantic tokens | Neutral + Neutral Variant | 13-step gray scale | 10-step gray scale |
| Color Science | Display P3 wide gamut | HCT (Hue-Chroma-Tone) color space | HSB-based generation | HSV/HSL-based generation |

### Typography

| Aspect | Apple HIG | Material Design 3 | Ant Design 5 | Arco Design |
|--------|-----------|-------------------|--------------|-------------|
| System Font | SF Pro (Latin), PingFang (CJK) | Roboto (default) | -apple-system, PingFang, Hiragino | -apple-system, PingFang, Noto Sans |
| Base Size | 17pt (iOS body) | 14sp (body medium) | 14px (body) | 14px (body) |
| Scale System | Dynamic Type (11 sizes) | 5 roles × 3 sizes = 15 styles | 6 levels (12-38px) | 5 levels (12-20px) |
| Line Height | ~1.3× at title, ~1.5× at body | Role-specific | Fixed offsets (font size + 8px) | Fixed multiplier (~1.5×) |

### Spacing & Layout

| Aspect | Apple HIG | Material Design 3 | Ant Design 5 | Arco Design |
|--------|-----------|-------------------|--------------|-------------|
| Grid | Auto Layout, flexible | 12-column responsive | 24-column Grid (Flex) | 24-column Grid (Flex) |
| Base Unit | 8pt | 4dp (but 8dp common) | 8px | 4px |
| Breakpoints | Compact/Regular size classes | 5 window size classes | 6 breakpoints (xs→xxl) | 6 breakpoints (xs→xxl) |
| Touch Target | 44×44pt minimum | 48×48dp minimum | 32px minimum height | 32px minimum height |

### Component Ecosystem

| Category | Apple HIG | Material Design 3 | Ant Design 5 | Arco Design |
|----------|-----------|-------------------|--------------|-------------|
| Total Components | Platform-native (UIKit/SwiftUI) | ~30 core components | 60+ components | 67+ components |
| Navigation | Tab Bar, Sidebar, Nav Bar | Bottom Nav, Rail, Drawer, Tabs | Menu, Breadcrumb, Steps, Tabs | Menu, Breadcrumb, Steps, Tabs |
| Data Entry | Text Field, Picker, Toggle | Text Field, Select, Switch | Form, Input, Select, DatePicker, Upload | Form, Input, Select, DatePicker, Upload |
| Feedback | Alert, Action Sheet, Toast | Snackbar, Dialog, Progress | Message, Modal, Notification, Drawer | Message, Modal, Notification, Drawer |
| Data Display | Table View, Collection View | Cards, Lists | Table, Card, List, Descriptions | Table, Card, List, Descriptions |
| Implementation | SwiftUI / UIKit (native) | Web / Flutter / Compose | React (official) / Vue / Angular | React / Vue 3 |

### Unique Strengths

| System | Unique Strength | Why It Matters |
|--------|----------------|---------------|
| Apple HIG | Platform-native deep integration, spatial computing (visionOS) | If targeting Apple ecosystem, HIG compliance is mandatory |
| Material Design 3 | Dynamic Color + Material You personalization | Best for cross-platform Android-first apps, user self-expression |
| Ant Design 5 | CSS-in-JS token system, ProComponents for enterprise | Strongest ecosystem for complex B-end React apps in Chinese market |
| Arco Design | Design Lab visual theme editor, Material Market, Arco Pro templates | Best developer experience for rapid enterprise app scaffolding |

## Selection Guide (选择指南)

```
Building for Apple platforms?      → Apple HIG (mandatory)
Building cross-platform Android?   → Material Design 3
Building Chinese enterprise B-end? → Ant Design 5 or Arco Design
Need quick enterprise scaffold?    → Arco Design (Arco Pro)
Need largest component ecosystem?  → Ant Design 5
Need dynamic personalization?      → Material Design 3
Need spatial/AR computing?         → Apple HIG (visionOS)
```

### Ant Design 5 vs Arco Design Decision Matrix

| Factor | Ant Design 5 | Arco Design | Winner |
|--------|-------------|-------------|--------|
| Community size | Massive (90k+ GitHub stars) | Growing (5.5k+ stars) | Ant Design |
| Component count | 60+ | 67+ | Arco Design |
| Theme customization | Design Token system (CSS-in-JS) | Design Lab (visual editor) | Arco Design |
| Enterprise templates | Ant Design Pro | Arco Pro (more architectures) | Arco Design |
| Documentation quality | Excellent, bilingual | Good, improving | Ant Design |
| Vue support | ant-design-vue (community) | Official Vue 3 support | Arco Design |
| Ecosystem maturity | Very mature, 6+ years | Maturing, 4+ years | Ant Design |

## Connections to Design Theory

| Theory Book | Apple HIG Alignment | M3 Alignment | Ant Design Alignment | Arco Alignment |
|-------------|--------------------|--------------|--------------------|---------------|
| Norman (Affordance) | Signifiers in controls, haptic feedback | States system, elevation for affordance | Component states, clear interaction cues | Component states, hover effects |
| Norman (Conceptual Models) | Consistent platform metaphors | Material metaphor (paper, ink) | Enterprise workflow mental models | Progressive disclosure |
| Krug (Don't Make Me Think) | Clarity principle, intuitive navigation | Consistent patterns, clear hierarchy | Certainty value, predictable behaviors | Clean design, reduced cognitive load |
| Cooper (Goal-Directed) | Task-focused design, accessibility | Adaptive layouts per use case | Enterprise efficiency, workflow design | Pro templates for goal flows |
| Garrett (Five Planes) | Full-stack guidelines (strategy→surface) | Token→component→pattern layers | Design values→tokens→components→patterns | Philosophy→tokens→components→Pro |

## Study Progress

- [x] Apple Human Interface Guidelines — 2026-02-18
- [x] Material Design 3 — 2026-02-18
- [x] Ant Design 5 — 2026-02-18
- [x] Arco Design — 2026-02-18
