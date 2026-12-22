FROM maven:3.9-eclipse-temurin-8
WORKDIR /app
COPY . .
RUN mvn -q -B compile dependency:copy-dependencies
CMD ["sh","-c","CP='target/classes:target/dependency/*'; java -cp \"$CP\" cs601.project4.UserService docker/config.json & java -cp \"$CP\" cs601.project4.EventService docker/config.json & exec java -cp \"$CP\" cs601.project4.WebService docker/config.json"]
