# ---------- ETAPA 1: BUILD ----------
FROM maven:3.9-eclipse-temurin-21 AS build

WORKDIR /app

# Copiamos só o pom para aproveitar caché
COPY pom.xml .

RUN mvn dependency:go-offline -B

# Copiamos o código fonte
COPY src ./src

# Compilamos sen tests
RUN mvn clean package -DskipTests -B


# ---------- ETAPA 2: RUNTIME ----------
FROM eclipse-temurin:21-jre-alpine

WORKDIR /app

# Copiamos o jar xerado na etapa anterior
COPY --from=build /app/target/*.jar /app.jar

EXPOSE 9020

CMD ["java", "-jar", "/app.jar"]
