# Apple Human Interface Guidelines (HIG)

> **Publisher**: Apple
> **URL**: developer.apple.com/design/human-interface-guidelines
> **Platforms**: iOS, iPadOS, macOS, watchOS, tvOS, visionOS
> **Study Date**: 2026-02-18
> **History**: Originating in 1977 with the Apple II, the HIG is the longest-running design guideline system in computing history

---

## Design Philosophy (设计哲学)

Apple's Human Interface Guidelines represent nearly five decades of refined thinking about human-computer interaction. The guidelines embody a coherent worldview: **technology should serve people** (技术应服务于人). The HIG prioritizes content over chrome, clarity over complexity, and human needs over technological capabilities.

### The Four Core Principles (四大核心原则)

**1. Clarity (清晰)**
每个界面元素都应该立即可被理解。文本必须在所有尺寸下清晰可读，图标应精确且易于识别，装饰不应掩盖功能。用户应该无需说明即可理解在任何界面上可以做什么。
- Text must be legible at all sizes
- Icons should be precise and recognizable
- Ornamentation should never obscure functionality
- Users should comprehend actions without instructions

**2. Deference (顺从/内容优先)**
界面应退居幕后，让内容成为焦点。Chrome 和控件应支持而非与内容竞争。流畅的动效、微妙的渐变和克制的视觉风格帮助界面元素隐退，让内容主导注意力。
- Interface should step back and let content take center stage
- Controls support rather than compete with content
- Fluid motion and restrained styling help UI recede
- Best apps are those where the interface essentially disappears

**3. Depth (深度/层次感)**
视觉层次和真实感的动效传达层级和空间关系。半透明提示表面下的内容，视差和缩放创造活力和三维感。这些线索帮助用户理解他们在应用结构中的位置。
- Visual layers and realistic motion convey hierarchy
- Translucency hints at content beneath surfaces
- Parallax and scaling create vitality and dimensionality
- Modal sheets sliding from bottom communicate overlay status

**4. Consistency (一致性)**
应用应尽可能利用熟悉的模式和系统组件。当用户遇到标准控件以预期方式运行时，他们可以专注于应用的独特价值，而非学习新的交互范式。
- Leverage familiar patterns and system components
- Standard controls behaving in expected ways reduce cognitive load
- Consistency extends to terminology, visual styling, and gestures
- Users spend more time with the OS than any single app — leverage existing knowledge

### Broader Design Purpose (更广泛的设计目的)

Apple's design serves fundamental human needs (设计服务于人类基本需求):
- **Safety & Predictability** (安全与可预测性): Interfaces should feel stable, solid, trustworthy
- **Knowledge & Meaning** (知识与意义): Help people make informed choices
- **Achievement of Goals** (目标达成): Enable efficient task completion
- **Beauty & Joy** (美感与愉悦): Create experiences that delight

> "The goal is not to create a beautiful app, but to positively affect the lives of people using it." — Apple WWDC

---

## Foundations (基础)

### Accessibility (无障碍)

无障碍不是可选的增强功能，而是专业应用的基本要求。大约七分之一的人有残疾，为残疾人设计实际上惠及所有人。

**Core Accessibility Requirements (核心无障碍要求):**

| Requirement | Specification | Notes |
|---|---|---|
| Touch Targets (触摸目标) | Minimum 44×44 points | Research shows 25%+ tap errors with smaller targets |
| Color Contrast (颜色对比) | 4.5:1 normal text, 3:1 large text | Based on WCAG guidelines |
| Dynamic Type (动态字体) | Support all user text size settings | Layouts must adapt without truncation |
| Motion Sensitivity (动效敏感) | Respect Reduce Motion setting | Replace sliding transitions with crossfades |
| VoiceOver | Meaningful labels for all interactive elements | Describe purpose, not appearance |

**VoiceOver Support (屏幕朗读支持):**
- 每个交互元素必须有有意义的无障碍标签
- 标签应描述元素的目的而非视觉外观——用"提交订单"而非"蓝色按钮"
- Accessibility hints provide additional behavioral context
- Traits communicate element types (button, link, header) affecting navigation
- Test with VoiceOver enabled to ensure logical reading order

**Color Independence (颜色独立性):**
- 色盲影响约 8% 的男性和 0.5% 的女性
- Information conveyed through color must have alternative indicators (icons, patterns, labels)
- Status indicators and validation states require color-independent design

**Inclusive Design Principles (包容性设计原则):**
- Support multiple senses — provide alternatives beyond a single modality
- Provide customization — allow users to adapt the app to their needs
- Adopt Accessibility APIs — ensure compatibility with assistive technologies
- Consider disability alongside language, culture, and ethnicity

### Color (色彩)

