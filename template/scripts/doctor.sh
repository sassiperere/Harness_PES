#!/usr/bin/env bash
set -u
cd "$(cd "$(dirname "$0")/.." && pwd)"
FAIL=0
ok()   { printf '[OK]    %s\n' "$1"; }
warn() { printf '[AVISO] %s\n' "$1"; }
fail() { printf '[FALHA] %s\n' "$1"; FAIL=1; }
echo "=== Project doctor ==="
for f in pom.xml .mvn/jvm.config .mvn/wrapper/maven-wrapper.properties .devcontainer/Dockerfile; do
  if [ -f "$f" ]; then
    ok "ficheiro presente: $f"
  else
    fail "ficheiro em falta: $f"
  fi
done
if [ -x "./mvnw" ]; then
  ok "./mvnw executável"
else
  fail "./mvnw em falta ou sem permissão de execução"
fi
if [ -f ".claude/settings.json" ]; then
  ok "configuração Claude Code presente (.claude/settings.json)"
else
  warn ".claude/settings.json não encontrado"
fi
if [ -f /.dockerenv ]; then
  ok "a correr dentro de container"
  if command -v java >/dev/null 2>&1; then
    JAVA_MAJOR=$(java -version 2>&1 | sed -n 's/.*version "\([0-9]*\).*/\1/p' | head -n1)
    if [ -n "$JAVA_MAJOR" ] && [ "$JAVA_MAJOR" -ge 25 ]; then
      ok "Java $JAVA_MAJOR disponível"
    else
      fail "Java >= 25 obrigatório (encontrado: ${JAVA_MAJOR:-desconhecido})"
    fi
  else
    fail "java não encontrado no container"
  fi
else
  warn "a correr fora de container (recomenda-se Dev Container)"
  if command -v docker >/dev/null 2>&1 && docker info >/dev/null 2>&1; then
    ok "docker acessível para abrir o Dev Container"
  else
    fail "docker indisponível ou sem permissões"
  fi
fi
if [ "$FAIL" -ne 0 ]; then
  echo "Resultado: falhou uma ou mais verificações." >&2
  exit 1
fi
echo "Resultado: projeto pronto."