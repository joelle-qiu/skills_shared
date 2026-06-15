# The Elements of User Experience: User-Centered Design for the Web and Beyond

> **Author**: Jesse James Garrett
> **Original Title**: The Elements of User Experience: User-Centered Design for the Web and Beyond
> **Chinese Title**: 用户体验要素：以用户为中心的产品设计
> **First Published**: 2002 (1st ed.), 2010 (2nd ed.)
> **Publisher**: New Riders / Peachpit (Pearson Education)
> **ISBN**: 978-0-321-68368-7 (2nd edition)
> **Pages**: 192
> **Category**: UX Strategy / UX Design / Information Architecture (用户体验战略 / 用户体验设计 / 信息架构)
> **Reading Date**: 2026-02-18

---

## Core Thesis (核心论点)

Jesse James Garrett's *The Elements of User Experience* is one of the most influential books in the field of user experience design. Its central contribution is a deceptively simple yet profoundly clarifying framework: the **Five Planes Model** (五层模型), which decomposes the complex, multidisciplinary challenge of creating user experiences into five distinct conceptual layers—Strategy, Scope, Structure, Skeleton, and Surface—progressing from abstract to concrete. The book's core thesis is that **every aspect of a user's experience should be the result of a conscious, deliberate decision**, and that design teams can achieve this intentionality by systematically working through each plane, ensuring that foundational decisions inform and constrain decisions above them.

The framework elegantly bridges two historically separate traditions in web design: the **software application design** tradition (rooted in desktop and mainframe development) and the **information design** tradition (rooted in publishing, media, and library science). By splitting each plane into a functionality-oriented side and an information-oriented side, Garrett demonstrates that these are not competing approaches but complementary halves of a unified discipline. This dual-track perspective (功能导向 vs 信息导向) remains one of the book's most enduring and practical insights, applicable far beyond its original web-centric context to mobile apps, IoT devices, and any digital product.

What makes this book uniquely valuable is its emphasis on **asking the right questions rather than prescribing right answers**. At only 192 pages, it is intentionally concise and accessible, designed to be read by anyone on a product team—not just designers. The book does not teach specific tools or techniques; instead, it provides a conceptual vocabulary and structural framework that helps teams communicate across disciplines, align on priorities, and avoid the costly mistakes that arise when decisions at one level are made without awareness of their dependencies on other levels. Since its original publication as a single-page diagram in 2000, the Five Planes model has become foundational vocabulary in UX education and practice worldwide.

---

## Key Concepts Overview (核心概念总览)

| Concept (概念) | Definition (定义) | Application (应用) |
|---|---|---|
| Five Planes Model (五层模型) | A framework of five stacked layers—Strategy, Scope, Structure, Skeleton, Surface—from abstract to concrete | Use as a systematic checklist for ensuring complete UX coverage |
| Dual-Track Design (双轨设计) | Each plane splits into functionality-oriented (task) and information-oriented (content) concerns | Address both software interaction and content architecture in parallel |
| Conscious Decision-Making (有意识的决策) | Every element a user encounters should be a deliberate design choice | Audit every interface element for intentionality; eliminate accidental complexity |
| Bottom-Up Dependency (自底向上的依赖) | Each plane depends on decisions made in the planes below it | Complete lower-plane work before finalizing higher-plane work |
| Overlapping Development (交叠开发) | Work on planes should overlap rather than strictly sequence | Allow lower planes to finish before upper planes finish, not before they start |
| Product Objectives (产品目标) | What the business/organization wants to achieve from the product | Define measurable success metrics tied to organizational strategy |
| User Needs (用户需求) | What users want to accomplish when interacting with the product | Conduct user research to discover real needs beyond stated wants |
| Functional Specifications (功能规格) | Detailed descriptions of the product's feature set | Write positive, specific, non-subjective feature requirements |
| Content Requirements (内容需求) | Descriptions of the content elements the product must include | Catalog every content type with purpose, source, and update frequency |
| Interaction Design (交互设计) | How the system responds to user behavior | Define conceptual models, error states, and user flows |
| Information Architecture (信息架构) | Arrangement of content to facilitate human understanding | Create sitemaps, taxonomies, and organizational hierarchies |
| Interface Design (界面设计) | Arrangement of elements for interaction with system functionality | Optimize control placement for efficiency and discoverability |
| Navigation Design (导航设计) | Screen elements enabling movement through information architecture | Design wayfinding that communicates location, options, and progress |
| Information Design (信息设计) | Presentation of information to facilitate understanding | Use visual hierarchy, grouping, and progressive disclosure |
| Sensory Design (感知设计) | The final visual, auditory, and tactile experience | Apply color, typography, contrast, and consistency principles |

---

## Chapter-by-Chapter Key Concepts (逐章核心概念)

### Chapter 1: User Experience and Why It Matters (用户体验及其重要性)

**Core Idea**: User experience is not about the inner workings of a product but about how it works on the outside—where users come into contact with it.

