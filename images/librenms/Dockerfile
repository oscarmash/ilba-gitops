FROM docker.io/librenms/librenms:26.11.0

LABEL org.opencontainers.image.title="ILBA LibreNMS"
LABEL org.opencontainers.image.description="LibreNMS with Keycloak Socialite provider and ILBA Root CA"
LABEL org.opencontainers.image.version="26.11.0-1"

USER root

WORKDIR /opt/librenms

# Install ILBA Root CA
COPY ilba-root-ca.crt /usr/local/share/ca-certificates/ilba-root-ca.crt

RUN update-ca-certificates

# Install Keycloak Socialite provider
RUN su librenms -s /bin/sh -c \
    'lnms plugin:add socialiteproviders/keycloak 5.3.0 --no-interaction'

# Verify Keycloak provider installation
RUN php -r 'require "/opt/librenms/vendor/autoload.php"; \
    if (!class_exists("SocialiteProviders\\Keycloak\\Provider")) { \
        exit(1); \
    } \
    echo "Keycloak Socialite provider installed successfully\n";'

USER root
