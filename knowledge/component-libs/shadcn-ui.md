# shadcn/ui — Component Library Knowledge File (组件库知识文件)

---
name: shadcn/ui
publisher: shadcn (Shadcn)
url: https://ui.shadcn.com
github: https://github.com/shadcn-ui/ui
npm: shadcn (CLI)
license: MIT
stars: ~106,600+ (2026-02)
contributors: 450+
releases: 74+
latest_version: shadcn@3.8.4 (2026-02-06)
study_date: 2026-02-18
author: zhi.qu
---

## 1. Overview (概述)

### What is shadcn/ui (什么是 shadcn/ui)

shadcn/ui is **not** a traditional component library installed via npm. It is a **collection of
beautifully-designed, accessible components** and a **code distribution platform (代码分发平台)**.
You don't install it as a dependency — you copy the source code of each component directly into
your project using the CLI, giving you **full ownership and control (完全所有权与控制)**.

> "This is NOT a component library. It's a collection of re-usable components that you can copy
> and paste into your apps." — shadcn

### Core Identity (核心定位)

| Attribute          | Detail                                                      |
| ------------------ | ----------------------------------------------------------- |
| Created by         | shadcn (a.k.a. Shadcn)                                     |
| Initial release    | January 2023                                                |
| GitHub stars       | ~106,600+ (Feb 2026)                                        |
| Language           | TypeScript (90.3%)                                          |
| Styling            | Tailwind CSS (v3 & v4)                                      |
| Primitives         | Radix UI / Base UI                                          |
| Frameworks         | Next.js, Vite, Remix, Astro, Laravel, Gatsby, React Router, TanStack |
| Philosophy         | Open Code · Composition · Distribution · Beautiful Defaults · AI-Ready |

### Why It Matters for UED (为什么对体验设计重要)

- **Open Code (开放代码)**: Designers and developers can inspect, modify, and extend every line.
- **Design-engineering alignment**: Components map closely to design system tokens.
- **Rapid prototyping**: CLI installs production-quality components in seconds.
- **AI-Ready (AI 就绪)**: Includes an MCP server so AI assistants can browse, search, and
  install components via natural language.

---

## 2. Architecture (架构)

### How Components Are Delivered (组件如何交付)

Unlike traditional libraries (e.g., MUI, Ant Design), shadcn/ui components are **not installed
as npm dependencies**. The CLI copies component source files into your project:

```bash
# Initialize shadcn/ui in your project (初始化)
npx shadcn@latest init

# Add a specific component (添加组件)
npx shadcn@latest add button

# Add multiple components at once (批量添加)
npx shadcn@latest add button card dialog
```

After running `add`, the component source code appears in your project (typically under
`components/ui/`), and you own it entirely.

### Project Structure Convention (项目结构约定)

```
project/
├── components/
│   └── ui/               # shadcn/ui components live here (组件目录)
│       ├── button.tsx
│       ├── card.tsx
│       ├── dialog.tsx
│       └── ...
├── lib/
│   └── utils.ts           # cn() utility for className merging
├── globals.css             # CSS variables / theme tokens (主题变量)
├── components.json         # shadcn/ui configuration (配置文件)
└── tailwind.config.ts      # Tailwind configuration
```

### components.json Configuration (配置文件)

The `components.json` file controls CLI behavior, paths, and theming:

```json
{
  "$schema": "https://ui.shadcn.com/schema.json",
  "style": "new-york",
  "rsc": true,
  "tsx": true,
  "tailwind": {
    "config": "tailwind.config.ts",
    "css": "app/globals.css",
    "baseColor": "neutral",
    "cssVariables": true
  },
  "aliases": {
    "components": "@/components",
    "utils": "@/lib/utils",
    "ui": "@/components/ui",
    "lib": "@/lib",
    "hooks": "@/hooks"
  }
}
```

### The cn() Utility (工具函数)

shadcn/ui uses a `cn()` helper that combines `clsx` and `tailwind-merge` for conditional
and conflict-free class merging:

```typescript
import { clsx, type ClassValue } from "clsx"
import { twMerge } from "tailwind-merge"

export function cn(...inputs: ClassValue[]) {
  return twMerge(clsx(inputs))
}
```

### CLI Commands (CLI 命令)

