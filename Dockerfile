# ==========================================
# PHASE 1: THE BUILDER (Heavy lifting)
# ==========================================
FROM maven:3.9.14-eclipse-temurin-21 AS build

WORKDIR /app

COPY pom.xml .
RUN mvn dependency:go-offline -B

COPY src ./src
RUN mvn clean package -DskipTests


# ==========================================
# PHASE 2: THE RUNNER (Lightweight & Fast)
# ==========================================
FROM eclipse-temurin:21-jre

WORKDIR /app

# Wildcard = version-agnostic; won't match the .jar.original file
COPY --from=build /app/target/*.jar app.jar

EXPOSE 8080

# Tuned for Render's 512MB free tier: cap heap ~60%, light GC
ENTRYPOINT ["java", "-XX:MaxRAMPercentage=60", "-XX:+UseSerialGC", "-jar", "/app/app.jar"]