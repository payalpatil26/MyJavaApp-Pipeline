FROM openjdk:11-jre-slim
WORKDIR /app
# copy the built jar (wildcard used so exact jar name doesn't matter)
COPY target/*.jar MyJavaApp.jar
EXPOSE 8080
CMD ["java", "-jar", "/app/MyJavaApp.jar"]