| Command                          | Purpose                                |
| -------------------------------- | -------------------------------------- |
| `npx shadcn@latest init`        | Initialize project configuration       |
| `npx shadcn@latest add <name>`  | Add component(s) to your project       |
| `npx shadcn@latest diff`        | Show changes between local and upstream|
| `npx shadcn@latest build`       | Build a custom registry                |

---

## 3. Design Philosophy (设计理念)

### Five Core Principles (五大核心原则)

1. **Open Code (开放代码)**
   - Every component's source code lives in your project.
   - No hidden abstractions or locked-in dependencies.
   - Full freedom to modify, extend, or delete.

2. **Composition (组合)**
   - Components are designed as composable primitives.
   - Build complex UIs by combining small, focused parts.
   - Follows the compound component pattern (复合组件模式).

3. **Distribution (分发)**
   - The Registry system enables sharing components across projects and teams.
   - Not limited to React — registries can distribute any code.

4. **Beautiful Defaults (美观默认值)**
   - Thoughtful typography, spacing, and color choices out of the box.
   - Designed to look polished without heavy customization.

5. **AI-Ready (AI 就绪)**
   - Components are structured for AI consumption and generation.
   - MCP server allows AI tools to install and compose components.

### Accessibility First (无障碍优先)

All interactive components are built on **Radix UI Primitives** (or Base UI as an alternative),
which provide:

- Full WAI-ARIA compliance (WAI-ARIA 合规)
- Keyboard navigation (键盘导航)
- Focus management (焦点管理)
- Screen reader support (屏幕阅读器支持)
- RTL support with logical positioning (inline-start/inline-end, added Jan 2026)

### Convention over Configuration (约定优于配置)

- Standard file locations (`components/ui/`, `lib/utils.ts`)
- Consistent naming patterns (kebab-case files, PascalCase exports)
- Predictable component API (shared patterns across all components)
- `data-slot` attributes for structural identification

---

## 4. Theming System (主题系统)

### CSS Variables Approach (CSS 变量方式)

shadcn/ui recommends CSS variables for theming. Variables are defined in `globals.css` and
consumed by Tailwind classes:

```css
@layer base {
  :root {
    --background: 0 0% 100%;       --foreground: 0 0% 3.9%;
    --primary: 0 0% 9%;            --primary-foreground: 0 0% 98%;
    --secondary: 0 0% 96.1%;      --secondary-foreground: 0 0% 9%;
    --muted: 0 0% 96.1%;          --muted-foreground: 0 0% 45.1%;
    --accent: 0 0% 96.1%;         --accent-foreground: 0 0% 9%;
    --destructive: 0 84.2% 60.2%; --destructive-foreground: 0 0% 98%;
    --border: 0 0% 89.8%;         --input: 0 0% 89.8%;
    --ring: 0 0% 3.9%;            --radius: 0.5rem;
    /* Also: --card, --card-foreground, --popover, --popover-foreground */
  }
  .dark {
    --background: 0 0% 3.9%;      --foreground: 0 0% 98%;
    --primary: 0 0% 98%;           --primary-foreground: 0 0% 9%;
    --muted: 0 0% 14.9%;          --muted-foreground: 0 0% 63.9%;
    --destructive: 0 62.8% 30.6%; --border: 0 0% 14.9%;
    /* ... mirrors :root structure with dark values */
  }
}
```

### Color Convention — HSL (颜色约定 — HSL)

Colors are defined using **HSL values without the `hsl()` wrapper** to allow Tailwind's
opacity modifier syntax:

```css
/* Format: Hue Saturation% Lightness% */
--primary: 222.2 47.4% 11.2%;
```

This enables usage like `bg-primary/50` for 50% opacity.

### Background / Foreground Pattern (背景/前景模式)

Every semantic color has a paired `foreground` variable for text contrast:

| Token             | Purpose                     |
| ----------------- | --------------------------- |
| `--background`    | Page background             |
| `--foreground`    | Default text color          |
| `--primary`       | Primary brand color         |
| `--primary-foreground` | Text on primary        |
| `--secondary`     | Secondary actions           |
| `--muted`         | Subdued backgrounds         |
| `--accent`        | Accent / highlight          |
| `--destructive`   | Danger / error states       |
| `--border`        | Border color                |
| `--input`         | Input borders               |
| `--ring`          | Focus ring color            |
| `--radius`        | Border radius base          |

