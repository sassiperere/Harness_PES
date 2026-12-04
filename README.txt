Harness_PES

Harness reutilizável para criar projetos Java 25 / Maven prontos a trabalhar com agentes de desenvolvimento.

Pré-requisitos

- Git
- Docker
- Copier (https://copier.readthedocs.io) (pipx install copier)
- Para abrir o ambiente: VS Code com a extensão Dev Containers
- Para usar o agente configurado: Claude Code CLI (`claude`) com conta ou chave API Anthropic

Criar um projeto (sempre numa pasta FORA de Harness_PES)

A partir do GitHub:
copier copy https://github.com/sassiperere/Harness_PES /tmp/meu-projeto

Ou a partir desta pasta local (com --defaults para aceitar os valores por omissão):
copier copy --defaults . /tmp/meu-projeto

O Copier pergunta o nome do projeto, group_id, artifact_id, pacote Java e versão.

Depois, entrar em /tmp/meu-projeto, abrir no VS Code (Dev Containers: Reopen in Container) ou correr via Docker (ver README.md gerado) e executar:

./scripts/doctor.sh
./mvnw -B verify

Para usar o agente de IA nesse projeto, correr `claude` dentro da pasta do projeto (no Dev Container ou terminal com Java 25).

O que o projeto configurado inclui

- Build e testes: Maven Wrapper (3.10.0), testes unitários (*Test.java) e de integração (*IT.java).
- Qualidade: Enforcer, Spotless, Error Prone, NullAway, SpotBugs e cobertura JaCoCo mínima de 70%.
- Ambiente: Dev Container sem root (USER ubuntu) com firewall de saída (iptables: apenas HTTPS para repo.maven.apache.org, api.anthropic.com e marketplace.visualstudio.com).
- CI: build dentro da imagem do Dev Container (com cache Maven), Gitleaks e Dependabot.
- Agente (Claude Code): CLAUDE.md, permissões (deny/ask/allow), hooks determinísticos (SessionStart, PreToolUse, PostToolUse) e skills em .claude/.
- Diagnóstico: ./scripts/doctor.sh.

Limitações de segurança e reprodutibilidade~

As permissões e os hooks protegem contra descuidos, mas não isolam o agente. 
O Dev Container não restringe a rede e pode receber as credenciais Git do computador.

Desenvolver e validar o harness (na raiz de Harness_PES)

./scripts/doctor.sh      # verifica as ferramentas necessárias no host
./scripts/test-guard.sh  # testa os 12 casos bloqueados/permitidos do hook guard-bash.sh
./scripts/verify.sh      # gera um projeto temporário com copier e corre ./mvnw -B clean verify em Docker

verify.sh usa o último commit mais as alterações locais ao template (--vcs-ref=HEAD).

Documentação complementar
- Arquitetura, decisões e limitações: docs/arquitetura-e-decisoes.md
- Registo da validação da análise estática: docs/analise-estatica.md