**Key Points**:
- **User experience defined** (用户体验的定义): The experience a product creates for people who use it in the real world. It encompasses every interaction a person has with a product, including the moments of confusion, discovery, satisfaction, and frustration.
- **Business case for UX** (UX 的商业论据): User experience is critical to product success because users who have negative experiences will not return. A product may have the best content and most sophisticated technology, but without a cohesive user experience, these advantages are wasted.
- **Beyond technology** (超越技术): Products fail not because of technology but because nobody answered the fundamental questions of what the product should accomplish and what users need from it. The most common reason for website failure is not technical—it is strategic.
- **Conversion and retention** (转化与留存): Good UX increases conversion rates, reduces support costs, and builds user loyalty. Every moment of user confusion is a potential abandonment point.
- **Design is not just aesthetics** (设计不仅仅是美学): Web design involves far more than clean code and sharp graphics. It requires a systematic approach that addresses user needs at every level of the product experience.

**Actionable Takeaway**: Before writing any code or pushing any pixels, ensure you can articulate both what the organization wants from the product and what users want from it. If you cannot answer these questions clearly, stop and address them first.

---

### Chapter 2: Meet the Elements (认识用户体验要素)
**The Five Planes Overview (五层模型概述)**

**Core Idea**: The user experience can be broken down into five planes of increasing concreteness, each dependent on the plane below it, providing a framework for systematic design.

**Key Points**:
- **Five planes from abstract to concrete** (从抽象到具体的五个层面):
  1. **Strategy Plane** (战略层): Product objectives and user needs
  2. **Scope Plane** (范围层): Functional specifications and content requirements
  3. **Structure Plane** (结构层): Interaction design and information architecture
  4. **Skeleton Plane** (框架层): Interface design, navigation design, and information design
  5. **Surface Plane** (表现层): Sensory design (visual, auditory, tactile)

- **Bottom-up dependency** (自底向上依赖): Each plane depends on the planes below it. Surface depends on Skeleton, Skeleton on Structure, Structure on Scope, and Scope on Strategy. Decisions at lower levels constrain options at higher levels.

- **Overlapping workflow** (交叠工作流): The planes should not be developed strictly sequentially. Instead, work on each plane should **finish** before work on the next plane finishes. This allows flexibility while maintaining structural integrity—"don't build the roof before you know the shape of the foundation."

- **Dual nature of the web** (Web 的双重属性): The web serves both as a **software interface** (functionality platform) and as a **hypertext system** (information medium). This duality splits each plane into functionality-oriented and information-oriented concerns.

- **Functionality side vs. Information side** (功能侧 vs 信息侧):
  - Functionality side: Concerned with tasks—steps in processes, tools users employ to accomplish goals
  - Information side: Concerned with content—what information the product offers and what it means to users

**Actionable Takeaway**: Use the Five Planes as a diagnostic tool. When a product has problems, identify which plane the issue originates from. Visual problems may actually be structural problems; interface confusion may stem from unclear strategy.

---

### Chapter 3: The Strategy Plane (战略层)
**Product Objectives and User Needs (产品目标与用户需求)**

**Core Idea**: The most common reason for product failure is not technology or design—it is that nobody bothered to answer two fundamental questions: "What do we want to get out of this product?" and "What do our users want to get out of it?"

**Key Points**:
- **Product objectives** (产品目标): The goals the organization has for the product. These can be business goals ("generate $1M in online sales"), brand identity goals ("position the company as an innovator"), or other organizational objectives. Product objectives must be articulated clearly and agreed upon before any design work begins.

- **Success metrics** (成功指标): Product objectives become actionable only when tied to measurable success criteria. Vague goals ("make the site successful") must be translated into quantifiable metrics ("increase sign-up conversion rate by 15%"). Success metrics provide the feedback loop that enables continuous improvement.

- **User needs** (用户需求): Goals that come from outside the organization—from the people who will actually use the product. Understanding user needs requires research, not assumptions. User needs and product objectives must be balanced; neither should dominate.

- **User research methods** (用户研究方法):
  - **User interviews** (用户访谈): One-on-one conversations to understand goals, behaviors, and pain points
  - **User surveys** (用户调查): Broad data collection for identifying patterns
  - **Contextual inquiry** (情境调查): Observing users in their natural environment
  - **Task analysis** (任务分析): Understanding the steps users take to accomplish goals
  - **Card sorting** (卡片分类): Understanding how users categorize information

- **User segmentation and personas** (用户分群与人物角色): Not all users are the same. Segment users by demographics, psychographics, technology literacy, and relationship to the product domain. Create **personas** (人物角色)—fictional characters representing key user segments—to make user needs concrete and actionable for the design team.

- **Team alignment** (团队对齐): Strategy is not a solo activity. All stakeholders must understand and agree on the strategic foundation. Misalignment at this level cascades into every subsequent decision.

**Actionable Takeaway**: Start every project by documenting explicit product objectives with measurable success criteria, and validate them against real user research. Never assume you know what users want—ask them.

---

### Chapter 4: The Scope Plane (范围层)
**Functional Specifications and Content Requirements (功能规格与内容需求)**

**Core Idea**: Strategy provides direction; Scope translates that direction into specific requirements—what the product will and will not include. Defining scope prevents feature creep, resolves conflicts early, and creates a shared reference for the team.