### Tailwind v4 Integration (Tailwind v4 集成)

With Tailwind CSS v4, theming uses the `@theme` directive:

```css
@import "tailwindcss";

@theme {
  --color-background: hsl(var(--background));
  --color-foreground: hsl(var(--foreground));
  --color-primary: hsl(var(--primary));
  --color-primary-foreground: hsl(var(--primary-foreground));
  /* ... */
}
```

### Light / Dark Mode (明暗模式)

Dark mode is implemented via a `.dark` class on the `<html>` element. Framework-specific
helpers are provided:

- **Next.js**: `next-themes` provider
- **Vite / Remix**: Custom ThemeProvider with localStorage
- **Astro**: Inline script toggling the class

### New York vs Default Style (纽约风格 vs 默认风格)

shadcn/ui offers two visual styles, chosen during `init`:

| Aspect           | Default (默认)              | New York (纽约)              |
| ---------------- | --------------------------- | ---------------------------- |
| Button size      | Larger (`h-10`)             | Smaller (`h-9`)              |
| Padding          | More generous               | More compact                 |
| Border radius    | More rounded (`rounded-md`) | Less rounded (`rounded-lg`)  |
| Icons            | lucide-react                | Radix Icons                  |
| Animations       | tailwindcss-animate         | Different animation defaults |
| Overall feel     | Friendly, spacious          | Dense, professional          |

> **Note**: The style is set project-wide during initialization and affects all component
> class names. Changing styles after init requires manual migration.

---

## 5. Component Catalog (组件目录)

### Complete Official Components (全部官方组件, ~57 components)

#### Form & Input (表单与输入) — 17 components

| Component       | Description                                        | Primitive  |
| --------------- | -------------------------------------------------- | ---------- |
| Button          | Multi-variant button (按钮)                         | Native     |
| Button Group    | Group related buttons (按钮组)                      | Native     |
| Checkbox        | Checkbox input (复选框)                             | Radix      |
| Combobox        | Searchable select with autocomplete (组合框)         | cmdk       |
| Calendar        | Date selection calendar (日历)                      | react-day-picker |
| Date Picker     | Input + calendar combo (日期选择器)                  | Composite  |
| Field           | Unified form field with label + error (字段)         | Native     |
| Form            | Form wrapper with React Hook Form (表单)             | RHF        |
| Input           | Text input (文本输入)                                | Native     |
| Input Group     | Input with prefix/suffix addons (输入框组)           | Native     |
| Input OTP       | One-time password input (验证码输入)                 | input-otp  |
| Label           | Accessible label (标签)                              | Radix      |
| Radio Group     | Radio button group (单选组)                          | Radix      |
| Select          | Dropdown select (下拉选择)                           | Radix      |
| Slider          | Range slider (滑动条)                                | Radix      |
| Switch          | Toggle switch (开关)                                 | Radix      |
| Textarea        | Multi-line text input (多行文本)                     | Native     |

#### Layout & Navigation (布局与导航) — 8 components

| Component        | Description                                       | Primitive  |
| ---------------- | ------------------------------------------------- | ---------- |
| Accordion        | Collapsible sections (折叠面板)                     | Radix      |
| Breadcrumb       | Navigation breadcrumbs (面包屑导航)                 | Native     |
| Navigation Menu  | Accessible nav with dropdowns (导航菜单)            | Radix      |
| Resizable        | Resizable panel layout (可调整大小面板)              | react-resizable-panels |
| Scroll Area      | Custom scrollable area (滚动区域)                   | Radix      |
| Separator        | Visual divider (分隔符)                             | Radix      |
| Sidebar          | Collapsible app sidebar (侧边栏)                   | Custom     |
| Tabs             | Tabbed interface (标签页)                           | Radix      |

#### Overlays & Dialogs (浮层与对话框) — 11 components

