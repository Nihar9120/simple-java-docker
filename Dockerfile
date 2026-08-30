# Pull a base image which gives all required tools and libraries
FROM eclipse-temurin:17-jdk-alpine

# Create a folder where the app code will be stored
WORKDIR /app

# Copy the source code from your HOST machine to your Container
COPY src/Main.java /app/Main.java

# Compile the Application code
RUN javac Main.java

# Run the Application
CMD ["java","Main"]
