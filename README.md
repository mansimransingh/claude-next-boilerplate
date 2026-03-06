# My App

A Next.js application with SQLite, Tailwind CSS, and shadcn/ui.

## Quick Start

```bash
# First time setup (macOS only)
bash setup.sh

# Start developing
bash dev.sh
```

`setup.sh` will install any missing dependencies (Homebrew, Node.js, pnpm), set up the database, and get everything ready.

`dev.sh` runs any pending database migrations, starts the dev server, and opens your browser to http://localhost:3000.

## Tech Stack

- [Next.js 15](https://nextjs.org) — React framework with App Router
- [React 19](https://react.dev) — UI library
- [TypeScript](https://www.typescriptlang.org) — Type-safe JavaScript
- [Tailwind CSS v4](https://tailwindcss.com) — Utility-first CSS
- [shadcn/ui](https://ui.shadcn.com) — Component library
- [SQLite](https://www.sqlite.org) via [better-sqlite3](https://github.com/WiseLibs/better-sqlite3) — Database

## Database

SQL migrations live in `migrations/`. Apply them with:

```bash
pnpm db:migrate
```

Migrations run automatically when you start the dev server via `dev.sh`.