| Component        | Description                                       | Primitive  |
| ---------------- | ------------------------------------------------- | ---------- |
| Alert Dialog     | Confirmation modal (确认对话框)                     | Radix      |
| Command          | Command palette / cmdk (命令面板)                   | cmdk       |
| Context Menu     | Right-click menu (右键菜单)                         | Radix      |
| Dialog           | Modal dialog (模态对话框)                           | Radix      |
| Drawer           | Mobile-friendly drawer (抽屉)                      | Vaul       |
| Dropdown Menu    | Dropdown menu (下拉菜单)                            | Radix      |
| Hover Card       | Card on hover (悬停卡片)                            | Radix      |
| Menubar          | Horizontal menubar (菜单栏)                         | Radix      |
| Popover          | Floating popover (弹出框)                           | Radix      |
| Sheet            | Slide-out panel (侧滑面板)                          | Radix      |
| Tooltip          | Tooltip on hover/focus (工具提示)                    | Radix      |

#### Feedback & Status (反馈与状态) — 7 components

| Component        | Description                                       | Primitive  |
| ---------------- | ------------------------------------------------- | ---------- |
| Alert            | Alert message (警告提示)                            | Native     |
| Badge            | Label / status indicator (徽章)                     | Native     |
| Empty            | Empty state placeholder (空状态)                    | Native     |
| Progress         | Progress bar (进度条)                               | Radix      |
| Skeleton         | Loading placeholder (骨架屏)                        | Native     |
| Spinner          | Loading spinner (加载指示器)                         | Native     |
| Toast / Sonner   | Toast notification (消息提示)                       | Sonner     |

#### Display & Media (展示与媒体) — 10 components

| Component        | Description                                       | Primitive  |
| ---------------- | ------------------------------------------------- | ---------- |
| Aspect Ratio     | Aspect ratio container (宽高比容器)                 | Radix      |
| Avatar           | User avatar (头像)                                  | Radix      |
| Card             | Content card (卡片)                                 | Native     |
| Carousel         | Image/content carousel (轮播)                       | Embla      |
| Chart            | Charts via Recharts (图表)                          | Recharts   |
| Data Table       | Advanced table with TanStack Table (数据表格)        | TanStack   |
| Item             | Generic list/menu item (列表项)                      | Native     |
| Kbd              | Keyboard shortcut display (键盘快捷键)               | Native     |
| Table            | Basic table (基础表格)                               | Native     |
| Typography       | Typography styles (排版)                             | Native     |

#### Misc (其他) — 4 components

| Component        | Description                                       | Primitive  |
| ---------------- | ------------------------------------------------- | ---------- |
| Collapsible      | Collapsible container (可折叠容器)                   | Radix      |
| Pagination       | Page navigation (分页)                               | Native     |
| Toggle           | Toggle button (切换按钮)                             | Radix      |
| Toggle Group     | Group of toggles (切换按钮组)                        | Radix      |

### New Components Added in 2025–2026 (新增组件)

| Component    | Added    | Description                                  |
| ------------ | -------- | -------------------------------------------- |
| Empty        | Oct 2025 | Empty state display                          |
| Item         | Oct 2025 | Generic item for lists and cards             |
| Field        | Oct 2025 | Unified form field component                 |
| Input Group  | Oct 2025 | Input with icons, buttons, and labels        |
| Button Group | Oct 2025 | Group related buttons together               |
| Kbd          | Oct 2025 | Keyboard shortcut display                    |
| Spinner      | Oct 2025 | Loading spinner indicator                    |

---

## 6. Component Composition Patterns (组件组合模式)

### Compound Component Pattern (复合组件模式)

shadcn/ui components use the compound component pattern extensively. Instead of a single
component with many props, functionality is distributed across cooperating sub-components:

```tsx
// Card compound component (卡片复合组件)
<Card>
  <CardHeader>
    <CardTitle>Notifications</CardTitle>
    <CardDescription>You have 3 unread messages.</CardDescription>
  </CardHeader>
  <CardContent>
    <p>Your content here...</p>
  </CardContent>
  <CardFooter>
    <Button>Mark all as read</Button>
  </CardFooter>
</Card>
```

```tsx
// Dialog: same pattern — Dialog > DialogTrigger + DialogContent > DialogHeader + DialogFooter
<Dialog>
  <DialogTrigger asChild><Button variant="outline">Edit Profile</Button></DialogTrigger>
  <DialogContent>
    <DialogHeader><DialogTitle>Edit Profile</DialogTitle></DialogHeader>
    <Input placeholder="Name" />
    <DialogFooter><Button type="submit">Save</Button></DialogFooter>
  </DialogContent>
</Dialog>
```

