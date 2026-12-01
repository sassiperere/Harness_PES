# app

Projeto Java 25 com Maven.

## Comandos

```bash
./mvnw verify                          # compila, testes unitários e de integração
java -jar target/app-0.1.0-SNAPSHOT.jar Ana
```

## Ambiente

Abrir esta pasta no VS Code e escolher **Dev Containers: Reopen in Container**
(precisa de Docker e da extensão Dev Containers).

## Qualidade

`./mvnw verify` falha se alguma destas verificações falhar.

| Ferramenta | O que verifica |
|---|---|
| Enforcer | versões de Java e Maven, conflitos de dependências |
| Spotless | formatação (`./mvnw spotless:apply` corrige) |
| Error Prone | erros comuns, durante a compilação |
| NullAway | possíveis `NullPointerException` em código `@NullMarked` |
| SpotBugs | padrões de erro no bytecode |
| JaCoCo | pelo menos 70% das linhas cobertas |

Relatório de cobertura: `target/site/jacoco/index.html`.

## Testes

- `*Test.java`: unitários (Surefire).
- `*IT.java`: integração, correm sobre o JAR (Failsafe).
