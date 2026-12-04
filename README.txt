Harness_PES

Harness reutilizável (template Copier) para criar projetos Java 25 / Maven prontos a trabalhar com agentes de desenvolvimento.
Nota: a raiz deste repositório contém o gerador (copier.yml e template/), não o projeto Java em si.

Pré-requisitos

- Git
- Docker (daemon ativo e utilizador com acesso ao socket)
- Copier (https://copier.readthedocs.io) — ex.: pipx install copier
- Opcional (ambiente integrado): VS Code com a extensão Dev Containers
- Opcional (agente de IA): Claude Code CLI (claude) com conta ou chave API Anthropic

1. Criar um projeto novo (sempre numa pasta FORA de Harness_PES)

Opção A — Direto do GitHub (não precisa de clonar este repositório):
  copier copy https://github.com/sassiperere/Harness_PES /tmp/meu-projeto

Opção B — A partir de uma pasta local (após git clone ou descompactar o ZIP):
  copier copy /caminho/para/Harness_PES /tmp/meu-projeto

O Copier pergunta: project_name, group_id, artifact_id, package_name e version.

2. Arrancar o projeto gerado

Entra na pasta criada e segue o README.md gerado lá dentro:
  cd /tmp/meu-projeto

- Com VS Code: abrir /tmp/meu-projeto no VS Code e escolher Dev Containers: Reopen in Container
  (ativa a firewall automaticamente no arranque) e correr no terminal do container:
    ./scripts/doctor.sh
    ./mvnw -B clean verify
    java -jar target/<artifact_id>-<version>.jar Ana

- Sem VS Code (Docker CLI): o README.md do projeto gerado mostra os comandos equivalentes com docker build / docker run.

- Com Claude Code: o binário `claude` não vem pré-instalado na imagem Docker.
  Com `claude` instalado e autenticado (conta ou chave API Anthropic), correr `claude` dentro do projeto.

  O README.md gerado também explica como testar o hook guard-bash.sh sem gastar créditos da API.

3. O que o projeto gerado inclui

- Build e testes: Maven Wrapper (3.10.0), testes unitários (*Test.java) e de integração.
- Qualidade: Enforcer, Spotless, Error Prone, NullAway (@NullMarked), SpotBugs e cobertura JaCoCo mínima de 70%.
- Ambiente: Dev Container sem root (USER ubuntu) com firewall de saída (iptables/ip6tables: apenas DNS e HTTPS para repo.maven.apache.org, api.anthropic.com e marketplace.visualstudio.com).
- CI: build dentro da imagem do Dev Container (com cache Maven), Gitleaks e Dependabot.
- Agente (Claude Code): CLAUDE.md, permissões (deny/ask/allow), hooks determinísticos (SessionStart, PreToolUse, PostToolUse) e skills em .claude/.
- Diagnóstico: ./scripts/doctor.sh.

4. Validar ou desenvolver o próprio harness

Só precisas deste passo se quiseres testar ou alterar o template (quem só gera um projeto pode saltar).

Se ainda estás só a ver no GitHub, clona primeiro (ou descompacta o ZIP e entra na pasta):

  git clone https://github.com/sassiperere/Harness_PES.git
  cd Harness_PES

Depois corre os scripts da raiz:

  ./scripts/doctor.sh      # verifica Git, Docker, Copier e ficheiros do harness
  ./scripts/test-guard.sh  # testa os 12 casos bloqueados/permitidos do hook guard-bash.sh
  ./scripts/verify.sh      # gera um projeto temporário com copier e corre ./mvnw -B clean verify em Docker

Nota: verify.sh usa --vcs-ref=HEAD (inclui commits em HEAD e alterações tracked; ficheiros novos precisam de git add).

5. Limitações de segurança e reprodutibilidade

- Permissões e hooks reduzem descuidos; o isolamento real depende de correr dentro do container sem root e com a firewall ativa.
- A firewall (init-firewall.sh) aplica-se no arranque do Dev Container e resolve os IPs permitidos apenas no arranque; o VS Code pode encaminhar credenciais Git do host.
- O Claude Code CLI (claude) não vem pré-instalado na imagem Docker.
- As imagens Docker usam tags.

6. Documentação complementar

- Arquitetura, decisões técnicas e limitações: docs/arquitetura-e-decisoes.md
- Provas de falha da análise estática: docs/analise-estatica.md