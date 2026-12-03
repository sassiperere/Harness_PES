---
name: verify-and-diagnose
description: Diagnostica falhas de ambiente, compilação, análise estática, testes ou cobertura em projetos Java/Maven. Usar quando ./mvnw verify falhar ou antes de depurar erros de build.
---

## Passos de diagnóstico

1. Se houver erro de ambiente (Java, Maven wrapper, Docker), correr `./scripts/doctor.sh`.
2. Identificar a etapa exata que falhou em `./mvnw -B clean verify` (nunca usar `-DskipTests` nem flags `-D...skip`):
   - **Enforcer**: confirmar versão de Java ≥ 25, Maven ≥ 3.10.0 e dependências em conflito no `pom.xml`.
   - **Spotless**: correr `./mvnw spotless:apply` para corrigir espaços no fim das linhas e quebra de linha final.
   - **NullAway**: o pacote usa `@NullMarked`; adicionar `org.jspecify.annotations.Nullable` onde `null` for válido ou `Objects.requireNonNull` quando não for nulo.
   - **Error Prone / SpotBugs**: corrigir o bug reportado no código ou bytecode (ex.: exceção criada e não lançada).
   - **JaCoCo (< 0.70)**: adicionar testes unitários em `*Test.java` (testes `*IT.java` correm noutro processo e não contam) e validar com `./mvnw -B clean verify`.