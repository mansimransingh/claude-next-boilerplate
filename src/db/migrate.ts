import db from "../lib/db";
import fs from "fs";
import path from "path";

const MIGRATIONS_DIR = path.resolve("migrations");

db.exec(`
  CREATE TABLE IF NOT EXISTS _migrations (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL UNIQUE,
    applied_at TEXT NOT NULL DEFAULT (datetime('now'))
  )
`);

const applied = new Set(
  db
    .prepare("SELECT name FROM _migrations ORDER BY name")
    .all()
    .map((row) => (row as { name: string }).name)
);

if (!fs.existsSync(MIGRATIONS_DIR)) {
  fs.mkdirSync(MIGRATIONS_DIR, { recursive: true });
}

const files = fs
  .readdirSync(MIGRATIONS_DIR)
  .filter((f) => f.endsWith(".sql"))
  .sort();

let count = 0;

for (const file of files) {
  if (applied.has(file)) continue;

  const sql = fs.readFileSync(path.join(MIGRATIONS_DIR, file), "utf-8");

  db.transaction(() => {
    db.exec(sql);
    db.prepare("INSERT INTO _migrations (name) VALUES (?)").run(file);
  })();

  console.log(`Applied: ${file}`);
  count++;
}

if (count === 0) {
  console.log("No new migrations to apply.");
} else {
  console.log(`Applied ${count} migration(s).`);
}
