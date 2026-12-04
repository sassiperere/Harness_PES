#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR=$(cd "$(dirname "$0")/.." && pwd)
cd "$ROOT_DIR"

./scripts/doctor.sh
./scripts/test-guard.sh

TMP_DIR=$(mktemp -d)
trap 'rm -rf "$TMP_DIR"' EXIT

echo "=== A gerar projeto de teste com Copier ==="
copier copy --vcs-ref=HEAD --defaults "$ROOT_DIR" "$TMP_DIR"

"$TMP_DIR/scripts/doctor.sh"

echo "=== A construir imagem Docker ==="
docker build -t harness-verify "$TMP_DIR/.devcontainer"

echo "=== A correr ./mvnw -B clean verify no container ==="
docker run --rm \
  --user "$(id -u):$(id -g)" \
  -e HOME=/tmp \
  -e MAVEN_OPTS="-Duser.home=/tmp" \
  -v "$TMP_DIR:/work" \
  -w /work \
  harness-verify ./mvnw -B clean verify
  
echo "=== Verificação completa concluída com sucesso ==="