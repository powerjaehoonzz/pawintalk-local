# syntax=docker/dockerfile:1
# Shared multi-stage build for every Spring Boot service.
# Build context = the service directory (see docker-compose.local.yml).
FROM eclipse-temurin:17-jdk-noble AS build
WORKDIR /src
COPY . .
# The Gradle cache is shared across services and retried: Maven Central lookups fail intermittently.
RUN --mount=type=cache,target=/root/.gradle \
    sed -i 's/\r$//' gradlew && chmod +x gradlew \
 && for i in 1 2 3; do \
      ./gradlew bootJar -x test --no-daemon -Dorg.gradle.jvmargs=-Xmx768m && break; \
      [ "$i" = 3 ] && exit 1; echo "gradle failed, retry $i"; sleep 10; \
    done \
 && cp "$(ls build/libs/*.jar | grep -v -- '-plain' | head -1)" /app.jar

FROM eclipse-temurin:17-jre-noble
WORKDIR /application
COPY --from=build /app.jar app.jar
ENTRYPOINT ["java", "-XX:MaxRAMPercentage=60", "-jar", "app.jar"]
