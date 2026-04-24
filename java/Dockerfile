FROM maven:3.9-eclipse-temurin-21-alpine AS builder
WORKDIR /app
COPY pom.xml ./
COPY src ./src
RUN mvn -q clean package -DskipTests

FROM eclipse-temurin:21-jre-alpine
WORKDIR /app
COPY --from=builder /app/target/java-config-service-1.0.0-jar-with-dependencies.jar ./app.jar
EXPOSE 8080
CMD ["java", "-jar", "app.jar"]