**Key Points**:
- **Why scope matters** (为什么范围很重要): Without a defined scope, projects suffer from feature creep, internal disagreements, and inefficient resource allocation. A clear scope ensures that everyone on the team shares the same understanding of what is being built.

- **Functional specifications (functionality side)** (功能规格—功能侧): Detailed descriptions of the product's feature set. Specifications should be:
  - **Positive** (正面描述): Describe what the system will do, not what it won't. Instead of "The system will not allow purchase without payment," write "The system will redirect users to the payment page before completing a purchase."
  - **Specific** (具体明确): Remove ambiguity. Instead of "The most popular videos will be highlighted," write "Videos with the most views in the last week will appear at the top of the list."
  - **Non-subjective** (非主观的): Avoid language like "hip" or "flashy." Use objective, verifiable criteria. Requirements must be **falsifiable**—it must be possible to demonstrate when a requirement has not been met.

- **Content requirements (information side)** (内容需求—信息侧): Identification and description of every content element the product needs. Content requirements define the size, format, source, update frequency, and purpose of each piece of content.

- **Sources of requirements** (需求来源): Requirements come from three categories:
  1. **Things people say they want** (人们说他们想要的): Obvious requests, some of which are clearly good ideas
  2. **Things people say they want but actually need something else** (表面需求背后的真实需求): Users often propose solutions to symptoms rather than root causes; investigation reveals different, better requirements
  3. **Things people don't know they want** (人们不知道自己想要的): Discovered through brainstorming, cross-functional collaboration, and creative exploration

- **Personas and scenarios** (人物角色与场景): Use personas from the Strategy Plane in **scenarios** (场景故事)—short narratives describing how a persona goes about fulfilling a need—to generate and validate requirements.

- **Competitive analysis** (竞品分析): Study competitors and even non-competing products for inspiration. Someone else addressing the same user needs may have found effective solutions you can adapt.

- **Prioritization** (需求优先级): Not all requirements are equally important. Prioritize based on strategic alignment, user impact, technical feasibility, and resource constraints.

**Actionable Takeaway**: Write requirements that are positive, specific, and non-subjective. Use personas and scenarios to generate requirements grounded in real user needs rather than organizational assumptions.

---

### Chapter 5: The Structure Plane (结构层)
**Interaction Design and Information Architecture (交互设计与信息架构)**

**Core Idea**: The Structure Plane is where concerns shift from abstract strategy and requirements to the concrete factors that shape what users experience. It defines how the system behaves in response to users and how content is organized for human understanding.

**Key Points**:
- **Interaction design (functionality side)** (交互设计—功能侧): Defines how the system responds to user actions. Key concerns include:
  - **Conceptual models** (概念模型): Mental frameworks that help users understand how the system works. A shopping cart metaphor helps users understand e-commerce interaction patterns.
  - **Error handling** (错误处理): What happens when users make mistakes. Good interaction design anticipates errors and provides graceful recovery paths.
  - **User flows** (用户流程): The sequences of actions users take to accomplish tasks. Flows should be logical, efficient, and forgiving.
  - **System feedback** (系统反馈): Users need confirmation that their actions have been received and processed. Without feedback, users lose confidence and may repeat actions unnecessarily.

- **Information architecture (information side)** (信息架构—信息侧): The arrangement of content elements to facilitate human understanding. Key concerns include:
  - **Organizational schemes** (组织方案): How content is categorized. Can be exact (alphabetical, chronological) or ambiguous (by topic, by audience, by metaphor).
  - **Organizational structures** (组织结构): The relationships between content groups. Common structures include hierarchical (tree), sequential (path), and matrix (multi-dimensional).
  - **Top-down vs. bottom-up architecture** (自顶向下 vs 自底向上): Top-down starts from strategy and subdivides; bottom-up starts from individual content items and groups them. Both approaches should be used together.
  - **Controlled vocabularies and metadata** (受控词汇与元数据): Consistent labeling systems that prevent confusion and enable effective search and navigation.

- **The structure as "nervous system"** (结构是产品的"神经系统"): Structure connects pages, features, and content in logical, planned ways. It defines not just where things are but how users get to them and where they can go next.

- **Deliverables** (交付物):
  - **Site maps** (站点地图): Visual representations of the content hierarchy and page relationships
  - **User flow diagrams** (用户流程图): Flowcharts showing the paths users take through the system
  - **Conceptual models** (概念模型图): Diagrams explaining the system's behavioral patterns

**Actionable Takeaway**: Design structure by working both top-down (from strategy to content categories) and bottom-up (from individual content items to groupings). Test your information architecture with card sorting and tree testing to validate that users can find what they need.

---

### Chapter 6: The Skeleton Plane (框架层)
**Interface Design, Navigation Design, and Information Design (界面设计、导航设计与信息设计)**

**Core Idea**: The Skeleton Plane makes the abstract structure concrete by defining the specific arrangement of interface elements, navigation components, and information presentations on each screen.

