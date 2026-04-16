
# STAGE 1: BUILD THE APPLICATION 
# Use Maven + Java 21 image to build the app
FROM maven:3.9.9-eclipse-temurin-21 AS build
 
# Set working directory inside container
WORKDIR /app
 
# Copy all project files (pom.xml + src folder) into container
COPY . .
 
# Run Maven build command
RUN mvn clean package
 
 
# STAGE 2: RUN THE APPLICATION
# Use lightweight Java runtime (smaller image size)
FROM eclipse-temurin:21-jdk-alpine
 
# Set working directory
WORKDIR /app
 
# Copy the JAR file from build stage to this stage
# --from=build → refers to first stage
# Copies generated JAR and renames it as app.jar
COPY --from=build /app/target/*.jar app.jar
 
# Expose port 8080 (application runs on this port)
EXPOSE 8080
 
# Command to run when container starts
# Runs the Java application
CMD ["sh", "-c", "java -jar app.jar && tail -f /dev/null"]
