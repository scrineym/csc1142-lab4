FROM storm:2.6.0

# Download the pre-built storm-starter examples JAR
USER root
RUN curl -sL -o /storm-starter.jar \
    https://repo1.maven.org/maven2/org/apache/storm/storm-starter/2.6.0/storm-starter-2.6.0.jar && \
    chown storm:storm /storm-starter.jar

USER storm
