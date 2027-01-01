# Runtime stage using minimal Eclipse Temurin JRE 17
FROM eclipse-temurin:17-jre-alpine

# Set working directory inside container
WORKDIR /app

# Copy the packaged JAR artifact from Maven target directory
COPY target/java-cicd-demo-1.0.0.jar app.jar

# Expose application port
EXPOSE 8080

# Run the Java application
ENTRYPOINT ["java", "-jar", "app.jar"]
