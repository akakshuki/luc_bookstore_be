# Multi-stage build for Spring Boot application

# Stage 1: Build the application
FROM maven:3.8-openjdk-11 AS build

# Set working directory
WORKDIR /app

# Copy pom.xml and download dependencies
COPY pom.xml .
RUN mvn dependency:go-offline -B

# Copy source code
COPY src ./src

# Build the application
RUN mvn clean package -DskipTests

# Stage 2: Runtime image
FROM amazoncorretto:11-alpine

# Set working directory
WORKDIR /app

# Copy the built JAR from the build stage
COPY --from=build /app/target/bookstore-0.0.1-SNAPSHOT.jar app.jar

# Expose port
EXPOSE 8080

# Environment variables for database connection (with defaults)
# ENV DB_HOST=mysql \
#     DB_PORT=3306 \
#     DB_NAME=bookdb \
#     DB_USERNAME=bookstore \
#     DB_PASSWORD=bookstorepassword \
#     JWT_SECRET=bookstoreSecretKey \
#     JWT_EXPIRATION=31536000000

# Run the application
# ENTRYPOINT ["java", "-jar", "app.jar"]