### Slot Pattern with asChild (Slot 模式)

The `asChild` prop (from Radix Slot) enables polymorphic rendering — a component renders as
its child element instead of its default HTML tag:

```tsx
// Button renders as a link (按钮渲染为链接)
<Button asChild>
  <Link href="/dashboard">Go to Dashboard</Link>
</Button>

// DialogTrigger renders as a custom component
<DialogTrigger asChild>
  <MyCustomButton>Open</MyCustomButton>
</DialogTrigger>
```

### data-slot Attribute Pattern (data-slot 属性模式)

Components use `data-slot` attributes (e.g., `data-slot="card"`, `data-slot="card-header"`)
for structural identification, parent-aware styling, and testing selectors without coupling
to class names.

### Class Variance Authority — CVA (类名变体管理)

shadcn/ui uses CVA for type-safe variant management:

```tsx
const buttonVariants = cva(
  "inline-flex items-center justify-center rounded-md text-sm font-medium",
  {
    variants: {
      variant: {
        default: "bg-primary text-primary-foreground hover:bg-primary/90",
        destructive: "bg-destructive text-destructive-foreground",
        outline: "border border-input bg-background hover:bg-accent",
        secondary: "bg-secondary text-secondary-foreground",
        ghost: "hover:bg-accent hover:text-accent-foreground",
        link: "text-primary underline-offset-4 hover:underline",
      },
      size: { default: "h-10 px-4 py-2", sm: "h-9 px-3", lg: "h-11 px-8", icon: "h-10 w-10" },
    },
    defaultVariants: { variant: "default", size: "default" },
  }
)
```

### Extending Components (扩展组件)

Since you own the code, extend freely — add props like `isLoading`, new CVA variants like
`brand`, or wrap components in higher-order abstractions. Common pattern:

```tsx
interface ButtonProps extends React.ButtonHTMLAttributes<HTMLButtonElement>,
  VariantProps<typeof buttonVariants> {
  isLoading?: boolean
}
// Then add spinner rendering when isLoading is true
```

---

## 7. Integration Patterns (集成模式)

### Next.js App Router (Next.js 应用路由)

shadcn/ui is designed for React Server Components (RSC). Interactive components include
`"use client"` automatically. Non-interactive components (Card, Badge, etc.) work in Server
Components. Run `npx shadcn@latest init` — it auto-detects Next.js and configures RSC paths.

### React Hook Form + Zod Validation (表单验证)

The official Form component integrates React Hook Form with Zod for type-safe validation:

```tsx
"use client"
import { zodResolver } from "@hookform/resolvers/zod"
import { useForm } from "react-hook-form"
import { z } from "zod"

const formSchema = z.object({
  username: z.string().min(2, "Username must be at least 2 characters."),
  email: z.string().email("Invalid email address."),
})

export function ProfileForm() {
  const form = useForm<z.infer<typeof formSchema>>({
    resolver: zodResolver(formSchema),
    defaultValues: { username: "", email: "" },
  })

  return (
    <Form {...form}>
      <form onSubmit={form.handleSubmit(console.log)} className="space-y-8">
        <FormField control={form.control} name="username" render={({ field }) => (
          <FormItem>
            <FormLabel>Username</FormLabel>
            <FormControl><Input placeholder="shadcn" {...field} /></FormControl>
            <FormMessage />
          </FormItem>
        )} />
        <Button type="submit">Submit</Button>
      </form>
    </Form>
  )
}
```

Also supports **Next.js Server Actions** via `useActionState` + `Field` component for
server-side Zod validation, and **TanStack Form** as an alternative to React Hook Form.

### TanStack Table for Data Tables (数据表格)

The Data Table component wraps TanStack Table with shadcn/ui styling:

```tsx
import { ColumnDef } from "@tanstack/react-table"

const columns: ColumnDef<Payment>[] = [
  { accessorKey: "status", header: "Status" },
  { accessorKey: "email", header: "Email" },
  { accessorKey: "amount", header: () => <div className="text-right">Amount</div>,
    cell: ({ row }) => formatCurrency(row.getValue("amount")) },
]

// Usage: <DataTable columns={columns} data={payments} />
```

