# Don't Make Me Think: A Common Sense Approach to Web Usability

> **Author**: Steve Krug
> **Original Title**: Don't Make Me Think: A Common Sense Approach to Web Usability
> **First Published**: 2000 (1st ed.), 2005 (2nd ed.), 2013 (3rd ed. "Revisited")
> **Publisher**: New Riders Press / Pearson Education
> **ISBN**: 978-0-321-96551-6 (3rd edition)
> **Pages**: 216
> **Category**: Usability / Web Design / Human-Computer Interaction (可用性 / 网页设计 / 人机交互)
> **Reading Date**: 2026-02-18

---

## Core Thesis (核心论点)

Steve Krug's *Don't Make Me Think* is a foundational text in the field of web usability and user experience design. The book's central argument is deceptively simple yet profoundly impactful: a good website, application, or digital product should allow users to accomplish their intended tasks as easily and directly as possible, requiring minimal cognitive effort. The ideal user experience is one that is **self-evident** (不言自明的), where the user instantly understands purpose and function, or at minimum **self-explanatory** (不言自喻的), where only a small amount of thought bridges the gap to comprehension. Every moment a user spends thinking about the interface—rather than their actual goal—is wasted cognitive energy that depletes their patience and trust.

The book's enduring relevance (it has sold over 700,000 copies across three editions) stems from its grounding in human psychology rather than technology. As Krug emphasizes, "usability is about people and how they understand and use things, not about technology." Since the human brain's capacity for processing information doesn't change from year to year, the principles in this book remain applicable regardless of whether the interface is a desktop website from 2000, a mobile app, or any future digital product. The constraints of technology evolve rapidly, but the cognitive tendencies of users—scanning rather than reading, satisficing rather than optimizing, muddling through rather than studying instructions—are constants.

What makes this book uniquely effective is that it practices what it preaches. Krug deliberately designed the book to be short, profusely illustrated, and written in an accessible, witty tone—readable in a two-hour airplane flight. This meta-application of its own principles allowed usability concepts to permeate beyond design departments and reach executives, developers, marketers, and anyone involved in building digital products. The book is not merely a technical manual but a tool of cultural persuasion, shifting organizations toward evidence-based, user-centered design thinking (以用户为中心的设计思维).

---

## Key Concepts Overview (核心概念总览)

| Concept (概念) | Definition (定义) | Application (应用) |
|---|---|---|
| Don't Make Me Think (别让我思考) | Design should be self-evident, requiring zero cognitive effort to understand | Eliminate ambiguity in buttons, links, labels, and navigation |
| Scanning vs. Reading (扫描而非阅读) | Users scan pages like billboards at 60 mph, not reading word by word | Design for scannability: headings, bullets, visual hierarchy |
| Satisficing (满意即可) | Users choose the first reasonable option, not the optimal one | Make important paths visually prominent; minimize choices |
| Muddling Through (摸索前行) | Users learn by doing, not by reading instructions | Make interfaces intuitive; eliminate reliance on instructions |
| Mindless Clicks (无需思考的点击) | Click quality matters more than click quantity | Each click should be obvious and confident, not anxiety-inducing |
| Omit Needless Words (省略多余文字) | Ruthlessly cut content: half, then half again | Remove happy talk, unnecessary instructions, and filler text |
| Trunk Test (后备箱测试) | Landing on any random page, can you immediately orient yourself? | Every page must answer: Where am I? What site? What sections? |
| Reservoir of Goodwill (善意储备) | Users arrive with finite patience; friction depletes it | Respect user time; avoid unnecessary barriers and frustrations |
| Billboard Design (广告牌设计) | Treat web pages like billboards—communicate at a glance | Use visual hierarchy, clear sections, and obvious clickability |
| Convention over Innovation (惯例优于创新) | Follow established web patterns unless innovation clearly adds value | Use standard layouts, familiar icons, and expected label text |

---

## Chapter-by-Chapter Key Concepts (逐章核心概念)

### Chapter 1: Don't Make Me Think! (别让我思考！)
**Krug's First Law of Usability (Krug 可用性第一定律)**

**Core Idea**: The overriding principle of web usability is that pages should be self-evident—users should "get it" without having to think.

**Key Points**:
- Every question mark that pops into a user's mind adds to their **cognitive workload** (认知负荷), no matter how brief. Even split-second hesitations ("Is this clickable?" "What does this label mean?") accumulate into frustration.
- Self-evident design means an average user can look at a page and understand its purpose and how to use it **without any thought**. When complexity makes this impossible, the fallback standard is self-explanatory design, requiring only minimal thought.
- Common causes of "thinking": ambiguous link text, unclear button states, jargon or clever-but-confusing marketing language, non-obvious interactive elements.
- Use **obvious, universally understood words** instead of industry jargon or internal terminology. "Jobs" is better than "Employment Opportunities"; "Search" is better than "Quick Find."

