---
name: read-books
description: Search and read books via web to extract comprehensive design and UX knowledge. Use when the user asks to read, study, or learn from a book, or when adding new books to the knowledge base. Activates for book reading, knowledge extraction, or theoretical learning tasks.
---

# Read Books Skill

Extract comprehensive knowledge from books via web search and create structured knowledge files for agent learning.

## Workflow

### Step 1: Identify Book

Confirm the following information:
- Book title (original language + translated title if applicable)
- Author name
- Focus areas (optional, defaults to full coverage)
- Target knowledge directory (defaults to `knowledge/books/` in current project)

### Step 2: Research the Book

Perform 3-5 targeted web searches to cover different aspects:

1. `"[Book Title]" [Author] book summary key concepts` - overall summary
2. `"[Book Title]" chapter summary breakdown` - chapter-by-chapter content
3. `"[Book Title]" key principles frameworks` - actionable frameworks
4. `"[Book Title]" practical applications examples` - real-world applications
5. `"[Book Title]" design patterns heuristics` - patterns and heuristics (for design books)

Use WebFetch to read the most comprehensive sources found.

### Step 3: Synthesize Knowledge File

Create a structured markdown file following the template in [reference.md](reference.md).

Key synthesis principles:
- Extract **actionable knowledge**, not just summaries
- Include specific **frameworks and models** that can be directly applied
- Provide **practical examples** for each major concept
- Organize by **chapter/theme** for easy reference
- Use tables, checklists, and structured formats for quick lookup

### Step 4: Update Index

Add the new book entry to `knowledge/books/index.md`:

```markdown
## [Book Title]
- **Author**: [Author Name]
- **File**: [filename.md](filename.md)
- **Category**: [e.g., Usability, Cognitive Psychology, Interaction Design]
- **Core Theme**: [One-sentence summary]
- **Key Frameworks**: [List main frameworks]
- **Date Read**: [YYYY-MM-DD]
```

### Step 5: Verify

- Knowledge file is 500-800 lines (comprehensive depth)
- All major chapters/themes are covered
- Frameworks are clearly defined and actionable
- Cross-references to related books are noted
- Index file is updated

## Adding Multiple Books

When reading multiple books:
1. Process books sequentially or in parallel (max 2 at a time)
2. Note cross-references between books
3. Update index after each book
4. After all books are done, review index for completeness

## Additional Resources

- For the knowledge file template and formatting guidelines, see [reference.md](reference.md)
