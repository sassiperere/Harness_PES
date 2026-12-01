# Validação da análise estática (Etapa 2)
Executado no Dev Container (`maven:3.10.0-eclipse-temurin-25-noble`, utilizador `ubuntu`, sem root) em `template/`.
## Verificações provocadas e respetivos erros
1. NullAway (tirar @Nullable de greet em App.java):
[ERROR] /workspaces/Harness_PES/template/src/test/java/pt/fcul/demo/AppTest.java:[19,43] [NullAway] passing @Nullable parameter 'null' where @NonNull is required

2. SpotBugs (new RuntimeException("x"); em App.main, sem clean):
[ERROR] High: new RuntimeException(String) not thrown in pt.fcul.demo.App.main(String[]) [pt.fcul.demo.App] At App.java:[line 16] RV_EXCEPTION_NOT_THROWN

3. Error Prone (new RuntimeException("x"); em App.main, com ./mvnw -B clean verify):
[ERROR] /workspaces/Harness_PES/template/src/main/java/pt/fcul/demo/App.java:[16,5] [DeadException] Exception created but not thrown

4. Spotless (espaços no fim de uma linha em App.java):
[ERROR] Failed to execute goal com.diffplug.spotless:spotless-maven-plugin:3.12.0:check (default) on project app: The following files had format violations:

5. JaCoCo (@Disabled em AppTest.mainPrintsTheGreeting, com ./mvnw -B clean verify):
[WARNING] Rule violated for bundle app: lines covered ratio is 0.50, but expected minimum is 0.70
[ERROR] Failed to execute goal org.jacoco:jacoco-maven-plugin:0.8.15:check (report) on project app: Coverage checks have not been met. See log for details.

## Notas de configuração
- **Spotless**: removido `google-java-format` (`1.37.0`) por `InvocationTargetException` com o plugin; mantidas as regras `trimTrailingWhitespace` e `endWithNewline` na versão `3.12.0`.
- **JaCoCo**: `AppIT` corre o JAR noutro processo e não conta para a cobertura; localmente `jacoco.exec` acumula entre execuções se não for usado `clean`.