**Actionable Takeaway**: For every design element, ask: "Could someone unfamiliar with this product understand it instantly?" If the answer is no, simplify until it is yes.

---

### Chapter 2: How We Really Use the Web (我们真正如何使用网络)
**Scanning, Satisficing, and Muddling Through (扫描、满意即可、摸索前行)**

**Core Idea**: Users behave nothing like designers imagine—they scan, guess, and improvise rather than reading, analyzing, and learning.

**Key Points**:
- **Fact of Life #1 — We scan, we don't read (我们扫描，不阅读)**: Users are on a mission, motivated to save time. They approach web pages like a "billboard going by at 60 miles an hour," quickly scanning for keywords, headings, and visual cues relevant to their task while ignoring large text blocks.
- **Fact of Life #2 — We satisfice, we don't optimize (我们满意即可，不追求最优)**: Borrowed from economist Herbert Simon, this describes choosing the first reasonable option rather than continuing to search for the best one. This happens because users are in a hurry, the penalty for guessing wrong is low (just a back-button click), and exhaustive evaluation may not improve outcomes.
- **Fact of Life #3 — We muddle through, we don't figure it out (我们摸索前行，不去弄明白)**: Most users don't read instructions or try to understand underlying mechanics. They jump in, try things, and once they find a method that works—even if inefficient—they stick with it.

**Actionable Takeaway**: Design for the user who is scanning, guessing, and in a hurry—not for the careful, methodical reader you wish they were.

---

### Chapter 3: Billboard Design 101 (广告牌设计入门)
**Designing for Scanning, Not Reading (为扫描而设计，而非阅读)**

**Core Idea**: Since users scan like they're passing billboards, pages must communicate effectively at a glance through visual structure and hierarchy.

**Key Points**:
- **Create a clear visual hierarchy (建立清晰的视觉层次)**:
  - **Prominence** (突出): More important items should be larger, bolder, in distinctive colors, or surrounded by whitespace.
  - **Grouping** (分组): Logically related items should be visually grouped together (under same heading, similar style, or defined area).
  - **Nesting** (嵌套): Show what's part of what through visual indentation and containment.
- **Break pages into clearly defined areas (将页面分为清晰区域)**: Distinct visual zones (navigation, main content, sidebar) let users quickly parse the page and decide which areas are relevant.
- **Make clickable elements obviously clickable (让可点击元素明显可点击)**: A user should never waste even a millisecond wondering whether something is interactive.
- **Leverage conventions (利用惯例)**: Established web patterns (logo top-left, navigation top/left, search top-right) tap into existing user knowledge and eliminate learning curves. "Conventions only become conventions if they work."
- **Minimize noise (减少噪音)**: Visual noise includes "shouting" (too many elements competing for attention), disorganization, and clutter. Reduce it to let essential content stand out.

**Actionable Takeaway**: Design every page as if the user will see it for only 3 seconds. Use headings, bullet points, short paragraphs, and clear visual hierarchy to communicate key information at a glance.

---

### Chapter 4: Animal, Vegetable, or Mineral? (动物、蔬菜还是矿物？)
**Why Users Like Mindless Choices (为什么用户喜欢无需思考的选择)**

**Core Idea**: The number of clicks doesn't matter—what matters is that each click is an obvious, confident, "mindless" choice.

**Key Points**:
- **Krug's Second Law of Usability (第二定律)**: "It doesn't matter how many times I have to click, as long as each click is a mindless, unambiguous choice."
- Users tolerate longer click sequences when each step provides a clear **scent of information** (信息气味)—confidence that they're on the right path toward their goal.
- The real metric is not click count but the **amount of thought required** and the **degree of uncertainty** about whether they're making the right choice.
- When faced with ambiguous choices, users lose confidence, become anxious, and are more likely to abandon the task.
- Sacrificing minor consistency for greater clarity is acceptable. If being slightly inconsistent makes something clearer, choose clarity.

**Actionable Takeaway**: Break complex processes into a series of simple, obvious steps. Ensure link text and button labels accurately describe their destinations and actions.

---

### Chapter 5: Omit Needless Words (省略多余文字)
**The Art of Not Writing for the Web (网络不写作的艺术)**

**Core Idea**: Ruthlessly cut all unnecessary text to reduce noise, elevate useful content, and shorten pages.

**Key Points**:
- **Krug's Third Law of Usability (第三定律)**: "Get rid of half the words on each page, then get rid of half of what's left."
- **"Happy talk must die" (废话必须消亡)**: Introductory, welcoming, or self-congratulatory promotional text conveys no useful information and is universally ignored by task-oriented users.
- **"Instructions must die" (说明必须消亡)**: The goal should be to make interfaces so self-explanatory that instructions become redundant. When instructions are absolutely necessary: make them **brief** (bare minimum), **timely** (exactly where needed), and **unavoidable** (formatted to be noticed).
- Benefits of aggressive content reduction:
  - Reduces overall page noise level (降低页面噪音)
  - Makes useful content more prominent (突出有用内容)
  - Shortens pages to show more content without scrolling (缩短页面长度)