**Key Points**:
- **Three components of the skeleton** (框架层的三个组成部分):
  1. **Interface design (functionality side)** (界面设计): Arranging interface elements—buttons, text fields, dropdown menus, checkboxes—to enable users to interact with the system's functionality. The goal is to help users accomplish tasks with minimal effort and maximum clarity.
  2. **Navigation design (information side)** (导航设计): Creating the set of screen elements that allow users to move through the information architecture. Navigation must communicate three things: where the user currently is, where they can go, and how to get there.
  3. **Information design (both sides)** (信息设计): Presenting information in a way that facilitates understanding. This applies to both functionality-oriented and information-oriented products and is concerned with grouping, ordering, and visual emphasis of content elements.

- **Interface design principles** (界面设计原则):
  - Make the most important actions the most prominent and accessible
  - Make interactive elements clearly distinguishable from non-interactive elements
  - Group related elements visually and spatially
  - Maintain consistency in element placement across screens
  - Provide clear affordances (操作暗示)—visual cues that communicate how an element can be used

- **Navigation design systems** (导航设计系统):
  - **Global navigation** (全局导航): Persistent navigation available on every page
  - **Local navigation** (局部导航): Context-specific navigation within a section
  - **Supplementary navigation** (补充导航): Alternative paths like related links, shortcuts, or sitemaps
  - **Contextual navigation** (上下文导航): In-content links that connect related content
  - **Breadcrumbs** (面包屑导航): Trail indicators showing the user's path through the hierarchy

- **Wireframes** (线框图): The primary deliverable of the Skeleton Plane. Wireframes are schematic representations of page layouts showing the placement of every interface element, navigation component, and content block without visual styling. They serve as a blueprint for the Surface Plane and a communication tool for the entire team.

- **Conventions and patterns** (惯例与模式): Users bring expectations from other products. Leveraging established design conventions (logo in top-left, navigation at top, search in header) reduces cognitive load and accelerates learning.

**Actionable Takeaway**: Create wireframes for every key screen, testing them with users before investing in visual design. Ensure that navigation answers three questions on every page: "Where am I?", "Where can I go?", and "How do I get back?"

---

### Chapter 7: The Surface Plane (表现层)
**Sensory Design (感知设计)**

**Core Idea**: The Surface Plane is where the user's sensory experience is crafted. It is the most visible layer—what users actually see, hear, and touch—and it creates the critical first impression that determines whether users trust and engage with the product.

**Key Points**:
- **Sensory design beyond visual** (超越视觉的感知设计): While visual design dominates web and app experiences, sensory design encompasses all senses. Sound design (audio feedback, notifications), haptic feedback (vibrations on mobile), and even temporal design (animation timing, loading states) all contribute to the surface experience.

- **Attention and eye tracking** (注意力与视线追踪): Users' eyes follow predictable patterns when scanning a page. Design must guide attention toward the most important elements through strategic use of visual hierarchy, contrast, and positioning.

- **Visual design principles** (视觉设计原则):
  - **Contrast** (对比): The primary tool for establishing visual hierarchy. Size contrast, color contrast, and spatial contrast direct the user's eye to what matters most.
  - **Uniformity** (统一性): Visual consistency within a page and across the product. Similar elements should look similar; different elements should look different.
  - **Internal consistency** (内部一致性): Every page within the product should feel like it belongs to the same family. Consistent color usage, typography, spacing, and layout patterns build user confidence.
  - **External consistency** (外部一致性): The product's visual design should align with broader brand expectations and industry conventions.

- **Color and typography** (色彩与字体):
  - Color palettes should be intentional, limited, and accessible (meeting contrast requirements for readability)
  - Typography choices affect readability, tone, and hierarchy
  - Color should never be the sole means of conveying information (accessibility requirement / 无障碍要求)

- **Design comps and style guides** (设计稿与样式指南): Design compositions (comps) are full-fidelity mockups that represent the final visual appearance. Style guides document the visual standards—colors, fonts, spacing, component styles—ensuring consistency across the product and over time.

- **The surface must serve the skeleton** (表现层服务于框架层): Visual design is not decoration. Every visual decision should support the skeleton's arrangement, reinforcing the hierarchy of information and the clarity of navigation. Surface-level beauty that undermines structural clarity is a design failure.

**Actionable Takeaway**: Establish a style guide early and apply it consistently. Use contrast as the primary tool for visual hierarchy. Test visual designs with real users to verify that attention flows to the intended elements.

---

### Chapter 8: The Elements Applied (要素的应用)

**Core Idea**: The five planes are not merely theoretical—they provide a practical workflow for managing the complexity of real-world design projects, ensuring that teams make deliberate decisions at every level.

**Key Points**:
- **Integration across planes** (跨层整合): The planes are interdependent. A decision on one plane may reveal issues on another. Teams should expect iteration: a surface-level problem may require revisiting the skeleton, structure, or even strategy.

- **Communication tool** (沟通工具): The Five Planes model serves as a shared vocabulary for cross-functional teams. When a marketing person, an engineer, and a designer discuss "the structure" or "the strategy," they are referring to the same level of abstraction, reducing miscommunication.

- **Scalability** (可扩展性): The framework applies to projects of any size—from a single feature redesign to a complete platform overhaul. The depth of analysis at each plane scales with project complexity.

- **Beyond the web** (超越网络): Although originally conceived for web design, the Five Planes model applies to any interactive product: mobile apps, desktop software, IoT devices, kiosks, and even physical products with digital interfaces. The 2nd edition explicitly extends the framework beyond the web.

