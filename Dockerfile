# Stage 1: Build menggunakan Maven
FROM maven:3.9-eclipse-temurin-17 AS build
WORKDIR /app

# Copy pom.xml dan source code
COPY pom.xml .
COPY src ./src

# Build file .war
RUN mvn clean package -DskipTests

# Stage 2: Deploy ke Tomcat
FROM tomcat:10.1-jdk17-temurin
WORKDIR /usr/local/tomcat/webapps/

# Hapus aplikasi default dan copy hasil build
RUN rm -rf ROOT/
COPY --from=build /app/target/*.war ./ROOT.war

EXPOSE 8080
CMD ["catalina.sh", "run"]