Apple 的色彩系统基于语义色彩（semantic colors），而非硬编码的 RGB 值。语义色彩描述颜色的"目的"，系统自动为浅色和深色模式选择合适的色调。

**Semantic Color System (语义色彩系统):**

| Semantic Color | Light Mode | Dark Mode | Purpose |
|---|---|---|---|
| `systemBlue` | RGB(0,122,255) | RGB(10,132,255) | Primary actions, links |
| `label` | Near black | Near white | Primary text |
| `secondaryLabel` | Dark gray | Light gray | Secondary text |
| `systemBackground` | White | Near black | Primary background |
| `secondarySystemBackground` | Light gray | Dark gray | Grouped content background |

**Best Practices (最佳实践):**
- Use semantic colors (`UIColor.label`, `.systemBackground`) for automatic adaptation
- Replace fixed colors (`.red`, `.blue`) with system variants (`.systemRed`, `.systemBlue`)
- Ensure ample contrast between text and background
- System colors automatically adjust for light/dark/high-contrast modes
- Test colors across all appearance modes and accessibility settings
- Provide both light and dark color variants for custom colors

### Dark Mode (深色模式)

深色模式不是简单的颜色反转，而是经过精心设计的外观模式，使用更暗的色彩调色板适用于所有风格的界面。

**Key Principles (关键原则):**
- Use semantic colors that automatically adapt to appearance mode
- Dark backgrounds with lighter foreground elements
- Maintain visual hierarchy through relative luminance differences
- Layered backgrounds use progressively lighter shades to indicate elevation
- Use `UIColor.secondarySystemBackground` to prevent layered views from appearing merged
- Test all custom images, icons, and colors in dark mode

