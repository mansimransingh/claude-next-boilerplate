#!/bin/bash
set -e

echo ""
echo "==================================="
echo "  Project Setup"
echo "==================================="
echo ""

# --- Check macOS ---
if [[ "$(uname)" != "Darwin" ]]; then
  echo "Error: This setup script is designed for macOS only."
  exit 1
fi

# --- Check/install Homebrew ---
if ! command -v brew &>/dev/null; then
  echo "Homebrew not found. Installing..."
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  echo ""
fi

# --- Check/install Node.js ---
if ! command -v node &>/dev/null; then
  echo "Node.js not found. Installing via Homebrew..."
  brew install node@22
  echo ""
elif [[ "$(node -v | cut -d. -f1 | tr -d 'v')" -lt 20 ]]; then
  echo "Node.js version too old (need >= 20). Installing latest via Homebrew..."
  brew install node@22
  echo ""
else
  echo "Node.js $(node -v) found."
fi

# --- Check/install pnpm ---
if ! command -v pnpm &>/dev/null; then
  echo "pnpm not found. Installing via Homebrew..."
  brew install pnpm
  echo ""
else
  echo "pnpm $(pnpm -v) found."
fi

# --- Generate .env if it doesn't exist ---
if [[ ! -f .env ]]; then
  echo ""
  echo "Creating .env file..."
  cp .env.example .env
  echo "Created .env from .env.example"
fi

# --- Install dependencies ---
echo ""
echo "Installing dependencies..."
pnpm install

# --- Run migrations ---
echo ""
echo "Running database migrations..."
pnpm db:migrate

# --- Done ---
echo ""
echo "==================================="
echo "  Setup complete!"
echo "==================================="
echo ""
echo "To start developing, run:"
echo ""
echo "  bash dev.sh"
echo ""
echo "Your app will open at http://localhost:3000"
echo ""
