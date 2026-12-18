# Shared multi-stage build for every Spring Boot service.
# Build context = the service directory (see docker-compose.local.yml).
FROM eclipse-temurin:17-jdk-noble AS build
WORKDIR /src
COPY . .
RUN sed -i 's/\r$//' gradlew && chmod +x gradlew \
 && ./gradlew bootJar -x test --no-daemon -Dorg.gradle.jvmargs=-Xmx768m \
 && cp "$(ls build/libs/*.jar | grep -v -- '-plain' | head -1)" /app.jar

FROM eclipse-temurin:17-jre-noble
WORKDIR /application
COPY --from=build /app.jar app.jar
ENTRYPOINT ["java", "-XX:MaxRAMPercentage=60", "-jar", "app.jar"]
