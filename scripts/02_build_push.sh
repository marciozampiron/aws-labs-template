#!/usr/bin/env bash
# Builda a imagem ARM64 do agente e envia ao ECR.
# Em máquina x86, uma vez: docker run --privileged --rm tonistiigi/binfmt --install arm64
# Se o pip do build falhar com "Temporary failure in name resolution", rode com BUILD_NETWORK=host
set -euo pipefail
cd "$(dirname "$0")/.." && source scripts/env.sh
REPO_URI=$(out "$BASE_STACK" RepositoryUri)
[ -n "$REPO_URI" ] && [ "$REPO_URI" != "None" ] || { echo "Rode 01_deploy_base.sh antes"; exit 1; }
TAG="agent-$(date +%Y%m%d%H%M%S)"
aws ecr get-login-password --region "$AWS_REGION" | docker login --username AWS --password-stdin "${REPO_URI%%/*}"
docker buildx build --platform linux/arm64 ${BUILD_NETWORK:+--network "$BUILD_NETWORK"} -f agent/Dockerfile -t "$REPO_URI:$TAG" --push .
echo "$REPO_URI:$TAG" > .last_image_agent
echo "Imagem: $REPO_URI:$TAG"
