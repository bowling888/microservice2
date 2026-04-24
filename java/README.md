# Java Service

- Runtime: Java 21 (JRE)
- Package manager: Maven
- Dependencies file: `pom.xml`
- Source code: `src/main/java/com/example/App.java`

## Environment variables

- `DATABASE_URI`
- `REDIS_ENDPOINT`
- `PORT` (default `8080`)

## Run locally

```bash
mvn clean package
DATABASE_URI="postgres://local" REDIS_ENDPOINT="redis://local" java -jar target/java-config-service-1.0.0-jar-with-dependencies.jar
```

## Automation

```bash
chmod +x script.bash
DATABASE_URI="postgres://local" REDIS_ENDPOINT="redis://local" ./script.bash
```
