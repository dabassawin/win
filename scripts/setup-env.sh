#!/usr/bin/env bash
# ============================================
# setup-env.sh — Install dependencies for all apps
# ============================================
set -euo pipefail

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${YELLOW}🔧 Win Monorepo — Environment Setup${NC}"
echo "========================================"

# ── Check prerequisites ─────────────────────────────
check_command() {
    if command -v "$1" &> /dev/null; then
        echo -e "${GREEN}✅ $1 found:${NC} $($1 --version 2>&1 | head -1)"
    else
        echo -e "${RED}❌ $1 not found. Please install it first.${NC}"
        exit 1
    fi
}

echo ""
echo "Checking prerequisites..."
check_command "go"
check_command "node"
check_command "npm"
check_command "docker"

# ── Backend dependencies ────────────────────────────
echo ""
echo -e "${YELLOW}📦 Installing backend dependencies...${NC}"
cd backend
go mod tidy
go mod download
cd ..
echo -e "${GREEN}✅ Backend dependencies installed${NC}"

# ── Web dependencies ────────────────────────────────
echo ""
echo -e "${YELLOW}📦 Installing web dependencies...${NC}"
cd clients/web
npm install
cd ../..
echo -e "${GREEN}✅ Web dependencies installed${NC}"

# ── Environment files ───────────────────────────────
echo ""
if [ ! -f "backend/.env" ]; then
    cp backend/.env.example backend/.env
    echo -e "${GREEN}✅ Created backend/.env from .env.example${NC}"
else
    echo -e "${YELLOW}⚠️  backend/.env already exists, skipping${NC}"
fi

echo ""
echo -e "${GREEN}🎉 Setup complete! You can now run:${NC}"
echo "  docker compose up        — Start the full stack"
echo "  cd backend && go run cmd/main.go  — Run backend locally"
echo "  cd clients/web && npm run dev     — Run web locally"
