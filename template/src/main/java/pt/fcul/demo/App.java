package pt.fcul.demo;

import org.jspecify.annotations.Nullable;

public final class App {

  private App() {}

  public static String greet(@Nullable String name) {
    String who = name == null || name.isBlank() ? "mundo" : name.strip();
    return "Ola, " + who + "!";
  }

  public static void main(String[] args) {
    System.out.println(greet(args.length > 0 ? args[0] : null));
  }
}