**Actionable Takeaway**: For every piece of text, ask: "Does this directly help the user accomplish their task?" If not, remove it. Treat brevity as a form of respect for the user's time.

---

### Chapter 6: Street Signs and Breadcrumbs (路标与面包屑)
**Designing Navigation (设计导航)**

**Core Idea**: Web navigation must compensate for the lack of physical cues in digital space by providing constant orientation and wayfinding tools.

**Key Points**:
- Navigating a website is inherently harder than navigating physical space because there's no natural sense of **scale** (how big is the site?), **direction** (forward or sideways?), or **location** (where am I relative to everything else?).
- **Persistent navigation (持久导航)**: The main navigation bar should appear consistently on almost every page, serving as the user's primary orientation tool.
- **Page names (页面名称)**: Every page needs a prominent name that matches the link text the user clicked. This correspondence provides immediate confirmation of correct navigation.
- **"You are here" indicators ("你在这里"指示器)**: The user's current location should be clearly marked in navigation through highlighting, bolding, or color change.
- **Breadcrumbs (面包屑导航)**: Show the path from homepage to current location, illustrating hierarchical position and enabling one-click navigation upward.
- **Search (搜索)**: A persistent, easily accessible search box serves users who prefer searching over browsing.
- **The Trunk Test (后备箱测试)**: For any page (except homepage and forms), you should be able to answer these questions immediately:
  1. What site is this? (Site ID / 网站标识)
  2. What page am I on? (Page name / 页面名称)
  3. What are the major sections? (Sections / 主要栏目)
  4. What are my options at this level? (Local navigation / 本地导航)
  5. Where am I in the scheme of things? ("You are here" / 位置指示)
  6. How can I search? (Search / 搜索)

**Actionable Takeaway**: Apply the Trunk Test to every page of your site. If you can't instantly answer all six questions, your navigation needs improvement.

---

### Chapter 7: The Big Bang Theory of Web Design (网页设计的大爆炸理论)
**The Importance of Getting People Off on the Right Foot (首页的重要性)**

**Core Idea**: The first few seconds on a homepage are critical—it must instantly orient users by communicating what the site is, what it offers, and why they should stay.

**Key Points**:
- The homepage must answer **four fundamental questions** at a glance:
  1. **What is this?** (Site identity and mission / 网站身份与使命)
  2. **What do they have here?** (Overview of content/services / 内容/服务概览)
  3. **What can I do here?** (Key functionality / 主要功能)
  4. **Why should I be here and not somewhere else?** (Value proposition / 价值主张)
- A well-crafted **tagline** (标语) near the site ID is one of the most effective tools for answering these questions.
- The homepage serves as the **cognitive map room** (认知地图室) for the entire site. A confusing homepage creates a flawed mental model that poisons the entire subsequent experience.
- Homepage design challenges: it must accommodate site identity, navigation, search, content teasers, feature highlights, shortcuts, registration/login, and various stakeholder priorities—often resulting in an overloaded compromise.
- Key homepage components:
  - Clear entry points (Where do I start? 从哪里开始？)
  - Prominent but terse welcome blurb (简洁的欢迎语)
  - Tagline near the site ID (标语)
  - Search, browse, and "best stuff" pathways (搜索、浏览、精选通道)

**Actionable Takeaway**: Test your homepage with someone who has never seen your site. If they can't explain what the site does and where to start within 10 seconds, redesign it.

---

### Chapter 8: "The Farmer and the Cowman Should Be Friends" (农夫与牧人应该做朋友)
**Why Most Arguments About Usability Are a Waste of Time (为什么大多数关于可用性的争论都是浪费时间)**

**Core Idea**: Internal design debates are often unproductive "religious wars" that can be resolved only through user testing, not opinion.

**Key Points**:
- Design teams often engage in subjective debates about what users prefer (e.g., "Do users like pulldown menus?" "Should we use tabs?"). These debates are rarely productive because there is no "average user"—all web users are unique and all web use is fundamentally idiosyncratic (个性化的).
- The solution to design disagreements is not more argument but **more testing**. Observing real users provides objective evidence that transcends individual opinion.
- "The antidote for religious debates is testing" (测试是解决信仰之争的解药).
- Everyone on the team—designers, developers, product managers, executives—carries assumptions about user behavior that are often wrong. Only direct observation can reveal reality.

**Actionable Takeaway**: When the team disagrees about a design decision, stop debating and schedule a quick usability test. Let user behavior, not personal opinions, guide the decision.

---

