package pt.fcul.demo;

import static org.junit.jupiter.api.Assertions.assertEquals;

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
}
