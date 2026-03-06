---
name: migrate
description: Create and apply a SQL database migration. Use when adding a new table, modifying schema, or when a feature requires database changes.
---

# Database Migration

## When to use

Use this skill when implementing a feature that requires a new database table, a schema change (adding/removing columns, indexes), or any other database modification.

## Steps

1. Check existing migrations to find the next sequence number:
   ```bash
   ls migrations/
   ```

2. Create a new migration file with the next number and a descriptive name:
   - Format: `NNN_description.sql` (e.g., `001_create_posts.sql`)
   - Use SQLite dialect

3. Write the SQL in the migration file. Example:
   ```sql
   CREATE TABLE IF NOT EXISTS posts (
     id INTEGER PRIMARY KEY AUTOINCREMENT,
     title TEXT NOT NULL,
     body TEXT NOT NULL,
     created_at TEXT NOT NULL DEFAULT (datetime('now'))
   );
   ```

4. Apply the migration:
   ```bash
   pnpm db:migrate
   ```

5. Verify it applied successfully (should print "Applied: NNN_description.sql")

## Rules

- Never edit a migration that has already been applied — always create a new one
- Use `CREATE TABLE IF NOT EXISTS` for safety
- Include proper constraints (NOT NULL, UNIQUE, FOREIGN KEY) where appropriate
- Use `TEXT NOT NULL DEFAULT (datetime('now'))` for timestamp columns in SQLite
- Use `INTEGER PRIMARY KEY AUTOINCREMENT` for auto-incrementing IDs