- **Continuous application** (持续应用): UX design is not a one-time activity. The five planes provide a framework for ongoing evaluation and improvement. As user needs evolve and business strategies shift, each plane should be periodically reassessed.

**Actionable Takeaway**: Use the Five Planes model as both a planning framework for new projects and a diagnostic framework for evaluating existing products. When problems arise, trace them back to their originating plane rather than treating symptoms at the surface level.

---

## The Garrett Diagram: Origin Story (Garrett 图表的起源)

In March 2000, Jesse James Garrett published a single-page diagram on his website (jjg.net) titled "The Elements of User Experience." This diagram was his attempt to resolve a growing tension in the web design community between two camps: those who approached web design as **application development** (treating the web as a software platform) and those who approached it as **information publishing** (treating the web as a hypertext medium). By mapping the elements of both approaches onto a single unified framework, Garrett demonstrated that these were not opposing philosophies but complementary aspects of the same challenge.

The diagram went viral within the web design community—it was downloaded thousands of times, translated into multiple languages (including Chinese, Japanese, Korean, Spanish, Italian, and Portuguese), and became one of the most widely referenced models in UX history. Its success led Garrett to expand the diagram into a full book, first published in 2002 and updated in 2010 to address the expansion of digital experiences beyond traditional websites to mobile apps, connected devices, and digital services.

Garrett was one of the founders of **Adaptive Path**, a pioneering user experience consultancy based in San Francisco. He is also credited with coining the term **Ajax** (Asynchronous JavaScript and XML) in 2005, which revolutionized web application development. His contributions to both the conceptual foundations and technical advancement of web design make him one of the most influential figures in the field.

---

## Key Frameworks and Models (核心框架与模型)

### The Five Planes Model (五层模型)

**Purpose**: Provides a systematic framework for decomposing the complexity of user experience design into manageable, interdependent layers. Ensures comprehensive coverage of all UX considerations.

**Visual Structure** (from bottom/abstract to top/concrete):

```
┌─────────────────────────────────────────────────────┐
│                  SURFACE PLANE                       │
│              Sensory Design (感知设计)                │
│         Visual design, color, typography             │
├─────────────────────────────────────────────────────┤
│                 SKELETON PLANE                       │
│     Interface Design │ Navigation │ Information      │
│       (界面设计)     │ (导航设计)  │ Design (信息设计) │
├─────────────────────────────────────────────────────┤
│                STRUCTURE PLANE                       │
│   Interaction Design (交互设计) │ Info Architecture   │
│                                │ (信息架构)          │
├─────────────────────────────────────────────────────┤
│                  SCOPE PLANE                         │
│  Functional Specs (功能规格) │ Content Requirements   │
│                              │ (内容需求)            │
├─────────────────────────────────────────────────────┤
│                STRATEGY PLANE                        │
│   Product Objectives (产品目标) │ User Needs (用户需求)│
└─────────────────────────────────────────────────────┘
        ▲ Abstract                    Concrete ▼
```

**The Five Planes in Detail**:

| Plane (层面) | Functionality Side (功能侧) | Information Side (信息侧) | Key Question (核心问题) |
|---|---|---|---|
| Strategy (战略层) | Product objectives (产品目标) | User needs (用户需求) | Why are we building this? (为什么要构建？) |
| Scope (范围层) | Functional specifications (功能规格) | Content requirements (内容需求) | What will we build? (构建什么？) |
| Structure (结构层) | Interaction design (交互设计) | Information architecture (信息架构) | How will it work? (如何运作？) |
| Skeleton (框架层) | Interface design (界面设计) | Navigation design (导航设计) | What goes where? (什么在哪里？) |
| Surface (表现层) | Sensory design (感知设计) | Sensory design (感知设计) | What does it look/feel like? (外观和感受如何？) |

**How to Apply**:
1. Start from the bottom (Strategy) and work upward
2. Complete each plane's core decisions before finalizing the plane above
3. Allow planes to overlap in time—begin upper-plane work before lower planes are fully complete
4. When problems appear at any level, trace them down to their originating plane
5. Use each plane's deliverables as communication artifacts for team alignment

---

### The Dual-Track Model (双轨模型)

**Purpose**: Recognizes that interactive products serve two distinct roles—as tools for accomplishing tasks (functionality) and as sources of information (content)—and that these require different but complementary design approaches.

**Components**:
1. **Functionality Track** (功能轨道): Treats the product as a tool. Concerned with tasks, processes, and system behavior. Draws from software engineering and interaction design traditions.
2. **Information Track** (信息轨道): Treats the product as a content medium. Concerned with meaning, findability, and comprehension. Draws from publishing, library science, and information architecture traditions.

**How to Apply**:
- For each plane, consciously address both the functionality and information dimensions
- A product heavy on functionality (e.g., a project management tool) still needs strong information architecture
- A product heavy on content (e.g., a news site) still needs thoughtful interaction design
- The tracks converge at the Surface Plane, where sensory design serves both equally

---

### The Overlapping Development Model (交叠开发模型)

