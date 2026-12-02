#!/usr/bin/env bash
set -u
FAIL=0
ok()   { printf '[OK]    %s\n' "$1"; }
warn() { printf '[AVISO] %s\n' "$1"; }
fail() { printf '[FALHA] %s\n' "$1"; FAIL=1; }
echo "=== Harness_PES doctor ==="
if command -v git >/dev/null 2>&1; then
  ok "git instalado ($(git --version))"
else
  fail "git não encontrado"
fi
if [ -n "$(git config user.name 2>/dev/null || true)" ] && [ -n "$(git config user.email 2>/dev/null || true)" ]; then
  ok "identidade Git configurada ($(git config user.name) <$(git config user.email)>)"
else
  warn "git user.name ou user.email por configurar"
fi
if command -v docker >/dev/null 2>&1; then
  if docker info >/dev/null 2>&1; then
    ok "docker acessível ($(docker --version))"
  else
    fail "docker instalado mas sem acesso ao daemon (verifica Engine running e grupo docker)"
  fi
else
  fail "docker não encontrado"
fi
if command -v copier >/dev/null 2>&1; then
  ok "copier instalado ($(copier --version))"
else
  fail "copier não encontrado (instala com: pipx install copier)"
fi
for f in copier.yml template/pom.xml.jinja .github/workflows/ci.yml; do
  if [ -f "$f" ]; then
    ok "ficheiro presente: $f"
  else
    fail "ficheiro em falta: $f"
  fi
done
if [ "$FAIL" -ne 0 ]; then
  echo "Resultado: falhou uma ou mais verificações." >&2
  exit 1
fi
echo "Resultado: ambiente do harness pronto."