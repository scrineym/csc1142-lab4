FROM storm:2.6.0

# Copy the pre-built storm-starter examples JAR from local directory
USER root
COPY storm-starter-2.6.0.jar /storm-starter.jar
RUN chown storm:storm /storm-starter.jar

USER storm
