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

## Testes

- `*Test.java`: unitários (Surefire).
- `*IT.java`: integração, correm sobre o JAR (Failsafe).