### Chapter 9: Usability Testing on 10 Cents a Day (一天十美分的可用性测试)
**Keeping Testing Simple—So You Do Enough of It (保持测试简单——这样你才会做足够多的测试)**

**Core Idea**: Usability testing should be cheap, simple, and routine—test with 3 users monthly rather than waiting for a perfect, expensive study.

**Key Points**:
- **The biggest barrier** to testing is the perception that it's expensive and complex. Krug's "discount testing" model dismantles this barrier.
- **Test early and often**: Testing one user at the start is better than testing fifty near the end.
- **Three users per month** is sufficient. The goal is not statistical validation but identifying the most serious, recurring issues—the "low-hanging fruit" (容易解决的问题).
- "You can find more problems in half a day than you can fix in a month."
- **Test session structure** (测试会话结构):
  1. **Welcome** (欢迎): Explain the process, put the participant at ease
  2. **Background questions** (背景问题): Age, occupation, tech-savviness
  3. **Homepage tour** (首页导览): First impressions, what they notice
  4. **Task performance** (任务执行): Core test—observe them completing real tasks while thinking aloud
  5. **Probing and wrap-up** (追问与总结): Clarifying questions about behavior
- Distinguish **usability testing** (observing behavior / 观察行为) from **focus groups** (gathering opinions / 收集意见). Behavior provides direct evidence; opinions can be misleading.
- After reviewing recordings, identify the **top 3 usability problems** and prioritize fixes by severity.
- **"Focus ruthlessly on fixing the most serious problems first" (毫不留情地优先修复最严重的问题).**
- When fixing issues, resist the impulse to add more (instructions, explanations). Often the right solution is to **simplify, clarify, or remove** elements.

**Actionable Takeaway**: Schedule monthly testing with 3 participants. Keep it simple so you actually do it. "Keep it simple, so you'll keep doing it."

---

### Chapter 10: Mobile: It's Not Just a City in Alabama Anymore (移动端：不仅仅是一个地名)
**Welcome to the 21st Century (欢迎来到21世纪)**

**Core Idea**: Core usability principles remain the same for mobile, but the constraints of smaller screens and distracted contexts demand even greater rigor.

**Key Points**:
- Mobile screens limit available space, requiring difficult **tradeoffs about what to prioritize** (关于优先级的艰难取舍).
- **Affordances work differently on mobile** (移动端的功能可见性不同): No hover states exist on touchscreens, so designers must provide clear visual cues for interactivity without relying on mouse-over feedback.
- Buttons and links must be **large enough to be easily tapped** (足够大以便轻松点击)—"touch-friendly" design.
- Content must be **even more ruthlessly prioritized** (更加无情地精简内容) on mobile than on desktop.
- **Performance matters more** (性能更重要): Slow load times on mobile connections deplete user patience rapidly.
- Modern responsive/adaptive frameworks make it feasible to create **one scalable design** rather than maintaining separate mobile and desktop sites.
- All core usability principles (scanning, satisficing, mindless clicks) apply with even greater force on mobile because users are often distracted, on the go, and using one hand.

**Actionable Takeaway**: Test your designs on actual mobile devices. Ensure all interactive elements are easily tappable, content is ruthlessly prioritized, and pages load quickly.

---

### Chapter 11: Usability as Common Courtesy (可用性即基本礼貌)
**Why Your Web Site Should Be a Mensch (为什么你的网站应该做个好人)**

**Core Idea**: Every user arrives with a finite "reservoir of goodwill" that is depleted by friction and replenished by thoughtful design.

**Key Points**:
- **The Reservoir of Goodwill (善意储备)**: Users begin each visit with a half-full reservoir of patience and tolerance. Every frustration—large or small—drains it. When the reservoir is empty, users leave.
- **Things that diminish goodwill (消耗善意的事情)**:
  - Hiding important information (phone numbers, prices, shipping costs)
  - Punishing users for not doing things "your way" (e.g., rejecting phone numbers with dashes)
  - Asking for unnecessary personal information
  - Having an amateurish-looking site that erodes confidence
  - Forcing users through unnecessary steps or pages
  - Using "dark patterns" that manipulate or deceive
- **Things that increase goodwill (增加善意的事情)**:
  - Making it easy to find what users want
  - Telling users what they want to know (upfront pricing, clear policies)
  - Saving users steps wherever possible
  - Making it easy to recover from errors (容错设计)
  - Providing "creature comforts" (print-friendly pages, saved preferences)
  - Apologizing when you can't do what users want
- "The fact that the people who built the site didn't care enough to make things obvious—and easy—can erode our confidence in the site and the organization behind it."

**Actionable Takeaway**: Audit your site for "goodwill drains." Fix the most egregious friction points first. Treat every user interaction as an opportunity to demonstrate respect.

---

### Chapter 12: Accessibility and You (无障碍设计与你)
**Just When You Think You're Done... (当你以为完成了的时候...)**

