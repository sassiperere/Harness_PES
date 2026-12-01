package pt.fcul.demo;

import static org.junit.jupiter.api.Assertions.assertEquals;

import java.io.ByteArrayOutputStream;
import java.io.PrintStream;
import java.nio.charset.StandardCharsets;
import org.junit.jupiter.api.Test;

class AppTest {

  @Test
  void greetsByNameWithoutSurroundingSpaces() {
    assertEquals("Ola, Ana!", App.greet("  Ana "));
  }

  @Test
  void greetsTheWorldWhenThereIsNoName() {
    assertEquals("Ola, mundo!", App.greet(null));
    assertEquals("Ola, mundo!", App.greet("   "));
  }

  @Test
  void mainPrintsTheGreeting() {
    PrintStream original = System.out;
    ByteArrayOutputStream captured = new ByteArrayOutputStream();
    System.setOut(new PrintStream(captured, true, StandardCharsets.UTF_8));
    try {
      App.main(new String[] {"Ana"});
    } finally {
      System.setOut(original);
    }
    assertEquals("Ola, Ana!", captured.toString(StandardCharsets.UTF_8).strip());
  }
}
