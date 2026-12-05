FROM eclipse-temurin:21-jre

WORKDIR /opt/lavalink

RUN apt-get update \
    && apt-get install -y --no-install-recommends curl ca-certificates \
    && curl -fL --retry 3 https://github.com/lavalink-devs/Lavalink/releases/latest/download/Lavalink.jar -o Lavalink.jar \
    && apt-get purge -y --auto-remove curl \
    && rm -rf /var/lib/apt/lists/*

COPY application.yml ./application.yml

EXPOSE 2333

CMD ["sh", "-c", "exec java -XX:+UseG1GC -XX:MaxRAMPercentage=75.0 -XX:-CreateCoredumpOnCrash -jar Lavalink.jar"]
