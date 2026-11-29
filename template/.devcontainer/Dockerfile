FROM maven:3.10.0-eclipse-temurin-25-noble

RUN apt-get update \
 && apt-get install -y --no-install-recommends git unzip \
 && rm -rf /var/lib/apt/lists/*

# A imagem oficial define MAVEN_CONFIG=/root/.m2, que o mvnw leria como argumento.
ENV MAVEN_CONFIG=""

# O utilizador "ubuntu" (sem root) já vem na imagem base noble.
USER ubuntu