### Recharts for Charts (图表)

The Chart component wraps Recharts with themed `ChartContainer` and `ChartConfig`:

```tsx
const chartConfig = {
  desktop: { label: "Desktop", color: "hsl(var(--chart-1))" },
  mobile: { label: "Mobile", color: "hsl(var(--chart-2))" },
} satisfies ChartConfig

// Usage: <ChartContainer config={chartConfig}><BarChart data={data}>...</BarChart></ChartContainer>
```

---

## 8. Registry System (注册表系统)

### What is the Registry (什么是注册表)

The Registry is shadcn/ui's **code distribution system (代码分发系统)**. It allows anyone to
create, publish, and consume reusable components, hooks, pages, config files, and utilities.
The system is framework-agnostic — not limited to React.

### Creating a Custom Registry (创建自定义注册表)

```bash
# 1. Create registry.json with name, homepage, and items array
# 2. Build: npx shadcn@latest build → generates JSON in public/r/
# 3. Consume: npx shadcn@latest add https://my-registry.example.com/r/my-button.json
```

Each registry item requires: name, type, title, description, files array, and optionally
dependencies, tailwind config, and cssVars (light/dark).

### Registry Item Types (注册表项类型)

| Type                     | Description                   |
| ------------------------ | ----------------------------- |
| `registry:component`    | UI component (组件)           |
| `registry:hook`         | React hook (钩子)             |
| `registry:page`         | Page template (页面模板)      |
| `registry:utils`        | Utility function (工具函数)   |
| `registry:config`       | Configuration file (配置文件) |

### Blocks (区块)

Blocks are complete, production-ready UI sections that can include multiple components,
hooks, and utilities:

- Dashboard layouts (仪表板布局)
- Authentication pages (认证页面)
- Settings panels (设置面板)
- Complex forms (复杂表单)

```bash
# Install a block
npx shadcn@latest add login-01
```

### Namespaced Registries (命名空间注册表)

Multiple registries can be configured with `@` prefix namespaces (e.g., `@acme/auth-button`,
`@themes/dark-mode`). Use cases: organizing by team, separating public/private components,
version management, and resource type separation.

### MCP Server for Registries (注册表 MCP 服务器)

shadcn/ui provides an MCP server that allows AI assistants (Claude, Cursor, VS Code Copilot,
Codex) to:
- Browse and search available components
- Read component documentation
- Install components via natural language
- Compose components into layouts

---

## 9. Best Practices (最佳实践)

### When to Choose shadcn/ui (何时选择 shadcn/ui)

**Choose shadcn/ui when:**
- You need full control over component styling and behavior
- You're building a custom design system on solid foundations
- You want accessible components without framework lock-in
- You prefer code ownership over dependency management
- You're working with Tailwind CSS
- You need AI-assisted development workflows

**Consider alternatives when:**
- You need a complete, opinionated design system out of the box (use MUI, Ant Design)
- You don't use Tailwind CSS
- You want automatic component updates without manual diffing
- You need enterprise-level support contracts

### Customization Patterns (定制模式)

#### 1. Theme-level customization (主题级定制)

Modify CSS variables in `globals.css` to change the entire look:

```css
:root {
  --primary: 221 83% 53%;        /* Blue primary */
  --radius: 0.75rem;             /* Larger radius */
}
```

#### 2. Component-level customization (组件级定制)

Edit the component source directly since you own it:

```tsx
// Modify button.tsx to add your company's specific styles
const buttonVariants = cva("...", {
  variants: {
    variant: {
      // Add a custom "brand" variant
      brand: "bg-brand text-white hover:bg-brand/90 shadow-brand/25",
    },
  },
})
```

#### 3. Wrapper components (包装组件)

Create higher-level components that compose shadcn/ui primitives (e.g., a `ConfirmDialog`
that wraps `AlertDialog` with `title`, `description`, and `onConfirm` props).

### Maintaining Updates (维护更新)

Since components are copied into your project, updates require manual intervention:

1. Use `npx shadcn@latest diff` to see upstream changes
2. Review diffs carefully — your customizations may conflict
3. Cherry-pick changes that matter to you
4. Run tests after applying updates

### Performance Considerations (性能注意事项)

