FROM maven:3-eclipse-temurin-25-alpine AS builder

COPY pom.xml .

RUN mkdir -p /root/.m2 && \
    mkdir /root/.m2/repository

# Maven Central rate limits shared CI runners, and Maven's own retries give up
# within a minute. -U makes a new attempt ask again for what failed before.
RUN for i in 1 2 3; do \
        mvn dependency:go-offline -U --no-transfer-progress && exit 0; \
        [ "$i" = 3 ] || sleep $((i * 60)); \
    done; exit 1

COPY src/ /src/

RUN mvn clean install -DskipTests --no-transfer-progress

FROM eclipse-temurin:25-jre-alpine

RUN apk add --no-cache --upgrade ca-certificates openssl 

COPY --from=builder /target/localega-doa-*.jar /localega-doa.jar

COPY docker-entrypoint.sh /usr/local/bin/docker-entrypoint.sh

RUN chmod +x /usr/local/bin/docker-entrypoint.sh

USER 65534

ENTRYPOINT ["/usr/local/bin/docker-entrypoint.sh"]

CMD ["java", "-jar", "/localega-doa.jar"]
