---
name: design-reference
description: Design reference and inspiration skill with three modes. Use when doing UI/UX design tasks that need design system guidance, competitive analysis, visual inspiration, or design pattern references. Activates for design system lookups, design pattern searches, inspiration browsing, or studying design best practices.
---

# Design Reference Skill

Provides three modes for accessing design knowledge during UX/UI work. Choose the mode that matches your source and goal.

## Mode 1: Study (知识沉淀)

**Best for**: Design systems with structured documentation (Apple HIG, Material Design, Ant Design, Arco Design)

**When to use**: Building lasting knowledge from well-documented design systems.

### Workflow

1. Identify the design system and specific topic area (e.g., "Ant Design 5 navigation patterns")
2. Use WebSearch to find the official documentation pages
3. Use WebFetch to read the documentation thoroughly
4. Synthesize into a structured knowledge file under `knowledge/design-systems/`
5. Update `knowledge/design-systems/index.md`

### Knowledge File Structure

```markdown
# [Design System Name]

> **Publisher**: [Company]
> **Version**: [Version]
> **URL**: [Official docs URL]
> **Study Date**: [YYYY-MM-DD]

## Design Philosophy
[Core values and principles]

## Design Tokens
### Color System
### Typography System
### Spacing System
### Shadow & Elevation
### Border Radius

## Layout System
[Grid, responsive breakpoints, spacing rules]

## Core Component Patterns
[Key components with usage guidelines and best practices]

## Navigation Patterns
[Navigation models, patterns, and guidelines]

## Interaction Patterns
[Feedback, transitions, gestures, states]

## Platform-Specific Guidelines
[Platform considerations if applicable]

## Accessibility Guidelines
[A11y requirements and recommendations]

## Cross-Reference
[Comparison with other design systems]
```

## Mode 2: Search (搜索参考)

**Best for**: Product design analysis (Apple, Stripe, Linear, Notion, Vercel, Airbnb) and specific design pattern lookups.

**When to use**: Working on a specific design task and need targeted references or competitive analysis.

### Workflow

1. Identify the design question or pattern needed
2. Construct targeted search queries:
   - Product analysis: `"[Product] design analysis [specific aspect]"`
   - Design pattern: `"[pattern name] best practices UX design"`
   - Competitive: `"[product type] UX design comparison"`
3. Use WebSearch to find relevant articles, case studies, and analysis
4. Synthesize findings into actionable recommendations
5. Optionally, save valuable findings to `knowledge/design-systems/` for future reference

### Search Query Templates

| Goal | Query Pattern |
|------|--------------|
| Product analysis | `"[Product] UI UX design analysis case study"` |
| Specific pattern | `"[pattern] design best practices examples 2025"` |
| Component design | `"[component] design system guidelines comparison"` |
| Mobile patterns | `"mobile [pattern] UX design iOS Android"` |
| B-end patterns | `"enterprise dashboard [pattern] design"` |
| Design trend | `"UI design trends [year] [domain]"` |

### Product Reference Catalog

| Product | Key Learning Areas |
|---------|-------------------|
| Apple Website | Whitespace mastery, typography, motion rhythm |
| Stripe | Tech-feel color, gradients, data display |
| Linear | SaaS benchmark, dark mode, minimal interaction |
| Notion | Content-centric typography, flexible layout |
| Vercel | Developer tools UI, monochrome sophistication |
| Airbnb | Search experience, card design, image layout |

## Mode 3: Browse (实时浏览)

**Best for**: Visual inspiration platforms (Dribbble, Mobbin, Godly.website, Refero.design) during active design work.

**When to use**: Need real-time visual references for a specific design task in progress.

### Workflow

1. Identify the design task and what kind of inspiration is needed
2. Use browser tools to navigate to the appropriate platform
3. Search within the platform for relevant examples
4. Take screenshots of relevant designs for reference
5. Provide analysis of what makes the referenced designs effective

### Platform Guide

| Platform | URL | Best For | Search Tips |
|----------|-----|----------|-------------|
| Dribbble | dribbble.com | Visual polish, UI concepts | Filter by "Product Design"; ignore unrealistic shots |
| Mobbin | mobbin.com | Real app patterns, categorized by flow | Search by flow type (onboarding, checkout, settings) |
| Godly.website | godly.website | Web design inspiration | Browse by category (landing, portfolio, SaaS) |
| Refero.design | refero.design | Real product screenshots | Search by product or pattern type |

### Important Notes

- Distinguish between "concept shots" (飞机稿) and "production designs" (落地设计) on Dribbble
- Prioritize patterns from established products over speculative designs
- When browsing, articulate WHY a design works, not just WHAT it looks like
- Connect visual observations back to theoretical principles (Norman, Krug, Cooper, Garrett)

## Choosing the Right Mode

```
Need lasting knowledge about a design system?  → Study mode
Need quick reference for a specific pattern?   → Search mode
Need visual inspiration during active design?  → Browse mode
```

## Additional Resources

- For the platform catalog and URLs, see [platforms.md](platforms.md)
- For book-based theory, see `knowledge/books/`
- For design system knowledge, see `knowledge/design-systems/`
