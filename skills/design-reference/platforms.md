# Design Reference Platforms Catalog

## Design Systems (Study Mode Targets)

| System | Publisher | Version | Docs URL | Focus |
|--------|-----------|---------|----------|-------|
| Apple Human Interface Guidelines | Apple | 2024+ | developer.apple.com/design/human-interface-guidelines | iOS/macOS/watchOS/visionOS interaction paradigms, the gold standard |
| Material Design 3 | Google | M3 | m3.material.io | Cross-platform design language, dynamic color, design tokens |
| Ant Design 5 | Ant Group | v5 | ant.design | Enterprise B-end design system, comprehensive component library |
| Arco Design | ByteDance | v2 | arco.design | Enterprise design system, clean aesthetic, rich components |

## Product References (Search Mode Targets)

| Product | URL | Key Design Qualities |
|---------|-----|---------------------|
| Apple Website | apple.com | Extreme whitespace, cinematic typography, scroll-driven animation |
| Stripe | stripe.com | Gradient artistry, data visualization, developer-friendly aesthetics |
| Linear | linear.app | SaaS design benchmark, dark mode excellence, keyboard-first interaction |
| Notion | notion.so | Content-centric design, flexible block-based layout, subtle interactions |
| Vercel | vercel.com | Monochrome sophistication, developer tools elegance, performance-focused UI |
| Airbnb | airbnb.com | Search UX excellence, card-based design, photography integration |

## Inspiration Platforms (Browse Mode Targets)

| Platform | URL | Content Type | Caveats |
|----------|-----|-------------|---------|
| Dribbble | dribbble.com | Designer portfolios, concept shots, UI explorations | Many are unrealistic "飞机稿"; filter for "Product Design" tag |
| Mobbin | mobbin.com | Real app screenshots, categorized by flow and pattern | Most reliable for real-world patterns; free tier has limits |
| Godly.website | godly.website | Curated web design showcase | Focus on visual polish; may not reflect UX best practices |
| Refero.design | refero.design | Real product design screenshots and flows | Good for studying actual product decisions |
| Detail.design | detail.design | Curated micro-interactions, motion, craft details | Excellent for 细节打磨 (detail refinement); pairs with design-practice/detail-refinement.md |
| Variant.ai | variant.com | AI-generated UI design variations, scroll to explore | Prompt→design, export HTML/React; good for rapid design direction exploration; Pro $20/mo |
| 21st.dev | 21st.dev | Community UI components (Hero, CTA, Cards, AI Chat, etc.) | YC-backed; modern React/Tailwind components; good for marketing blocks and UI patterns |

## Component Libraries — Persistent Learning (持久学习)

Libraries with deep knowledge files. Reference the knowledge files for design tokens, component APIs, theming systems, and best practices.

| Library | URL | Knowledge File | Best For |
|---------|-----|---------------|----------|
| shadcn/ui | ui.shadcn.com | `knowledge/component-libs/shadcn-ui.md` | Modern React apps, copy-paste with full ownership, massive ecosystem |
| Radix Themes | radix-ui.com/themes | `knowledge/component-libs/radix-themes.md` | Accessible React apps, vanilla CSS theming, shadcn foundation |
| NextUI / HeroUI | heroui.com | `knowledge/component-libs/nextui.md` | Beautiful defaults, full design system, multi-framework support |
| Tremor | tremor.so | `knowledge/component-libs/tremor.md` | Dashboards, charts, analytics, data visualization |
| DaisyUI | daisyui.com | `knowledge/component-libs/daisyui.md` | Framework-agnostic Tailwind plugin, 35 themes, semantic CSS classes |

## Component Libraries — Real-time Lookup (实时查阅)

Copy-paste component collections. Search documentation in real-time when specific components or effects are needed.

