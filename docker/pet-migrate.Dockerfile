# One-shot MongoDB (Liquibase) migration for pet-service; runs before the service starts.
FROM eclipse-temurin:17-jdk-noble
WORKDIR /src
COPY . .
RUN --mount=type=cache,target=/root/.gradle sed -i 's/\r$//' gradlew && chmod +x gradlew
CMD ["./gradlew", "mongoMigrate", "--no-daemon", "-Dorg.gradle.jvmargs=-Xmx768m"]