**Core Idea**: Web accessibility is not just a legal requirement—it's "profoundly the right thing to do" because of the extraordinary positive impact it has on people's lives.

**Key Points**:
- Krug makes both a **moral argument** (道德论据) and a **practical argument** (实践论据) for accessibility.
- **Moral**: "How many opportunities do we have to dramatically improve people's lives just by doing our job a little better?" Accessible design can be life-changing for people with disabilities.
- **Practical**: Many steps that solve general usability problems—clear hierarchies, scannable text, obvious links—**inherently improve accessibility** (天然提升无障碍性). Good usability and good accessibility are deeply aligned.
- **Inclusive design** (包容性设计): A single design can serve diverse users without compromising functionality for anyone. Krug uses the example of cab signage with both text and embossed Braille.
- Key accessibility actions:
  - Add proper alt text to images
  - Use semantic HTML (headings, lists, landmarks)
  - Ensure sufficient color contrast
  - Make forms accessible with proper labels
  - Test with screen readers
- Screen reader users are scanners too—they listen to the first few words of a link or line before skipping forward, often at high speech rates.

**Actionable Takeaway**: Start with the basics: alt text, heading structure, form labels, and color contrast. Test with accessibility tools regularly. Improving usability for everyone simultaneously improves accessibility.

---

### Chapter 13: Guide for the Perplexed (困惑者指南)
**Making Usability Happen Where You Live (在你的环境中推动可用性)**

**Core Idea**: Getting organizational buy-in for usability requires strategy—involve stakeholders early and let testing results speak for themselves.

**Key Points**:
- In most organizations, individual contributors are "a very small cog in a huge collection of cogs." Making usability happen requires political skill alongside design skill.
- **Get your boss to watch a usability test** (让你的老板观看可用性测试). Direct observation of user struggles is more persuasive than any report or presentation.
- **Test a competitor's product** and share the results. Everyone is interested in the competition, and this demonstrates testing's value without internal politics.
- **Understand your work from others' perspectives** (从他人视角理解你的工作) to better communicate the business value of usability.
- Involve management in usability efforts **from the beginning**, not just at the end. Early involvement allows corrections at more cost-effective stages.
- A UX designer's role should be **sharing specialized knowledge**, not dictating how things should be done. "Your primary role should be to share what you know, not to tell people how things should be done."

**Actionable Takeaway**: Don't fight organizational resistance with arguments—fight it with evidence. Schedule a test, invite stakeholders to observe, and let the results create advocates.

---

## Key Frameworks and Models (关键框架与模型)

### Krug's Three Laws of Usability (Krug 可用性三定律)

**Purpose**: Provide the fundamental governing principles for all usability decisions.

| Law | Statement | Core Concept |
|-----|-----------|--------------|
| **First Law** | "Don't make me think!" | Design should be self-evident, requiring zero cognitive effort (零认知负荷) |
| **Second Law** | "It doesn't matter how many times I have to click, as long as each click is a mindless, unambiguous choice." | Click quality > click quantity (点击质量 > 点击数量) |
| **Third Law** | "Get rid of half the words on each page, then get rid of half of what's left." | Radical brevity; eliminate all non-essential text (极致简洁) |

**How to Apply**:
1. Use the First Law as the **ultimate tie-breaker** in any design debate
2. Apply the Second Law when designing multi-step processes—ensure each step feels confident
3. Apply the Third Law during content review—be ruthless about cutting words

---

### The Three Facts of Life (用户行为三大事实)

**Purpose**: Correct designers' false assumptions about user behavior.

| Fact | Reality | Implication |
|------|---------|-------------|
| **#1: We scan** | Users scan like reading a billboard at 60 mph | Design for scannability with headings, bullets, and hierarchy |
| **#2: We satisfice** | Users pick the first reasonable option | Make key paths visually dominant; reduce option overload |
| **#3: We muddle through** | Users learn by doing, not reading instructions | Make interfaces intuitive; eliminate dependence on instructions |

---

### The Trunk Test (后备箱测试)

**Purpose**: Evaluate whether any page provides adequate wayfinding and orientation.

**Method**: Imagine being blindfolded, driven to a random page of the website, and opening your eyes. You should immediately be able to answer:

1. **What site is this?** → Site ID visible (网站标识可见)
2. **What page am I on?** → Page name prominent (页面名称突出)
3. **What are the major sections?** → Global navigation visible (全局导航可见)
4. **What are my options at this level?** → Local navigation clear (本地导航清晰)
5. **Where am I in the scheme of things?** → "You are here" indicator present (位置指示存在)
6. **How can I search?** → Search box accessible (搜索框可及)

**How to Apply**: Print random pages from your site. Hand them to someone unfamiliar with the site. Ask them to point out the answers to each question. If they can't, fix the navigation.

---