**Purpose**: Prevents the waterfall trap of requiring each plane to be fully complete before starting the next, while still maintaining the structural dependency between planes.

**Rule**: Work on each plane should **finish** before work on the next plane **finishes**—not before it **starts**.

**How to Apply**:
- Begin upper-plane exploration while lower-plane work is still in progress
- Use lower-plane decisions to constrain upper-plane options progressively
- When upper-plane work reveals issues with lower-plane decisions, iterate
- Ensure the "shape of the foundation" is known before "building the roof"

---

## Design Principles (设计原则)

1. **Conscious Intent** (有意识的意图): Everything the user experiences should be the result of a conscious decision. No element should exist by accident or default. Audit every screen element and ask: "Why is this here? What purpose does it serve?"

2. **User-Centered Foundation** (以用户为中心的基础): Begin every project by understanding who your users are and what they need. User research is not optional—it is the foundation upon which all other decisions rest. Products built on assumptions about users rather than evidence from users are structurally unsound.

3. **Bottom-Up Integrity** (自底向上的完整性): Do not design surfaces before defining skeletons, skeletons before structures, structures before scope, or scope before strategy. Each layer must have a solid foundation. When pressed for time, simplify each layer rather than skipping it entirely.

4. **Balance Business and User Goals** (平衡商业目标与用户目标): Product objectives and user needs are equally important. A product that meets business goals but frustrates users will fail. A product that delights users but serves no business purpose will be defunded. The sweet spot is where both align.

5. **Specificity in Requirements** (需求的明确性): Requirements should be positive (describe what the system will do), specific (remove ambiguity), non-subjective (use objective criteria), and falsifiable (possible to verify fulfillment). Vague requirements produce vague products.

6. **Structure Before Surface** (结构先于表现): Visual design problems often originate in structural or strategic failures. A beautiful interface built on a confusing information architecture will still confuse users. Diagnose problems at their source, not at their symptoms.

7. **Convention Over Innovation** (惯例优于创新): Leverage established design patterns and user expectations. Innovation should be reserved for areas where it creates genuine value. Unfamiliar patterns impose cognitive costs on users.

8. **Navigation as Wayfinding** (导航即寻路): Navigation must answer three questions at all times: Where am I? Where can I go? How do I get back? If any page fails this test, navigation is broken.

9. **Contrast for Hierarchy** (通过对比建立层级): Visual hierarchy is established through contrast—size, color, weight, and spacing. Without clear contrast, all elements appear equally important, leaving users without guidance.

10. **Internal Consistency** (内部一致性): Consistent patterns across the product build user confidence and reduce learning curves. When users learn how one part of the product works, that knowledge should transfer to every other part.

11. **Cross-Functional Communication** (跨职能沟通): The Five Planes model is as much a communication tool as a design tool. Use the vocabulary of the planes to align team members from different disciplines—engineering, design, marketing, content, business—on a shared understanding of the product.

12. **Iterative Refinement** (迭代优化): UX design is never "done." The five planes provide a framework for continuous evaluation and improvement. As users, technologies, and business contexts evolve, revisit each plane to ensure continued alignment.

---

## Practical Application Guide (实践应用指南)

### When to Use This Knowledge (何时使用)

- **Starting a new product** (启动新产品): Use the Five Planes as a project planning framework. Work through each plane sequentially to ensure no aspect of UX is overlooked.
- **Diagnosing product problems** (诊断产品问题): When users struggle, trace the problem to its originating plane. A confusing layout (skeleton) may be caused by unclear information architecture (structure) or undefined user needs (strategy).
- **Redesigning an existing product** (重新设计现有产品): Evaluate the current product against each plane. Identify which planes are strong and which are weak. Prioritize improvements at the lowest plane where problems exist.
- **Communicating with stakeholders** (与利益相关者沟通): Use the Five Planes vocabulary to explain design decisions in terms that non-designers can understand. "We need to resolve our strategy before debating the visual design" is clearer and more persuasive than technical design jargon.
- **Onboarding new team members** (新成员入职): The Five Planes model provides a rapid overview of the UX discipline and how different roles contribute to the overall product experience.

### Scenario Applications (场景应用)

| Scenario (场景) | Planes to Focus On (重点层面) | Actions (行动) |
|---|---|---|
| "Users can't find what they're looking for" | Structure, Skeleton | Audit IA, test navigation, review sitemaps |
| "We're building too many features" | Strategy, Scope | Revisit product objectives, prioritize against user needs |
| "The product looks inconsistent" | Surface, Skeleton | Establish style guide, standardize component library |
| "Users abandon the checkout flow" | Structure, Skeleton | Map user flows, identify friction points, test interaction design |
| "Stakeholders disagree on direction" | Strategy | Align on product objectives and user needs before proceeding |
| "The redesign feels worse than the original" | All planes (bottom-up) | Audit each plane; likely a strategy or structure regression |

### Common Mistakes to Avoid (常见错误)