| Library | URL | Type | Best For |
|---------|-----|------|----------|
| Aceternity UI | ui.aceternity.com | Animation components (Tailwind + Framer Motion) | Landing pages, hero sections, scroll animations, marketing sites |
| Magic UI | magicui.design | Animated components for design engineers | Landing pages, portfolios, animated UI elements |
| Origin UI | originui.com | Base UI component system (449 particles) | Production apps, comprehensive component needs |
| ui.ibelick | ui.ibelick.com | Dark mode–first visual effects (~20 components) | Gradient/glow/shine effects, dark mode aesthetics |
| Cult UI | cult-ui.com | Shadcn-based animated extensions (58+ components) | AI agent UIs, animated interactions, Framer Motion effects |
| HyperUI | hyperui.dev | Pure HTML + Tailwind snippets (400+ variants) | Quick marketing pages, framework-agnostic templates |
| UIverse | uiverse.io | Community UI collection (7191+ elements) | Creative variety, inspiration, experimental styles, prototyping |
| Float UI | floatui.com | Tailwind + Radix components + templates (100+) | Startup landing pages, marketing sites, accessible templates |

### Real-time Lookup Usage
1. Use **WebSearch** with library name + component type (e.g., "Aceternity UI hero section")
2. Use **WebFetch** on library docs URL for specific component code
3. Use **Context7** if the library is supported for structured API lookups
4. Copy-paste the component code and adapt to project conventions

## Icon Libraries — Persistent Learning (持久学习)

Icon libraries with deep customization systems. Reference knowledge files for weight systems, design guidelines, and usage patterns.

| Library | URL | Knowledge File | Best For |
|---------|-----|---------------|----------|
| Lucide Icons | lucide.dev | `knowledge/icon-libs/lucide-icons.md` | shadcn/ui default, configurable stroke, 1685 icons, modern React standard |
| Phosphor Icons | phosphoricons.com | `knowledge/icon-libs/phosphor-icons.md` | 6 weight system (Thin→Duotone), 9072 icons, most versatile |
| Material Symbols | fonts.google.com/icons | `knowledge/icon-libs/material-symbols.md` | Variable font (4 axes), MD3 integration, 2500+ icons |

## Icon Libraries — Real-time Lookup (实时查阅)

Search icon names and browse catalogs in real-time when needed.

| Library | URL | Icons | Best For |
|---------|-----|-------|----------|
| Heroicons | heroicons.com | 300 | Tailwind Labs official, curated, outline + solid |
| Radix Icons | icons.radix-ui.com | 300 | Radix UI companion, 15×15 small grid, minimal |
| Tabler Icons | tabler.io/icons | 5,984 | Largest free set, outline + filled, shadcn-compatible |
| Iconoir | iconoir.com | 1,671 | Clean outline style, React/Vue/Flutter/Swift |
| Untitled UI Icons | untitledui.com | 1,100+ | Figma-native, 4 styles (line/duocolor/duotone/solid) |
| Remix Icon | remixicon.com | 3,200+ | Line + fill pairs, popular in Asia, Apache 2.0 |
| Feather Icons | feathericons.com | 286 | Lucide predecessor, legacy projects only |

### Icon Lookup Usage
1. Use **WebSearch** with icon library name + icon concept (e.g., "Tabler Icons shopping cart")
2. Browse icon catalogs directly: most libraries have searchable websites
3. For Heroicons and Radix Icons: small sets, can browse the full catalog quickly

## Design Communities & Resources

| Resource | URL | Value |
|----------|-----|-------|
| ZCOOL (站酷) | zcool.com.cn | Chinese design community, local design trends |
| UI China | ui.cn | Chinese UI design community |
| Tencent ISUX | isux.tencent.com | Tencent design team blog |
| Alibaba UED | alibaba.design | Alibaba design insights |
| Baidu MEUX | meux.baidu.com | Baidu design team blog |

## Usage Guidelines

### For Study Mode
1. Start with the official documentation site
2. Focus on: design philosophy, tokens, layout, components, patterns, accessibility
3. Target output: 500-800 line knowledge file per design system

### For Search Mode
1. Combine product name + specific design aspect
2. Look for case studies, teardowns, and design analysis articles
3. Prioritize articles from established design publications (Smashing Magazine, UX Collective, Nielsen Norman Group)

### For Browse Mode
1. Have a specific design question before browsing
2. Use platform search/filter to narrow results
3. Screenshot relevant examples
4. Analyze: what principle makes this design effective?