### The Reservoir of Goodwill (善意储备模型)

**Purpose**: Understand and manage user patience as a finite, measurable resource.

**Components**:
- **Starting level**: Users arrive with a half-full reservoir (varies by context, urgency, and prior experience with the brand)
- **Drains** (消耗因素): Hidden information, unnecessary steps, punitive form validation, asking for unnecessary data, amateurish design, slow performance
- **Fills** (补充因素): Clear information, saved steps, easy error recovery, thoughtful features, honest communication, fast performance
- **Depletion = Abandonment** (耗尽 = 流失): When the reservoir empties, the user leaves—often permanently

**How to Apply**: Audit each user journey step-by-step. For every step, ask: "Does this drain or fill the user's goodwill?" Eliminate drains; add fills.

---

### Billboard Design Framework (广告牌设计框架)

**Purpose**: Create pages that communicate effectively at a glance.

**Five Strategies**:
1. **Create clear visual hierarchy** (清晰的视觉层次) — Prominence, grouping, nesting
2. **Break into defined areas** (分区明确) — Distinct zones for navigation, content, sidebar
3. **Make clickability obvious** (明确可点击性) — Clear visual cues for interactive elements
4. **Leverage conventions** (利用惯例) — Follow established web patterns
5. **Minimize noise** (减少噪音) — Remove clutter, busy-ness, and competing elements

---

## Design Principles (设计原则)

1. **Self-Evidence Over Cleverness (自明优于巧妙)**: Choose clarity over creativity. A clear, conventional design beats a clever, confusing one every time. Users don't reward innovation that makes them think.

2. **Convention First, Innovation Second (惯例优先，创新其次)**: "As a rule, conventions only become conventions if they work." Follow established patterns unless your alternative is demonstrably and significantly better. "Sometimes time spent reinventing the wheel results in a revolutionary new rolling device. But sometimes it just amounts to time spent reinventing the wheel."

3. **Design for Scanning (为扫描而设计)**: "If users are going to treat our designs like billboards, then design great billboards." Use headings, short paragraphs, bullet points, and visual hierarchy to support rapid information extraction.

4. **Clarity Trumps Consistency (清晰胜过一致)**: When a small inconsistency makes something clearer, sacrifice consistency for clarity. The goal is understanding, not uniformity for its own sake.

5. **Omit Ruthlessly (无情省略)**: Every word, image, or element that doesn't directly serve the user's task is noise. "Happy talk must die. Instructions must die."

6. **Mindless Navigation (无需思考的导航)**: Each click, tap, or swipe should feel obvious and confident. Users should never feel anxious about whether they made the right choice.

7. **Test, Don't Argue (测试，不争论)**: When in doubt, test with real users. "Testing reminds you that not everyone thinks the way you do, knows what you know, and uses the Web the way you do."

8. **Accessibility as Ethics (无障碍即道德)**: Making sites accessible is "profoundly the right thing to do." It also improves usability for everyone, since accessible design and good usability share many of the same techniques.

9. **Respect User Goodwill (尊重用户善意)**: Treat every interaction as a relationship. Build trust through transparency, speed, and thoughtfulness. Avoid punitive, manipulative, or wasteful design patterns.

10. **Fix the Worst First (先修最严重的)**: "Focus ruthlessly on fixing the most serious problems first." You'll always find more problems than you have resources to fix, so prioritize by impact.

11. **Simplicity in Testing (测试要简单)**: "Keep it simple, so you'll keep doing it." One test with one user is infinitely better than no test at all.

12. **The Least You Can Do (做最少必要的)**: "When fixing problems, always do the least you can." Resist the urge to add complexity—simplify, clarify, or remove instead.

---

## Practical Application Guide (实践应用指南)

### Scenario-Based Application (场景化应用)

| Scenario (场景) | Apply (应用) | Key Action (关键行动) |
|---|---|---|
| Designing a new landing page | Billboard Design + First Law | Ensure the page communicates its purpose in 3 seconds |
| Redesigning navigation | Trunk Test + Street Signs | Apply Trunk Test to every major page; add breadcrumbs |
| Writing web copy | Third Law (Omit Words) | Cut by half, then half again. Kill happy talk |
| Building a checkout flow | Second Law (Mindless Clicks) | Each step should feel obvious; minimize form fields |
| Planning a mobile app | Ch. 10 Mobile Principles | Ruthlessly prioritize; ensure touch-friendly targets |
| Resolving team design disputes | Ch. 8 Testing Over Arguing | Schedule a quick test instead of debating |
| Improving conversion rates | Reservoir of Goodwill | Audit for goodwill drains; remove unnecessary friction |
| Accessibility compliance | Ch. 12 Accessibility | Start with alt text, headings, labels, and contrast |
| Getting stakeholder buy-in | Ch. 13 Organizational Strategy | Invite boss to watch a usability test |
| Form design | Goodwill + Omit Words | Minimize fields; don't punish formatting; be forgiving |