- **Jumping to Surface** (直接跳到表现层): Starting with visual design before defining strategy, scope, or structure. Beautiful interfaces built on weak foundations will fail.
- **Ignoring the Information Track** (忽略信息轨道): Focusing only on functionality while neglecting content strategy, information architecture, and content requirements.
- **Waterfall Rigidity** (瀑布式僵化): Insisting on completing one plane entirely before starting any work on the next. The planes should overlap; flexibility is essential.
- **Specs as Bureaucracy** (把规格文档当作行政流程): Creating massive specification documents that nobody reads. Specs should be lightweight, living documents focused on clarity and accuracy, not volume.
- **Assuming User Needs** (假设用户需求): Substituting stakeholder opinions for user research. The most productive source for requirements is always the users themselves.
- **Treating Planes as Silos** (将层面视为孤岛): Handing off work between planes without cross-plane communication. Decisions at every plane affect every other plane; continuous dialogue is essential.

### Project Checklist (项目清单)

**Strategy Plane (战略层)**:
- [ ] Product objectives are documented and measurable
- [ ] Success metrics are defined for each objective
- [ ] User research has been conducted (not assumed)
- [ ] User segments are identified and documented
- [ ] Personas are created for key user segments
- [ ] Product objectives and user needs are explicitly balanced

**Scope Plane (范围层)**:
- [ ] Functional specifications are written (positive, specific, non-subjective)
- [ ] Content requirements are cataloged with purpose and source
- [ ] Requirements are prioritized against strategic objectives
- [ ] Scenarios are used to validate requirements against personas
- [ ] Competitive analysis has informed feature decisions
- [ ] Scope is explicitly bounded—what is NOT included is documented

**Structure Plane (结构层)**:
- [ ] Information architecture is documented (sitemap or equivalent)
- [ ] User flows are mapped for primary tasks
- [ ] Conceptual models are defined for complex interactions
- [ ] Error states and recovery paths are designed
- [ ] Organizational schemes are tested with users (card sorting / tree testing)
- [ ] Controlled vocabularies are established for consistent labeling

**Skeleton Plane (框架层)**:
- [ ] Wireframes are created for all key screens
- [ ] Navigation system answers: Where am I? Where can I go? How to get back?
- [ ] Interface elements have clear affordances
- [ ] Information hierarchy is evident in layout
- [ ] Wireframes have been tested with users
- [ ] Established conventions are leveraged where appropriate

**Surface Plane (表现层)**:
- [ ] Visual design supports (not contradicts) skeleton arrangement
- [ ] Style guide is documented (colors, typography, spacing, components)
- [ ] Contrast is used effectively for visual hierarchy
- [ ] Internal consistency is maintained across all screens
- [ ] Accessibility requirements are met (color contrast, text size, etc.)
- [ ] Design comps have been tested with users for attention flow

---

## Key Quotes (关键引用)

> "Everything the user experiences should be the result of a conscious decision on your part."
> — Jesse James Garrett, Chapter 1

> "The user experience development process is all about ensuring that no aspect of the user's experience with your site happens without your conscious, explicit intent. This means taking into account every possibility of every action the user is likely to take and understanding the user's expectations at every step of the way through that process."
> — Jesse James Garrett, Chapter 1

> "The most common reason for the failure of a Web site is not technology. It's not user experience either. Web sites most often fail because—before the first line of code was written, the first pixel was pushed, or the first server was installed—nobody bothered to answer two very basic questions: What do we want to get out of this product? What do our users want to get out of it?"
> — Jesse James Garrett, Chapter 3

> "Even the best content and the most sophisticated technology won't help you balance those goals without a cohesive, consistent user experience to support it."
> — Jesse James Garrett, Chapter 1

> "It's not about volume or detail. It's about clarity and accuracy. Specs don't have to embody every aspect of the product—just the ones that need definition to avoid confusion in the design and development process."
> — Jesse James Garrett, Chapter 4

> "A better approach is to have work on each plane finish before work on the next can finish."
> — Jesse James Garrett, Chapter 2

> "Sometimes the things people say they want are not the things they actually want."
> — Jesse James Garrett, Chapter 4

> "The correct product form is never determined by 'functionality' alone—it should be determined by 'users' own psychological feelings and behaviors.'"
> — Jesse James Garrett (paraphrased from Chinese edition commentary)

---

## Glossary of Key Terms (关键术语表)

| English Term | Chinese Term | Definition |
|---|---|---|
| User Experience (UX) | 用户体验 | How a product behaves and is used in the real world; the totality of a user's interaction with a product |
| User-Centered Design (UCD) | 以用户为中心的设计 | A design philosophy that grounds all decisions in knowledge of the user's needs, goals, and context |
| Persona | 人物角色 | A fictional character representing a key user segment, used to make user needs concrete and actionable |
| Scenario | 场景故事 | A short narrative describing how a persona might go about fulfilling a user need |
| Wireframe | 线框图 | A schematic page layout showing placement of elements without visual styling |
| Sitemap | 站点地图 | A visual diagram showing the hierarchy and relationships between pages or content areas |
| Affordance | 可供性/操作暗示 | A visual cue that communicates how an interface element can be used |
| Conceptual Model | 概念模型 | A mental framework that helps users understand how a system works |
| Card Sorting | 卡片分类 | A user research technique where participants organize content into groups that make sense to them |
| Tree Testing | 树状测试 | A usability technique for evaluating the findability of topics within an information architecture |
| Design Comp | 设计稿 | A full-fidelity mockup representing the final visual appearance of a screen |
| Style Guide | 样式指南 | Documentation of visual standards (colors, fonts, spacing) ensuring design consistency |
| Feature Creep | 功能蔓延 | The uncontrolled expansion of product features beyond the original scope |
| Success Metric | 成功指标 | A quantifiable measure used to evaluate whether a product objective has been achieved |
| Controlled Vocabulary | 受控词汇 | A standardized set of terms used consistently throughout a product for labeling and categorization |

