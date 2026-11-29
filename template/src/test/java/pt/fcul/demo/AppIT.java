package pt.fcul.demo;

import static org.junit.jupiter.api.Assertions.assertEquals;

import java.nio.charset.StandardCharsets;
import java.nio.file.Path;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.Timeout;

/** Teste de integração: executa o JAR empacotado, como um utilizador faria. */
class AppIT {

  @Test
  @Timeout(30)
  void packagedJarGreetsTheGivenName() throws Exception {
    String java = Path.of(System.getProperty("java.home"), "bin", "java").toString();
    Process process =
        new ProcessBuilder(java, "-jar", System.getProperty("app.jar"), "Ana")
            .redirectError(ProcessBuilder.Redirect.INHERIT)
            .start();

    String output = new String(process.getInputStream().readAllBytes(), StandardCharsets.UTF_8);

    assertEquals(0, process.waitFor());
    assertEquals("Ola, Ana!", output.strip());
  }
}