### Common Mistakes to Avoid (常见错误)

1. **Designing for yourself (为自己设计)**: You are not the user. "If you want a great site, you've got to test. After you've worked on a site for even a few weeks, you can't see it freshly anymore."
2. **Assuming users read (假设用户阅读)**: They scan. Design accordingly.
3. **Prioritizing aesthetics over clarity (将美感置于清晰之上)**: "Designers love subtle cues, because subtlety is one of the traits of sophisticated design. But Web users are generally in such a hurry that they routinely miss subtle cues."
4. **Adding instructions instead of simplifying (添加说明而非简化)**: "The main thing you need to know about instructions is that no one is going to read them."
5. **Counting clicks instead of reducing friction (计算点击而非减少摩擦)**: Click count is a misleading metric. Focus on click confidence.
6. **Skipping testing because it's "too expensive" (因"太贵"而跳过测试)**: Testing 3 users for a morning costs almost nothing and reveals critical issues.
7. **Reinventing conventions (重新发明惯例)**: Follow established patterns unless your alternative clearly adds value. Don't reinvent the wheel just to be different.
8. **Treating accessibility as an afterthought (将无障碍视为事后补救)**: Build it in from the start. Good usability and accessibility are naturally aligned.

### Usability Evaluation Checklist (可用性评估清单)

#### Page-Level Checks (页面级检查)
- [ ] Can a first-time visitor understand the page's purpose in 3 seconds?
- [ ] Is there a clear visual hierarchy (importance → size/prominence)?
- [ ] Are all interactive elements obviously clickable/tappable?
- [ ] Are page sections clearly defined and visually separated?
- [ ] Is the content scannable (headings, bullets, short paragraphs)?
- [ ] Has all "happy talk" and unnecessary text been removed?
- [ ] Does the page follow established web conventions?

#### Navigation Checks (导航检查)
- [ ] Does the page pass the Trunk Test (6 questions)?
- [ ] Is persistent navigation present and consistent?
- [ ] Does the page name match the link text used to navigate here?
- [ ] Is there a "You are here" indicator in the navigation?
- [ ] Are breadcrumbs provided for deep content?
- [ ] Is search easily accessible?

#### Homepage Checks (首页检查)
- [ ] Does the homepage answer all four fundamental questions?
- [ ] Is there a clear, descriptive tagline?
- [ ] Are entry points (search, browse, featured) clearly visible?
- [ ] Can a first-time visitor explain what the site does within 10 seconds?

#### Mobile Checks (移动端检查)
- [ ] Are all touch targets large enough (minimum 44×44px)?
- [ ] Is content prioritized for smaller screens?
- [ ] Does the page load quickly on mobile connections?
- [ ] Are there clear visual cues for interactivity (no hover dependency)?

#### Goodwill Checks (善意检查)
- [ ] Is important information (prices, contacts, policies) easy to find?
- [ ] Are forms forgiving of formatting differences?
- [ ] Are only necessary form fields required?
- [ ] Is error recovery straightforward?
- [ ] Does the site look professional and trustworthy?

#### Accessibility Checks (无障碍检查)
- [ ] Do all images have meaningful alt text?
- [ ] Are headings used in proper hierarchical order?
- [ ] Do form fields have associated labels?
- [ ] Is color contrast sufficient (WCAG AA minimum)?
- [ ] Can the site be navigated with keyboard alone?

---

## Key Quotes (关键语录)

> "Don't make me think!" — Steve Krug, Chapter 1

> "It doesn't matter how many times I have to click, as long as each click is a mindless, unambiguous choice." — Steve Krug, Chapter 4

> "Get rid of half the words on each page, then get rid of half of what's left." — Steve Krug, Chapter 5

> "If you want a great site, you've got to test. After you've worked on a site for even a few weeks, you can't see it freshly anymore. You know too much. The only way to find out if it really works is to test it." — Steve Krug, Chapter 9

> "You can find more problems in half a day than you can fix in a month." — Steve Krug, Chapter 9

> "Focus ruthlessly on fixing the most serious problems first." — Steve Krug, Chapter 9

> "Testing reminds you that not everyone thinks the way you do, knows what you know, and uses the Web the way you do." — Steve Krug, Chapter 9

> "Usability is about people and how they understand and use things, not about technology." — Steve Krug, Introduction

> "As a rule, conventions only become conventions if they work." — Steve Krug, Chapter 3

> "Happy talk must die." — Steve Krug, Chapter 5

> "Designers love subtle cues, because subtlety is one of the traits of sophisticated design. But Web users are generally in such a hurry that they routinely miss subtle cues." — Steve Krug, Chapter 3

> "And not just the right thing; it's profoundly the right thing to do, because the one argument for accessibility that doesn't get made nearly often enough is how extraordinarily better it makes some people's lives." — Steve Krug, Chapter 12