---

## Cross-References (交叉引用)

### Related to: "Don't Make Me Think" by Steve Krug
- **Connection**: Krug's work operates primarily at the **Skeleton and Surface Planes** of Garrett's model. Krug's usability principles (scanning, satisficing, visual hierarchy, conventions) are practical implementations of Garrett's skeleton and surface concepts.
- **Complementarity**: Garrett provides the strategic and structural foundation that Krug assumes. Together, they cover the full spectrum from "why and what are we building?" (Garrett) to "how do we make each screen instantly usable?" (Krug).
- **共同点**: 两者都强调以用户为中心的设计和有意识的决策，但 Garrett 提供全局框架，Krug 聚焦于可用性细节。

### Related to: "The Design of Everyday Things" by Don Norman
- **Connection**: Norman's concepts of **affordances** (可供性), **signifiers** (标识), **conceptual models** (概念模型), and **feedback** (反馈) directly inform Garrett's Structure and Skeleton Planes. Norman's theory of human cognition provides the psychological grounding for Garrett's practical framework.
- **Complementarity**: Norman explains *why* certain designs work (cognitive science); Garrett provides *where* in the design process those principles should be applied (the Five Planes). Norman's seven stages of action model maps to Garrett's interaction design component.
- **共同点**: 两者都认为好的设计应该是不言自明的，并都强调概念模型在交互设计中的核心作用。

### Related to: "About Face" by Alan Cooper
- **Connection**: Cooper's Goal-Directed Design methodology closely parallels Garrett's Strategy Plane, particularly in the use of **personas** and the emphasis on understanding user goals before defining features. Cooper's interaction design patterns provide detailed implementations for Garrett's Structure and Skeleton Planes.
- **Complementarity**: Garrett provides the overall architectural framework; Cooper provides the detailed interaction design methodology and pattern library. Together, they offer both the strategic overview and the tactical depth needed for comprehensive UX design.
- **共同点**: 两者都强调在开始设计之前深入理解用户目标的重要性，并都使用人物角色作为核心设计工具。

---

## Summary (总结)

Jesse James Garrett's *The Elements of User Experience* remains one of the most important and widely referenced works in UX design, not because it introduces complex new theories, but because it brings extraordinary clarity and structure to an inherently complex, multidisciplinary field. The Five Planes Model—Strategy, Scope, Structure, Skeleton, Surface—provides a universal framework for thinking about user experience that scales from individual feature design to enterprise platform architecture. Its greatest strength lies in its simplicity: by decomposing UX into five distinct but interdependent layers, it gives teams of any composition a shared vocabulary and a systematic method for ensuring that no critical dimension of the user experience is overlooked.

The book's dual-track insight—that every interactive product simultaneously serves as both a functional tool and an information medium—resolves what was historically a source of confusion and conflict in the web design community. By explicitly acknowledging and structuring both dimensions, Garrett provides a framework that is genuinely comprehensive rather than biased toward either the engineering or editorial perspective. This balanced approach has proven remarkably durable, remaining applicable as the field has expanded from websites to mobile apps, IoT, voice interfaces, and beyond.

Perhaps most importantly, the book embodies a philosophy of **intentionality** (有意识的设计意图). Its central message—that everything the user experiences should be the result of a conscious decision—is both an aspiration and an accountability standard. The Five Planes model does not tell teams what to decide; it tells them what they need to decide, ensuring that critical questions are asked and answered before they become costly problems. For anyone building interactive products, this book provides the conceptual foundation upon which all other UX knowledge can be organized and applied.

---

---

## Five Planes Quick Reference Card (五层模型速查卡)

| Plane | Core Question | Key Activities | Primary Deliverables |
|---|---|---|---|
| **Strategy** (战略层) | Why build this? | User research, stakeholder interviews, competitive analysis | Product objectives document, persona profiles, success metrics |
| **Scope** (范围层) | What to build? | Requirements gathering, feature prioritization, scenario writing | Functional specifications, content requirements list, feature priority matrix |
| **Structure** (结构层) | How will it work? | IA design, interaction flow design, conceptual modeling | Sitemaps, user flow diagrams, conceptual models |
| **Skeleton** (框架层) | What goes where? | Wireframing, navigation design, layout planning | Wireframes, navigation schemas, annotated page layouts |
| **Surface** (表现层) | What does it look like? | Visual design, style definition, accessibility testing | Design comps, style guide, component library |

---

*This knowledge file synthesizes information from Jesse James Garrett's "The Elements of User Experience: User-Centered Design for the Web and Beyond" (2nd Edition, 2010), supplemented by official publisher excerpts, academic summaries, and industry analyses.*
