# CLAUDE.md

## Project Overview

This is a Next.js 15 application using the App Router. It is designed to be built iteratively with Claude Code — the user describes features and Claude implements them.

## Tech Stack

- **Framework**: Next.js 15 (App Router) with React 19
- **Language**: TypeScript (strict mode)
- **Styling**: Tailwind CSS v4 (CSS-first config — no tailwind.config.ts)
- **Components**: shadcn/ui (New York style)
- **Database**: SQLite via better-sqlite3
- **Package Manager**: pnpm

## Project Structure

```
src/app/           → Pages and layouts (App Router)
src/components/    → React components
src/components/ui/ → shadcn/ui components (managed by CLI, do not edit manually)
src/lib/           → Utilities (db.ts, utils.ts)
src/db/            → Database scripts (migrate.ts)
migrations/        → SQL migration files (timestamped, applied in order)
```

## Commands

| Command | Description |
|---------|-------------|
| `bash dev.sh` | Start dev server + open browser (runs migrations first) |
| `pnpm dev` | Start dev server only |
| `pnpm build` | Production build |
| `pnpm lint` | Run ESLint |
| `pnpm typecheck` | Run TypeScript type checking |
| `pnpm db:migrate` | Apply pending SQL migrations |

## Before Every Commit

Run these checks and fix any issues before committing:

```bash
pnpm typecheck && pnpm lint
```

## Code Conventions

- **TypeScript strict mode** — avoid `any`, use proper types
- **Server Components by default** — only add `"use client"` when the component needs browser APIs, event handlers, or hooks
- **Named exports** for components (not default exports), except for page.tsx and layout.tsx which Next.js requires as default exports
- **PascalCase** filenames for components (e.g., `UserCard.tsx`)
- Use the `cn()` utility from `@/lib/utils` for conditional Tailwind classes
- **Tailwind v4** uses CSS-first config — custom theme values go in `src/app/globals.css` under `@theme`, not in a JS config file
- Keep components small and focused — extract when a component exceeds ~100 lines
- Colocate related files — put component-specific types and utilities alongside the component

## Adding UI Components

Use the shadcn CLI to add new components:

```bash
npx shadcn@latest add <component-name>
```

Pre-installed: button, card, input, label, badge, separator. Browse all components at https://ui.shadcn.com/docs/components

## Database & Migrations

The app uses SQLite with raw SQL. The database connection is in `src/lib/db.ts`.

### Writing a migration

1. Create a new `.sql` file in `migrations/` with a timestamp prefix:
   - Format: `YYYYMMDDHHMMSS_description.sql` (e.g., `20260306120000_create_posts.sql`)
   - Generate timestamp with `date +%Y%m%d%H%M%S`
2. Write standard SQL (SQLite dialect)
3. Run `pnpm db:migrate` to apply

### Migration rules

- Migrations are applied once and tracked in the `_migrations` table
- Never edit a migration after it has been applied — create a new one instead
- Use `CREATE TABLE IF NOT EXISTS` for safety
- Always enable foreign keys in table definitions where applicable
- Test migrations by running `pnpm db:migrate` before committing

### Querying the database

Import the db instance and use better-sqlite3 API:

```typescript
import db from "@/lib/db";

// Read
const users = db.prepare("SELECT * FROM users WHERE active = ?").all(1);

// Write
db.prepare("INSERT INTO users (name, email) VALUES (?, ?)").run("Alice", "alice@example.com");

// Transaction
const insertMany = db.transaction((items) => {
  for (const item of items) {
    db.prepare("INSERT INTO items (name) VALUES (?)").run(item.name);
  }
});
insertMany(items);
```

## Commit Conventions

- Use **conventional commits**: `feat:`, `fix:`, `docs:`, `refactor:`, `test:`, `chore:`
- Keep commits **atomic** — one logical change per commit
- Write clear, descriptive messages explaining *why*, not just *what*
- Do NOT mention AI, Claude, or any assistant in commit messages
- Stage specific files, not `git add -A`

## Testing

When tests are needed, add Vitest:

```bash
pnpm add -D vitest @testing-library/react @testing-library/jest-dom
```

Then add a `test` script to package.json and write tests alongside components.

## Common Patterns

### Creating a new page

Create `src/app/your-route/page.tsx` — it's automatically a route.

### Creating an API route

Create `src/app/api/your-endpoint/route.ts` with exported `GET`, `POST`, etc. functions.

### Using the database in an API route

```typescript
import db from "@/lib/db";
import { NextResponse } from "next/server";

export function GET() {
  const rows = db.prepare("SELECT * FROM your_table").all();
  return NextResponse.json(rows);
}
```