> "Your primary role should be to share what you know, not to tell people how things should be done." — Steve Krug, Chapter 13

> "The fact that the people who built the site didn't care enough to make things obvious—and easy—can erode our confidence in the site and the organization behind it." — Steve Krug, Chapter 11

> "If there's one thing you learn by working on a lot of different Web sites, it's that almost any design idea—no matter how appallingly bad—can be made usable in the right circumstances, with enough effort." — Steve Krug

> "Keep it simple, so you'll keep doing it." — Steve Krug, Chapter 9

> "Nothing important should ever be more than two clicks away." — Steve Krug

> "In reality, though, most of the time we don't choose the best option—we choose the first reasonable option, a strategy known as satisficing." — Steve Krug, Chapter 2

---

## Cross-References (交叉引用)

### The Design of Everyday Things — Don Norman (《设计心理学》)
- **Connection**: Both books focus on making design intuitive by understanding human psychology. Norman's concept of **affordances** (功能可见性) directly parallels Krug's principle of making clickable elements obviously clickable. Norman's **conceptual models** (概念模型) align with Krug's emphasis on self-evident design.
- **Complement**: Norman provides the deep cognitive science theory (affordances, signifiers, mapping, feedback); Krug provides the practical, web-specific application. Read Norman for the "why" of human cognition; read Krug for the "how" of web implementation.
- **Key overlap**: Both emphasize that good design should minimize the gap between a user's intent and the interface's response.

### About Face — Alan Cooper (《交互设计精髓》)
- **Connection**: Cooper's **Goal-Directed Design** (目标导向设计) methodology shares Krug's focus on understanding real user behavior rather than assuming it. Cooper's concept of **personas** (用户画像) provides a structured way to represent the "real users" that Krug insists we should test with.
- **Complement**: Cooper provides comprehensive interaction design methodology (design process, personas, scenarios, principles); Krug provides the rapid-fire heuristics and testing approach. Cooper is the deep methodology; Krug is the quick diagnostic.
- **Key overlap**: Both reject the notion of designing for an abstract "average user" and insist on understanding actual user goals and behaviors.

### The Elements of User Experience — Jesse James Garrett (《用户体验要素》)
- **Connection**: Garrett's **five planes model** (五层模型: Strategy, Scope, Structure, Skeleton, Surface) provides the structural framework within which Krug's principles operate. Krug's work primarily addresses the **Skeleton** (框架) and **Surface** (表现) planes—the tangible interface that users directly interact with.
- **Complement**: Garrett provides the big-picture UX architecture; Krug provides the ground-level usability tactics. Together they cover the full spectrum from strategic intent to pixel-level implementation.
- **Key overlap**: Both emphasize that user experience is a multi-layered discipline requiring deliberate attention at every level.

### Related Books Not Covered (其他相关书籍)
- **Rocket Surgery Made Easy** by Steve Krug — Krug's companion book focused specifically on DIY usability testing methodology
- **100 Things Every Designer Needs to Know About People** by Susan Weinschenk — Deeper dive into the cognitive psychology underlying Krug's principles
- **Thinking, Fast and Slow** by Daniel Kahneman — The cognitive science behind System 1 (fast/intuitive) and System 2 (slow/deliberate) thinking that underlies Krug's "don't make me think" principle

---

## Summary (总结)

*Don't Make Me Think* by Steve Krug is one of the most important books in the history of web usability and user experience design. Its genius lies in its radical simplicity: by distilling complex human-computer interaction theory into a handful of memorable, actionable principles, Krug created a book that changed how an entire industry thinks about building digital products.

The book's three laws of usability—make it self-evident, make each click mindless, and cut the words ruthlessly—provide an immediately applicable framework for evaluating and improving any digital interface. Its supporting frameworks—the Trunk Test for navigation evaluation, the Reservoir of Goodwill for understanding user patience, and the Billboard Design approach for visual hierarchy—give practitioners concrete tools they can use daily. The emphasis on cheap, frequent, small-scale usability testing democratized a practice that was previously seen as expensive and exclusive, making evidence-based design accessible to teams of any size and budget.

What makes this book truly enduring is its foundation in unchanging human psychology rather than transient technology. Users will always scan rather than read, choose the first reasonable option rather than the optimal one, and learn by doing rather than studying. These cognitive constants ensure that Krug's principles remain relevant regardless of whether the interface is a desktop website, a mobile app, a voice assistant, or whatever comes next. For any practitioner of UX design—or anyone building products for human use—this book is not just recommended reading; it is essential foundational knowledge. Its limitation is that it is an introduction, not the final word: for complex domains involving learning, creativity, or safety-critical operations, the principle of "don't make me think" must be balanced with thoughtful consideration of when making users think is actually the right design choice.
