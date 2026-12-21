ARG KC_VERSION=26.8

FROM quay.io/keycloak/keycloak:${KC_VERSION} AS builder

# Enable health and metrics support
ARG KC_HEALTH_ENABLED=true
ENV KC_HEALTH_ENABLED=${KC_HEALTH_ENABLED}
ARG KC_METRICS_ENABLED=true
ENV KC_METRICS_ENABLED=${KC_METRICS_ENABLED}

WORKDIR /opt/keycloak
# copy custom spi jar
# COPY spi /opt/keycloak/providers

# Build optimized Keycloak
RUN /opt/keycloak/bin/kc.sh build --db=postgres

FROM quay.io/keycloak/keycloak:${KC_VERSION}

COPY --from=builder /opt/keycloak/ /opt/keycloak/

# change these values to point to a running postgres instance
ARG KC_DB=postgres
ENV KC_DB=${KC_DB}

EXPOSE 8080

ENTRYPOINT ["/opt/keycloak/bin/kc.sh"]
