#!/usr/bin/env bash
# Testa o hook guard-bash.sh: 2 = bloqueado, 0 = permitido.
set -euo pipefail
HOOK="$(dirname "$0")/../template/.claude/hooks/guard-bash.sh"
fail=0

check() {
  local expected=$1 cmd=$2 got=0
  printf '{"tool_input":{"command":"%s"}}' "$cmd" | "$HOOK" 2>/dev/null || got=$?
  if [ "$got" != "$expected" ]; then
    echo "FALHOU: '$cmd' devolveu $got, esperado $expected" >&2
    fail=1
  fi
}

check 2 './mvnw verify -DskipTests'
check 2 './mvnw verify -DskipITs'
check 2 './mvnw verify -Dmaven.test.failure.ignore=true'
check 2 'git push --force'
check 2 'git push -f origin main'
check 2 'git push origin main --force'
check 2 'git push origin main -f'
check 2 'git push -uf origin main'
check 2 'git push origin +main'
check 2 'git push --force-with-lease'
check 2 'git reset --hard HEAD~1'
check 0 './mvnw -B verify'
check 0 'git push origin main'
check 0 'git push -u origin feat/fix-flags'
check 0 'git push && rm -f x.txt'

[ "$fail" = 0 ] && echo "guard-bash: OK"
exit "$fail"
