#!/usr/bin/env bash
# ============================================
# deploy.sh — Build and deploy the stack
# ============================================
set -euo pipefail

REGISTRY="${DOCKER_REGISTRY:-ghcr.io/dabassawin/win}"
TAG="${DEPLOY_TAG:-latest}"

echo "🚀 Win Monorepo — Deployment"
echo "========================================"
echo "Registry: $REGISTRY"
echo "Tag:      $TAG"
echo ""

# ── Build backend image ─────────────────────────────
echo "📦 Building backend image..."
docker build -t "$REGISTRY/backend:$TAG" ./backend
echo "✅ Backend image built"

# ── Build web image ─────────────────────────────────
echo "📦 Building web image..."
docker build -t "$REGISTRY/web:$TAG" ./clients/web
echo "✅ Web image built"

# ── Push images ─────────────────────────────────────
echo ""
echo "📤 Pushing images..."
docker push "$REGISTRY/backend:$TAG"
docker push "$REGISTRY/web:$TAG"

echo ""
echo "🎉 Deployment complete!"
echo "   Backend: $REGISTRY/backend:$TAG"
echo "   Web:     $REGISTRY/web:$TAG"
