#!/usr/bin/env bash
set -euo pipefail
INPUT=$(cat)
if echo "$INPUT" | grep -qE '(-DskipTests|-Dmaven\.test\.skip|-Dspotless\.check\.skip|-Dspotbugs\.skip|-Djacoco\.skip|-Denforcer\.skip)'; then
  echo "Bloqueado: não é permitido saltar verificações do Maven." >&2
  exit 2
fi
if echo "$INPUT" | grep -qE '(git[[:space:]]+push[[:space:]]+(--force|-f)|git[[:space:]]+reset[[:space:]]+--hard)'; then
  echo "Bloqueado: não é permitido reescrever histórico Git." >&2
  exit 2
fi
exit 0