**Implementation Notes (实现注意事项):**
- System materials and vibrancy effects automatically adapt
- Custom colors require explicit dark mode variants through asset catalogs
- SF Symbols automatically adjust their appearance
- Avoid pure black (#000000); use system dark backgrounds for softer appearance

### Icons (图标)

**App Icon Design (应用图标设计):**
- 简洁至上——图标在多种尺寸下显示，过多细节在小尺寸下变得不清晰
- Use simple shapes, limited color palettes (2-3 colors)
- Avoid text that becomes unreadable when scaled
- Convey meaning through a single strong visual concept
- Fill available space appropriately — not cramped, not floating

**Icon Size Requirements (图标尺寸要求):**

| Platform | Size (Points) | Pixels (@3x) | Usage |
|---|---|---|---|
| iPhone Home Screen | 60×60 | 180×180 | Main app icon |
| iPad Pro Home Screen | 83.5×83.5 | 167×167 | Main app icon |
| App Store | 1024×1024 | 1024×1024 | Store listing |
| Spotlight Search | 40×40 | 120×120 | Search results |
| Notifications | 20×20 | 60×60 | Alert icons |

**Appearance Variants (外观变体):**
- Icons now require light, dark, and tinted versions for customized home screens
- Dark variant: subtle adjustments for visibility on dark backgrounds
- Tinted variant: adapts to user-chosen accent color
- Test against various wallpapers and appearance settings

**Liquid Glass Icons (液态玻璃图标):**
- iOS 26 introduces layered icon system with Liquid Glass material (dynamic highlights, blur, translucency)
- Created using Apple's Icon Composer tool integrated with Xcode

### Images (图像)

- 为所有有意义的图像提供替代文本
- Support @1x, @2x, @3x resolutions for Retina displays
- Use PDF vector assets when possible for resolution independence
- Provide dark mode variants for images with transparent backgrounds
- Optimize image file sizes for performance without sacrificing quality
- Consider wide color gamut (P3) for richer color reproduction

### Layout (布局)

布局原则确保内容以清晰、有组织且视觉平衡的方式呈现。

**Core Layout Principles (核心布局原则):**
- Maintain focus on current content during context changes
- Primary content should be clear at default size without horizontal scrolling
- Use visual weight and balance to denote importance
- Use alignment to ease scanning and communicate hierarchy
- Support both portrait and landscape orientations when possible
- Increase line height or letter spacing to prevent text overlap

**Safe Areas (安全区域):**
- Respect safe area insets on all devices (notch, Dynamic Island, home indicator)
- Content should never be obscured by system UI elements
- Ignoring safe areas on notched devices is a common rejection reason

**Spacing Standards (间距标准):**
- Minimum 44pt × 44pt tappable areas for all interactive elements
- Proper spacing between touch targets prevents accidental activation
- Standard margin of 16pt from screen edges (20pt on iPad)
- Use 8pt grid system for consistent spacing

**Adaptive Layout (自适应布局):**
- Design layouts that accommodate Dynamic Type scaling
- Text should wrap, containers expand, and information reorganize as needed
- Use Auto Layout / flexible layout systems for multi-device support
- Test at smallest and largest accessibility text sizes

### Materials (材质)

Materials 是创建模糊和半透明效果的视觉元素，在前景和背景层之间建立视觉分离。

**System Materials (系统材质):**
- Ultra Thin → Thin → Regular → Thick → Chrome
- Thinner materials allow more background visibility (contextual)
- Thicker materials create more contrast (foreground legibility)

**Vibrancy (鲜明度):**
- Dynamically pulls color from background into foreground content
- Four levels: primary, secondary, tertiary, divider
- Primary vibrancy typically used for text over blur effects
- Ensures text maintains proper contrast against blurred backgrounds

**Implementation:**
- UIKit: `UIVisualEffectView` with `UIBlurEffect` + `UIVibrancyEffect`
- SwiftUI: Native `Material` properties (`.ultraThinMaterial`, `.regularMaterial`)

### Motion (动效)

Apple 将动效视为功能性工具而非装饰。动效应传达信息，而非仅仅看起来漂亮。

**Purposes of Motion (动效的目的):**
- Provide clear feedback on user actions and state changes
- Guide attention and improve interaction feel
- Communicate hierarchy, continuity, and feedback between interface moments
- Enhance direct manipulation — help users visualize action results
- Build visual connection between people and on-screen content

**Key Principles (关键原则):**
- **Feedback & Continuity**: Animations reinforce action-result relationships
- **Realism**: Movement follows predictable physical laws (spring physics, easing curves)
- **Restraint**: Excessive animation distracts — use judiciously
- **Consistency**: Custom animations should match built-in iOS animation feel
- **Accessibility**: Respect Reduce Motion preference; replace complex motion with crossfades

**Technical Guidelines (技术指引):**
- Most transitions resolve quickly for responsive feel without being abrupt
- Use spring-based physics and natural easing curves
- If a view slides down from top, users expect to dismiss by sliding up
- Test across different screen sizes and devices

### SF Symbols

SF Symbols 是一个包含超过 6,900 个图标的综合库，旨在与 San Francisco 系统字体无缝集成。

**Core Features (核心特性):**
- 6,900+ symbols in 9 weights and 3 scales
- Automatically align with text at any size
- Support four rendering modes: monochrome, hierarchical, palette, multicolor
- Can be customized using vector graphics tools

**SF Symbols 7 Enhancements (SF Symbols 7 增强):**
- Draw Animations: calligraphic-style animations (Draw On/Off)
- Variable Draw: shows strength/progress with precision
- Magic Replace: preserves enclosure shapes in animated transitions
- Gradients: automatic smooth linear gradients from system/custom colors
- Localized Symbols: variants for Latin, Greek, Cyrillic, Hebrew, Arabic, CJK, Thai, and more

**Usage Best Practices (使用最佳实践):**
- Prefer SF Symbols over custom icons for consistency
- Use appropriate rendering mode for context
- Symbols scale automatically with Dynamic Type
- Weight matches the font weight of adjacent text

### Typography (排版)

San Francisco 是 Apple 的系统字体，专为屏幕可读性而设计。它是 2014 年以来 Apple 近二十年来的首款自定义字体。

**San Francisco Font Family (San Francisco 字体家族):**

| Variant | Platform | Usage |
|---|---|---|
| SF Pro Text | iOS, iPadOS, macOS, tvOS | Body text ≤ 19pt |
| SF Pro Display | iOS, iPadOS, macOS, tvOS | Headlines ≥ 20pt |
| SF Compact | watchOS | Optimized for small displays |
| SF Mono | All platforms | Programming / monospaced contexts |

**Optical Sizing (光学尺寸):**
- SF Pro Text (≤19pt): wider letter spacing, slightly heavier strokes for small-size legibility
- SF Pro Display (≥20pt): tighter spacing, refined strokes for headline quality
- System APIs handle this distinction automatically

**iOS Text Style Specifications (iOS 文本样式规格):**

| Style | Size | Weight | Usage |
|---|---|---|---|
| Large Title | 34pt | Regular | Primary screen headers |
| Title 1 | 28pt | Regular | Section headers |
| Title 2 | 22pt | Regular | Subsection headers |
| Title 3 | 20pt | Regular | Tertiary headers |
| Headline | 17pt | Semibold | Emphasized content |
| Body | 17pt | Regular | Standard text |
| Callout | 16pt | Regular | Secondary descriptive text |
| Subhead | 15pt | Regular | Supplementary labels |
| Footnote | 13pt | Regular | Secondary information |
| Caption 1 | 12pt | Regular | Labels and captions |
| Caption 2 | 11pt | Regular | Minimum readable size |

**Dynamic Type (动态字体):**
- 用户可在系统范围内选择首选文本大小，应用自动调整
- Supporting Dynamic Type is mandatory for accessible applications
- Minimum font size: 11pt even at smallest Dynamic Type setting
- Custom fonts require explicit configuration for Dynamic Type
- Layouts must adapt to significant size variations without overflow

**Best Practices (排版最佳实践):**
- Use built-in text styles for visual distinction while maintaining legibility
- Stick with system fonts unless compelling branding needs exist
- Emphasize information through font weight, size, and color — not decoration
- Minimum 11pt text size for legibility
- Custom fonts add implementation complexity and app size — use sparingly

---

## Design Patterns (设计模式)

### Accessing Private Data (隐私数据访问)

Apple 强调隐私是用户基本权利。应用必须在首次请求访问敏感信息时获得明确许可。

- Request permission only when the feature is needed, not at launch
- Clearly explain why the data is needed in permission dialogs
- Support App Tracking Transparency — apps must ask before tracking
- Provide Privacy Nutrition Labels on App Store product pages
- Users can review and revoke permissions at any time via Settings > Privacy & Security
- App Privacy Report lets users monitor how apps use granted permissions

### Drag and Drop (拖放)

- Support standard drag-and-drop for content manipulation
- Files can be dragged as paths, URLs, complete contents, or promises
- Provide visual feedback during drag operations (lift, hover, drop)
- Support multiple operation types: copy, link, move
- On iPad, drag and drop works between apps in multitasking
- On macOS, deeply integrated with Finder and cross-app workflows

### Entering Data (数据输入)

- 尽可能减少用户输入——从系统设置推断信息
- Use appropriate keyboard types for input context (email, number, URL)
- Provide input suggestions and autocomplete when possible
- Support paste, autofill, and system data detection
- Validate input inline rather than on submission
- Use pickers and selectors over free-form text when options are finite

### Feedback (反馈)

- Provide immediate visual or haptic feedback for every user action
- Use system haptics (`UIFeedbackGenerator`) for tactile responses
- Display progress indicators for operations taking more than a few seconds
- Use subtle animations to confirm successful actions
- Error messages should be clear, specific, and suggest remediation
- Avoid alert dialogs for non-critical feedback — use inline indicators

### File Management (文件管理)

- Integrate with the system Files app when appropriate
- Support document-based workflows using UIDocument / SwiftUI DocumentGroup
- Auto-save user work — never require manual save actions
- Use iCloud Drive integration for seamless cross-device file access
- Provide clear visual indicators of file sync status

### Going Full Screen (全屏)

- Support full-screen content when immersive focus benefits the experience
- Provide clear, discoverable exit mechanisms
- Hide system chrome progressively — show on demand with a tap
- Respect safe areas even in full-screen layouts
- Video players, photo viewers, and reading apps benefit most

### Launching (启动)

- 让用户尽快到达可操作的内容——避免启动画面和冗长说明
- Launch screen should match the initial state of the app
- Restore previous app state on restart so users continue where they left off
- Avoid requesting setup information upfront
- Never display splash screens, menus, or tutorials before content

### Live Activities

- Display real-time, glanceable information on Lock Screen and Dynamic Island
- Content should update frequently and remain relevant
- Design for compact (Dynamic Island) and expanded (Lock Screen) presentations
- Live Activities should be time-bound — end when the tracked event concludes
- Provide tap-through to relevant app content

### Loading (加载)

- Show activity indicators for indeterminate loading
- Use progress bars for determinate operations with known duration
- Display content progressively — skeleton screens preferred over spinners
- Preload content when possible to minimize perceived wait times
- Never block the entire interface for background operations

### Managing Accounts (账户管理)

- 尽可能延迟登录要求——让用户先体验应用价值
- Support Sign in with Apple for streamlined account creation
- Provide clear account management options in Settings
- Support account deletion — required by App Store Review Guidelines
- Use system keychain for credential storage

### Managing Notifications (通知管理)

- Notifications should be timely, relevant, and actionable
- Provide notification categories with appropriate actions
- Support notification grouping for organized presentation
- Allow users to configure notification preferences within the app
- Never use notifications for marketing without explicit user opt-in
- Design for notification summary and Focus modes

### Modality (模态)

模态创建焦点，阻止与其他内容的交互直到任务完成。应最小化使用模态。

**When to Use Modality (何时使用模态):**
- Critical to get user attention
- A task must be completed or abandoned before continuing
- Saving important data that would otherwise be lost

**Modal Presentation Styles (模态呈现样式):**
- Full Screen: complex tasks requiring immersive focus
- Page Sheet: standard modal on larger devices
- Form Sheet: information gathering
- Current Context: split view presentations

**Best Practices (最佳实践):**
- Keep tasks simple and focused — avoid complex hierarchies
- Provide clear exits (Cancel, Done, Close)
- Include both completion and cancellation options
- Interactive dismissal gesture (swipe down) — disable when data would be lost
- Overusing modals creates "modal fatigue" — prefer hierarchical navigation

### Navigation (导航)

导航应自然且熟悉，不应主导界面或分散内容注意力。

**Three Navigation Styles (三种导航样式):**

| Style | Description | Examples |
|---|---|---|
| Hierarchical (层级导航) | One choice per screen until destination | Settings, Mail |
| Flat (平面导航) | Switch between peer content categories | Music, App Store |
| Content-driven (内容驱动) | Free movement through content | Games, Books |

**Navigation Components (导航组件):**
- **Tab Bar** (标签栏): Bottom of screen, 3-5 tabs on iPhone, persistent, instant switching
- **Navigation Bar** (导航栏): Top of screen, title + back button, hierarchical drill-down
- **Page Controls** (页面控件): Multiple pages of same content type
- **Segmented Controls** (分段控件): Content organization, NOT navigation
- **Toolbars** (工具栏): Actions for current context, NOT navigation

**Key Navigation Principles (关键导航原则):**
- Always provide a clear path — users should know where they are
- Minimize taps, swipes, and screens needed to access content
- Use touch gestures for fluidity (swipe from edge to go back)
- Use standard navigation components — users already know them
- Disclosure indicators (chevrons) communicate navigable rows
- Large titles collapse on scroll for content focus

### Offering Help (帮助)

- Provide contextual help rather than comprehensive manuals
- Use inline tips, tooltips, and progressive disclosure
- Make help content searchable
- Offer help at the point of need, not in a separate section
- Use TipKit for contextual feature education

### Onboarding (引导)

引导应让用户尽快开始操作，而非展示冗长的教程。

- Get to action quickly — avoid splash screens and lengthy instructions
- Skip tutorials for returning users; allow skipping for new users
- Avoid requesting setup information upfront — infer from system settings
- Make learning fun through animation and interactivity
- Restore previous state on restart
- Don't ask for ratings too quickly or frequently
- Present non-essentials (notifications, leaderboards) after core onboarding

### Searching (搜索)

- Provide a search bar in content-rich applications
- Support system-wide Spotlight search integration
- Display recent searches and suggestions
- Show results incrementally as user types
- Support scoping searches by category
- Provide clear "no results" states with suggestions

### Settings (设置)

- 设计应用使其默认即可良好工作，最小化配置需求
- Prioritize essential or frequently-changed options in the main screen
- Place infrequently-changed options in secondary screens or System Settings
- Infer information from the system rather than asking users
- Provide deep links to relevant System Settings locations

### Undo and Redo (撤销与重做)

- Support standard undo/redo for all destructive or significant actions
- Use shake-to-undo gesture as standard trigger on iOS
- Provide visible undo options for critical actions (delete, archive, send)
- Support multi-level undo when appropriate
- Confirm destructive actions that cannot be undone

---

## Core Components (核心组件)

### Content (内容组件)

| Component | Usage | Notes |
|---|---|---|
| **Charts** (图表) | Data visualization | Use Swift Charts framework |
| **Image Views** (图像视图) | Display images | Support aspect fit/fill, accessibility |
| **Text Views** (文本视图) | Scrollable text blocks | Support Dynamic Type, selection |
| **Web Views** (网页视图) | Embedded web content | Use for web content only, not app UI |
| **Maps** (地图) | Location-based content | Use MapKit with standard annotations |

### Layout and Organization (布局与组织)

| Component | Usage | Notes |
|---|---|---|
| **Collections** (集合视图) | Grid/custom layouts | Compositional layout for complex grids |
| **Tables / Lists** (表格/列表) | Vertical scrolling content | Grouped or plain style; swipe actions |
| **Disclosure Groups** (展开组) | Collapsible content sections | Progressive disclosure pattern |
| **Split Views** (分割视图) | Primary/secondary content | iPad, macOS sidebar navigation |
| **Tab Views** (标签视图) | Organize parallel content | 3-5 tabs maximum on iPhone |

### Menus and Actions (菜单与操作)

| Component | Usage | Notes |
|---|---|---|
| **Buttons** (按钮) | Trigger actions | Multiple styles: filled, tinted, plain, bordered |
| **Context Menus** (上下文菜单) | Long-press actions | Rich previews with action lists |
| **Pull-down Menus** (下拉菜单) | Action selection | Replaces many action sheet uses |
| **Action Sheets** (操作表) | Destructive confirmations | Slide from bottom on iPhone; popover on iPad |
| **Toolbars** (工具栏) | View-specific actions | Bottom bar with icons or text |
| **Edit Menus** (编辑菜单) | Text manipulation | Cut, Copy, Paste, Select All |

### Navigation and Search (导航与搜索)

| Component | Usage | Notes |
|---|---|---|
| **Navigation Bars** (导航栏) | Hierarchical navigation | Title + back button; large titles supported |
| **Tab Bars** (标签栏) | Global app navigation | 3-5 tabs; always visible; filled/outline icons |
| **Search Bars** (搜索栏) | Content search | Suggestions, scopes, tokens |
| **Sidebars** (侧边栏) | Multi-column navigation | iPad and macOS primary navigation |
| **Page Controls** (页面控件) | Paged content indicator | Dots indicating current page |

### Presentation (呈现)

| Component | Usage | Notes |
|---|---|---|
| **Alerts** (提醒) | Critical information/decisions | Title + message + 2-3 buttons; use sparingly |
| **Sheets** (表单) | Modal content | Slide-up presentation; swipe to dismiss |
| **Popovers** (弹出框) | Contextual content | iPad/macOS; iPhone falls back to sheet |
| **Activity Views** (活动视图) | Sharing/actions | System share sheet |

### Selection and Input (选择与输入)

| Component | Usage | Notes |
|---|---|---|
| **Text Fields** (文本输入框) | Single-line input | Appropriate keyboard types; placeholders |
| **Toggles / Switches** (开关) | Binary options | On/off; green = on by default |
| **Pickers** (选择器) | Value selection from set | Wheel, date/time, or inline styles |
| **Sliders** (滑块) | Continuous value adjustment | Optional min/max images |
| **Steppers** (步进器) | Incremental value changes | +/- buttons with display value |
| **Segmented Controls** (分段控件) | Mutually exclusive options | 2-5 segments maximum |
| **Color Pickers** (颜色选择器) | Color selection | Grid, spectrum, slider, or custom |

### Status (状态)

| Component | Usage | Notes |
|---|---|---|
| **Activity Indicators** (活动指示器) | Indeterminate loading | Spinning indicator; no progress info |
| **Progress Views** (进度视图) | Determinate loading | Bar showing completion percentage |
| **Gauges** (仪表) | Current value display | Circular or linear value representation |
| **Badges** (徽章) | Notification count | Red circle on tab/app icon |

---

## Platform Guidelines (平台指南)

### iOS Design Principles (iOS 设计原则)

iOS 是一个以触摸为核心、个人化、始终携带的平台。

**Key Characteristics (关键特征):**
- Touch-first interaction on compact screens
- One-handed operation consideration for larger phones
- Edge-to-edge design with safe area respect
- Cellular connectivity constraints (optimize for variable network)
- Always-with-you context (notifications, widgets, Lock Screen)

**iOS-Specific Patterns (iOS 特有模式):**
- Bottom tab bar for primary navigation (3-5 tabs)
- Edge swipe for back navigation (system gesture)
- Pull-to-refresh for content updates
- Swipe actions on list rows (delete, archive, flag)
- Large titles that collapse on scroll
- Interactive widgets on Home Screen and Lock Screen
- Live Activities on Dynamic Island and Lock Screen
- Control Center extensions

**Design Metrics (设计尺寸):**
- Standard edge margin: 16pt
- Minimum touch target: 44×44pt
- Status bar height: variable (Dynamic Island vs notch vs standard)
- Tab bar height: 49pt (83pt including safe area on Face ID devices)
- Navigation bar height: 44pt (96pt including status bar)

### macOS Design Principles (macOS 设计原则)

macOS 适应指针式交互、窗口管理和以生产力为导向的工作流程。

**Key Characteristics (关键特征):**
- Pointer-based interaction with precise click targets
- Window management with multiple windows, tabs, and spaces
- Menu bar as primary command surface
- Keyboard shortcuts for power users
- Multi-window, multi-monitor workflows
- Drag and drop deeply integrated across system

**macOS-Specific Patterns (macOS 特有模式):**
- Menu bar with standard menus (File, Edit, View, Window, Help)
- Sidebar navigation for multi-column layouts
- Toolbar with customizable controls
- Inspector panels for property editing
- Full keyboard navigation support (Tab, arrow keys)
- Standard keyboard shortcuts (⌘C, ⌘V, ⌘Z, ⌘S, etc.)
- Preferences/Settings window for app configuration
- Touch Bar support (legacy, but still in guidelines)

**Design Differences from iOS (与 iOS 的设计差异):**
- Smaller click targets acceptable (pointer precision > finger precision)
- Hover states important for discoverability
- Right-click context menus are essential
- Window chrome includes title bar, close/minimize/zoom buttons
- Scroll bars visible by default or on scroll

### watchOS Design Principles (watchOS 设计原则)

watchOS 强调简洁和一目了然的信息呈现。

**Key Characteristics (关键特征):**
- Glanceable interactions — information accessible at a glance
- Brief interactions — keep sessions short and focused
- Wrist-appropriate — designed for small screen, limited input
- Health and fitness context — always-on, body-worn device

**watchOS-Specific Patterns (watchOS 特有模式):**
- Complications for watch face data display
- Digital Crown for scrolling and value adjustment
- Haptic feedback for notifications and confirmations
- Short Look and Long Look notification presentations
- SF Compact font optimized for small displays
- Vertical scrolling lists as primary content structure

### tvOS Design Principles (tvOS 设计原则)

- Focus-based navigation using Siri Remote; large text readable from 3+ meters
- Focus effects (parallax, scaling) indicate selected elements; layered images for depth
- Top shelf content for app promotion; lean-back, shared-screen experience context

### visionOS Design Principles (visionOS 设计原则)

visionOS 引入空间计算作为全新的设计范式。

**Building Blocks (构建模块):**
- **Windows** (窗口): 2D content floating in 3D space, user-resizable
- **Volumes** (体积): 3D content containers with fixed dimensions
- **Immersive Spaces** (沉浸空间): Full environment experiences

**Spatial Design Principles (空间设计原则):**
- Progressive Immersion — start with windows, let users control depth
- Comfort-first — minimize neck/body movement, center main content
- Eye tracking and hand gestures replace touch input
- Design for Key Moments — leverage spatial capabilities meaningfully
- Traditional grid systems from iOS/macOS apply to window layout
- Point sizes translate directly between platforms

**Ergonomic Considerations (人体工学考虑):**
- Keep main content centered in field of view; avoid unnecessary vertical head movement
- Support diverse input methods; implement hover effects for eye-tracking feedback
- Use system-provided components; collision/input target components for 3D interaction

---

## Key Design Principles Summary (设计原则总结)

1. **Content Over Chrome** (内容优于装饰): Interface elements should support content, never compete with it
2. **Consistency Reduces Cognitive Load** (一致性降低认知负担): Leverage platform conventions and standard components
3. **Accessibility Is Not Optional** (无障碍不是可选项): Design for the full spectrum of human abilities from day one
4. **Clarity Enables Confidence** (清晰激发信心): Users should always understand what they can do and what will happen
5. **Depth Communicates Structure** (深度传达结构): Use visual layers, motion, and translucency to convey hierarchy
6. **Respect User Preferences** (尊重用户偏好): Honor Dynamic Type, Reduce Motion, dark mode, and other system settings
7. **Touch Targets Must Be Adequate** (触摸目标必须足够大): Minimum 44×44pt for all interactive elements — no exceptions
8. **Progressive Disclosure** (渐进式展示): Show what's needed, when it's needed — don't overwhelm
9. **Feedback Is Essential** (反馈不可或缺): Every action needs visible, haptic, or auditory acknowledgment
10. **Semantic Over Literal** (语义优于字面): Use semantic colors, system fonts, and adaptive assets
11. **Platform-Native Over Cross-Platform** (原生优于跨平台): Each Apple platform has unique strengths — design for them
12. **Default to System Components** (默认使用系统组件): UIKit/SwiftUI components handle accessibility, adaptation, and future updates
13. **Navigation Should Be Invisible** (导航应不引人注目): Good navigation feels natural; users notice it only when it fails
14. **Minimize User Input** (最小化用户输入): Infer, suggest, and automate wherever possible
15. **Motion Is Functional** (动效是功能性的): Animation communicates change, not decoration

---

## Practical Application Guide (实践应用指南)

### When to Apply Which Guideline (何时应用哪条指南)

| Situation | Apply These Guidelines | Key Action |
|---|---|---|
| Starting a new iOS app | Foundations + Navigation + Components | Choose navigation style, set up tab/nav structure |
| Designing color scheme | Color + Dark Mode + Accessibility | Use semantic colors, test contrast ratios |
| Building forms | Entering Data + Selection & Input | Minimize fields, use appropriate controls |
| Showing loading states | Loading + Feedback | Skeleton screens > spinners; progress bars for known duration |
| Requesting permissions | Privacy + Accessing Private Data | Explain "why" clearly; request in context, not at launch |
| Creating onboarding | Onboarding + Launching | Skip-able, minimal, get to content fast |
| Designing for accessibility | Accessibility (entire section) | 44pt targets, 4.5:1 contrast, Dynamic Type, VoiceOver labels |
| Adding animations | Motion + Feedback | Purposeful, spring-based, respect Reduce Motion |
| Porting iOS app to macOS | Platform Guidelines (macOS) | Add menu bar, keyboard shortcuts, hover states |
| Designing for visionOS | Platform Guidelines (visionOS) | Windows first, progressive immersion, comfort-centered |

### Common Mistakes to Avoid (常见错误)

1. **Touch targets < 44pt** — Causes 25%+ tap errors and App Store rejections
2. **Custom navigation breaking edge-swipe back** — Confuses users relying on system gestures
3. **Ignoring safe areas** — Content hidden behind notch, Dynamic Island, or home indicator
4. **Color-only status indicators** — Inaccessible to 8% of male users with color vision deficiency
5. **Modal overuse** — Creates "modal fatigue" and users losing their place
6. **Destructive action colors misused** — Red for non-destructive actions violates expectations
7. **Poor Dark Mode support** — Illegible text or missing dark variants looks unfinished
8. **Ignoring Dynamic Type** — Text truncation or overlap at larger sizes
9. **Splash screens and forced tutorials** — Delays users from reaching content
10. **Asking for all permissions at launch** — Users deny permissions they don't understand yet

### Implementation Checklist (实现检查清单)

- [ ] Start with system components (UIKit / SwiftUI) before custom
- [ ] Design accessibility-first: 44pt targets, contrast, Dynamic Type, VoiceOver
- [ ] Test on physical devices across all supported sizes
- [ ] Study Apple's first-party apps as reference implementations
- [ ] Document intentional departures from standard patterns
- [ ] Test Dark Mode, Dynamic Type extremes, and Reduce Motion
- [ ] Provide light, dark, and tinted app icon variants
- [ ] Support standard gestures (swipe back, pull to refresh)
- [ ] Use semantic colors for automatic appearance adaptation
- [ ] Validate with Accessibility Inspector and VoiceOver

---

## Cross-References (交叉参考)

### Connection to Don Norman's Design Principles
- **Affordances** → HIG's emphasis on standard components that communicate their function
- **Feedback** → HIG's requirement for immediate visual/haptic response to every action
- **Constraints** → HIG's modal presentations and navigation patterns that guide users
- **Mapping** → HIG's gestures (swipe direction = navigation direction)
- **Consistency** → HIG's fourth core principle directly parallels Norman's concept
- See: *The Design of Everyday Things* — Norman's concept of perceived affordances maps to Apple's emphasis on controls that look interactive

### Connection to Steve Krug's Usability Principles
- **"Don't Make Me Think"** → HIG's clarity principle: interfaces should be self-evident
- **Minimal choices** → HIG's preference for progressive disclosure over information overload
- **Scanning over reading** → HIG's text style hierarchy (Large Title → Body → Caption) supports scanning
- **Navigation conventions** → HIG's insistence on standard components (tab bar, nav bar) matches Krug's convention-following advice
- See: *Don't Make Me Think* — Krug's "billboard test" aligns with HIG's glanceability goals

### Connection to Alan Cooper's Interaction Design
- **Goal-directed design** → HIG's focus on enabling task completion efficiently
- **Personas** → Apple's platform-specific guidelines reflect different user contexts/personas
- **Eliminating excise** → HIG's principle of minimizing user input and inferring from system
- **Appropriate modality** → HIG's restrained approach to modal presentations
- See: *About Face* — Cooper's concept of "excise" directly maps to HIG's data input guidelines

### Connection to Jesse James Garrett's Elements of UX
- **Strategy** → HIG's design philosophy (serve human needs)
- **Scope** → HIG's pattern guidelines (what features and how they behave)
- **Structure** → HIG's navigation patterns (information architecture)
- **Skeleton** → HIG's layout and component guidelines (interface design)
- **Surface** → HIG's foundations (color, typography, motion — sensory design)
- See: *The Elements of User Experience* — Garrett's five planes map cleanly to HIG's organizational structure

### Connection to Material Design (Google)
- HIG and Material Design address similar problems with different philosophies
- HIG: flat + translucency vs Material: elevation shadows; HIG: bottom tab bar vs Material: nav drawer
- HIG: San Francisco vs Material: Roboto; HIG: edge-swipe back vs Material: system back button
- Key difference: HIG optimizes for Apple ecosystem coherence; Material for cross-platform flexibility

---

## Resources (资源)

- **Official HIG**: [developer.apple.com/design/human-interface-guidelines](https://developer.apple.com/design/human-interface-guidelines)
- **Design Resources**: [developer.apple.com/design/resources](https://developer.apple.com/design/resources) (Figma/Sketch kits)
- **SF Symbols**: [developer.apple.com/sf-symbols](https://developer.apple.com/sf-symbols) | **Fonts**: [developer.apple.com/fonts](https://developer.apple.com/fonts)
- **WWDC Design Sessions**: [developer.apple.com/videos/design](https://developer.apple.com/videos/design)
- **What's New**: [developer.apple.com/design/whats-new](https://developer.apple.com/design/whats-new) | **Pathway**: [developer.apple.com/design/pathway](https://developer.apple.com/design/pathway)
