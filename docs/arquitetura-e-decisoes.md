## 1. Arquitetura do repositório
O repositório divide-se em duas camadas:
- **Raiz do harness (`Harness_PES/`)**: contém a definição do gerador (`copier.yml`), os scripts de diagnóstico e verificação (`scripts/doctor.sh`, `scripts/test-guard.sh`, `scripts/verify.sh`), a documentação (`README.txt`, `docs/`) e os workflows de CI/segurança do próprio harness (`.github/`).

- **Molde parametrizado (`template/`)**: tudo o que é copiado para cada projeto gerado pelo Copier — build Java 25/Maven (`pom.xml.jinja`, `.mvn/`), ambiente isolado (`.devcontainer/`), agente Claude Code (`CLAUDE.md.jinja`, `.claude/`), diagnóstico (`scripts/doctor.sh`), testes (`*Test.java`, `*IT.java`) e workflows próprios (`.github/`).

## 2. Decisões técnicas
- **Copier com sufixo `.jinja` seletivo**: apenas ficheiros parametrizados levam `.jinja` (removido ao gerar). Workflows do GitHub Actions ficam sem `.jinja` para evitar colisão entre `${{ ... }}` e Jinja2; propriedades Maven `${...}` coexistem com `{{ ... }}` em `pom.xml.jinja`. O ficheiro `{{ _copier_conf.answers_file }}.jinja` gera `.copier-answers.yml` para permitir `copier update`.

- **Análise estática em camadas (`pom.xml.jinja` + `.mvn/jvm.config`)**:

  - **Enforcer (`3.6.3`)**: exige Java ≥ 25, Maven ≥ 3.10.0 e `dependencyConvergence`.
  - **Error Prone (`2.52.0`) + NullAway (`0.14.4`, `OnlyNullMarked=true`)**: analisam durante a compilação (`javac`); `.mvn/jvm.config` abre os pacotes internos `jdk.compiler` necessários no Java 25. `package-info.java` ativa `@NullMarked` via JSpecify (`1.0.0`).
  - **SpotBugs (`4.10.5.0`)**: analisa o bytecode (`.class`) após a compilação, complementando o Error Prone (deteta bugs mesmo em compilações incrementais onde o `javac` é saltado).
  - **JaCoCo (`0.8.15`)**: mínimo de 70% de linhas em testes unitários (`*Test.java`). `AppTest` cobre `App.main` porque `AppIT` corre noutro processo (`java -jar`) e não conta para a cobertura; recomenda-se `./mvnw -B clean verify` localmente para não acumular `jacoco.exec`.
- **Spotless (`3.12.0`)**. Mantiveram-se `<trimTrailingWhitespace/>` e `<endWithNewline/>`.
- **Dev Container sem `root` e firewall de saída (`init-firewall.sh`)**: utiliza `USER ubuntu`, no `postStartCommand` ativa `iptables`/`ip6tables` em modo *fail-closed*. O script fica em `/usr/local/bin/` (dono `root`) com `sudoers` restrito a zero argumentos (`""`).
- **CI dentro da imagem do Dev Container + cache `.m2`**:
  - A CI da raiz gera um projeto com Copier e valida-o dentro da imagem de `.devcontainer/Dockerfile`, garantindo paridade Dev ↔ CI.
- **Gitleaks via Docker oficial**: corre `ghcr.io/gitleaks/gitleaks:latest` sem `root`, em volume `:ro` e com `fetch-depth: 0` para analisar todo o histórico sem exigir `GITLEAKS_LICENSE`.
- **Agente Claude Code (`CLAUDE.md.jinja`, `.claude/`)**: combina instruções (`CLAUDE.md`), *progressive disclosure* (`.claude/skills/`), permissões estáticas (`deny` → `ask` → `allow` em `settings.json`) e hooks determinísticos (`SessionStart` corre `doctor.sh`, `PreToolUse` bloqueia flags `-Dskip*`/`--force`/`+ref` com `exit 2` validado por `scripts/test-guard.sh`, `PostToolUse` corre `./mvnw -q spotless:apply` em `.java`).

## 3. Limitações conhecidas
- **Firewall baseada em resolução no arranque**: `init-firewall.sh` resolve os IPs permitidos apenas no `postStartCommand` (não acompanha mudanças dinâmicas de IP em CDN e não corre automaticamente em `docker run` fora do Dev Container).
- **Credenciais Git do host**: o VS Code pode encaminhar credenciais/agente Git do computador para dentro do Dev Container.
- **Spotless sem formatador de AST**: verifica espaços finais e quebra de linha final, mas não impõe indentação completa.
- **Claude Code não pré-instalado**: o binário `claude` não vem na imagem Docker nem arranca sozinho; o utilizador arranca-o manualmente com a sua conta/chave API.

## 4. Evidências de validação
- Provas de falha da análise estática: [docs/analise-estatica.md](analise-estatica.md).
- Validação do hook `guard-bash.sh`: `./scripts/test-guard.sh`.
- Validação ponta-a-ponta do harness: `./scripts/verify.sh`.