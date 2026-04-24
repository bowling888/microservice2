package com.example;

import io.javalin.Javalin;
import java.util.Map;

public class App {
  public static void main(String[] args) {
    int port = Integer.parseInt(System.getenv().getOrDefault("PORT", "8080"));
    Javalin app = Javalin.create().start(port);

    app.get("/", ctx -> ctx.json(Map.of(
      "service", "java",
      "status", "ok",
      "config", Map.of(
        "database_url", System.getenv().getOrDefault("DATABASE_URI", ""),
        "redis_endpoint", System.getenv().getOrDefault("REDIS_ENDPOINT", "")
      )
    )));
  }
}
