#!/usr/bin/env bash
set -euo pipefail
INPUT=$(cat)
if echo "$INPUT" | grep -qE '"file_path"[[:space:]]*:[[:space:]]*"[^"]+\.java"'; then
  cd "${CLAUDE_PROJECT_DIR:-.}"
  if [ -x "./mvnw" ] && command -v java >/dev/null 2>&1; then
    ./mvnw -q spotless:apply
  fi
fi
exit 0