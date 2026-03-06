#!/bin/bash
set -e

# Run pending migrations before starting
echo "Checking for pending migrations..."
pnpm db:migrate

echo ""
echo "Starting dev server..."
echo "Opening http://localhost:3000 in your browser..."
echo ""

# Open browser after a short delay (background)
(sleep 3 && open http://localhost:3000) &

# Start the dev server (this blocks)
pnpm dev
