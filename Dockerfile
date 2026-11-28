FROM gradle:8.8-jdk21 AS build
WORKDIR /home/gradle/src
COPY --chown=gradle:gradle . .
RUN gradle bootWar --no-daemon

FROM openjdk:22-jdk-slim
WORKDIR /app
COPY --from=build /home/gradle/src/build/libs/discografia-1.war app.war
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "app.war"]