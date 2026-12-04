FROM maven:3.10.0-eclipse-temurin-25-noble

RUN apt-get update \
 && apt-get install -y --no-install-recommends git unzip iptables sudo \
 && rm -rf /var/lib/apt/lists/*

# A imagem oficial define MAVEN_CONFIG=/root/.m2, que o mvnw leria como argumento.
ENV MAVEN_CONFIG=""

# O utilizador "ubuntu" só pode usar sudo para ativar a firewall.
COPY init-firewall.sh /usr/local/bin/init-firewall.sh
RUN chmod 755 /usr/local/bin/init-firewall.sh \
 && echo 'ubuntu ALL=(root) NOPASSWD: /usr/local/bin/init-firewall.sh ""' > /etc/sudoers.d/firewall \
 && chmod 440 /etc/sudoers.d/firewall

# O utilizador "ubuntu" (sem root) já vem na imagem base noble.
USER ubuntu
