package pt.fcul.demo;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.nio.file.Files;
import java.nio.file.Path;
import java.util.concurrent.TimeUnit;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

/** Teste de integração: executa o JAR empacotado, como um utilizador faria. */
class AppIT {

  @Test
  void packagedJarGreetsTheGivenName(@TempDir Path dir) throws Exception {
    String java = Path.of(System.getProperty("java.home"), "bin", "java").toString();
    Path output = dir.resolve("stdout.txt");
    Process process =
        new ProcessBuilder(java, "-jar", System.getProperty("app.jar"), "Ana")
            .redirectOutput(output.toFile())
            .redirectError(ProcessBuilder.Redirect.INHERIT)
            .start();

    // O @Timeout do JUnit não interrompe uma leitura bloqueada; o limite tem de ser no processo.
    try {
      assertTrue(process.waitFor(30, TimeUnit.SECONDS), "o JAR nao terminou em 30 s");
    } finally {
      process.destroyForcibly().waitFor();
    }

    assertEquals(0, process.exitValue());
    assertEquals("Ola, Ana!", Files.readString(output).strip());
  }
}