- Components are tree-shakeable by nature (only import what you use)
- CSS variables enable runtime theme switching without JS overhead
- Radix primitives are optimized for bundle size
- Use `React.lazy()` for heavy components (Dialog, Sheet, Command)
- The uncontrolled component approach in React Hook Form minimizes re-renders

### Accessibility Checklist (无障碍清单)

- [ ] All interactive elements have visible focus indicators (via `--ring`)
- [ ] Dialog and Sheet components trap focus correctly
- [ ] Form fields are associated with labels via `FormField`
- [ ] Error messages are linked to inputs via `aria-describedby`
- [ ] Color contrast meets WCAG 2.1 AA standards
- [ ] Keyboard navigation works for all interactive components
- [ ] RTL layouts use logical positioning (inline-start/inline-end)

---

## 10. Ecosystem (生态系统)

### Libraries Built on shadcn/ui (基于 shadcn/ui 的库)

| Library              | Stars  | Focus                                         |
| -------------------- | ------ | --------------------------------------------- |
| **Aceternity UI**    | High   | 150+ animated components (Framer Motion)      |
| **Magic UI**         | High   | 150+ landing page components for marketing    |
| **Origin UI**        | Growing| Enhanced component variants with more features|
| **Cult UI**          | Growing| Apple OS-inspired components (Dynamic Island) |
| **Kokonut UI**       | Growing| 100+ Next.js-optimized components             |
| **Shadcn Blocks**    | High   | 631 pre-built page sections and layouts       |
| **Neobrutalism**     | Niche  | Bold neo-brutalism styled components          |

### Community Registries (社区注册表)

The [Registry Directory](https://ui.shadcn.com/docs/directory) lists community-maintained
component registries. These can be installed directly via the CLI with custom registry URLs.

### Compatible Tools (兼容工具)

| Tool                | Integration                                     |
| ------------------- | ----------------------------------------------- |
| **v0 by Vercel**    | AI-generated UI using shadcn/ui components      |
| **Figma Kit**       | Official Figma design resources                 |
| **Storybook**       | Component documentation and visual testing      |
| **Chromatic**       | Visual regression testing                       |
| **next-themes**     | Dark mode support for Next.js                   |
| **react-hook-form** | Official form integration                       |
| **TanStack Table**  | Official data table integration                 |
| **TanStack Form**   | Alternative form management                     |
| **Recharts**        | Official chart integration                      |
| **Embla Carousel**  | Official carousel integration                   |
| **cmdk**            | Command palette integration                     |
| **Vaul**            | Drawer component integration                    |
| **Sonner**          | Toast notification integration                  |

### Framework Support (框架支持)

| Framework          | Status      | Notes                          |
| ------------------ | ----------- | ------------------------------ |
| Next.js            | Full        | RSC, App Router, Pages Router  |
| Vite               | Full        | React + TypeScript             |
| Remix              | Full        | Loader/Action patterns         |
| Astro              | Full        | Islands architecture           |
| Laravel            | Full        | Inertia.js integration         |
| Gatsby             | Full        | SSG support                    |
| React Router       | Full        | v7 framework mode              |
| TanStack Router    | Full        | Type-safe routing              |
| TanStack Start     | Full        | Full-stack framework           |

---

## 11. Quick Reference (速查)

### Key Dependencies (核心依赖)

`tailwindcss` · `@radix-ui/*` · `class-variance-authority` · `clsx` · `tailwind-merge` ·
`lucide-react` (Default) / `@radix-ui/react-icons` (New York)

### Design Decision Guide for UED (UED 设计决策指南)

| Scenario                              | Recommendation                      |
| ------------------------------------- | ----------------------------------- |
| Need pixel-perfect custom design      | Use shadcn/ui as foundation         |
| Need rapid MVP                        | Use shadcn/ui + Blocks              |
| Need animated marketing site          | Combine with Aceternity / Magic UI  |
| Need enterprise dashboard             | shadcn/ui + Data Table + Chart      |
| Need mobile-first app                 | shadcn/ui + Drawer + responsive     |
| Need design system documentation      | shadcn/ui + Storybook               |
| Need AI-assisted development          | shadcn/ui + MCP Server + v0         |

---

*End of knowledge file. Last updated: 2026-02-18 by zhi.qu*
