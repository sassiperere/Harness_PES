Harness_PES

Harness reutilizável para criar projetos Java 25 / Maven prontos a trabalhar com agentes de desenvolvimento.

Pré-requisitos

- Git
- Docker
- Copier (https://copier.readthedocs.io) (pipx install copier)
- Para abrir o ambiente: VS Code com a extensão Dev Containers

Criar um projeto

copier copy https://github.com/sassiperere/Harness_PES meu-projeto

O Copier pergunta o nome do projeto, group_id, artifact_id, pacote Java e versão.

Depois, abrir a pasta meu-projeto no VS Code, escolher Dev Containers: Reopen in Container e correr:

./mvnw -B verify

O que o projeto gerado inclui

- Build e testes: Maven Wrapper, testes unitários (*Test.java) e de integração (*IT.java).
- Qualidade: Enforcer, Spotless, Error Prone, NullAway, SpotBugs e cobertura JaCoCo mínima de 70%.
- Ambiente: Dev Container com utilizador sem root.
- CI: build dentro da imagem do Dev Container, Gitleaks e Dependabot.
- Agente (Claude Code): CLAUDE.md, permissões, hooks e skills em .claude/.
- Diagnóstico: ./scripts/doctor.sh.

Limitações de segurança

As permissões e os hooks protegem contra descuidos, mas não isolam o agente. O Dev Container não restringe a rede e pode receber as credenciais Git do computador.

Desenvolver o harness

./scripts/doctor.sh   # verifica as ferramentas necessárias
./scripts/verify.sh   # gera um projeto de teste e corre o build em Docker

verify.sh usa o último commit mais as alterações locais ao template (--vcs-ref=HEAD).

Registo da validação da análise estática: docs/analise-estatica.md (docs/analise-estatica.md).
