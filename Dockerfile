FROM eclipse-temurin:21-jre

WORKDIR /app

COPY target/bank-loan.war app.war

EXPOSE 7070

ENTRYPOINT ["java", "-jar", "app.war"]