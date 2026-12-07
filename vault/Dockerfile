FROM hashicorp/vault:2.2.2

# The upstream image runs as the user vault since 2.x. This image needs root: packages are installed here, the startup
# script adds the SLM root CA to the trust store, and the volumes of existing installations belong to root.
USER root

RUN apk update && \
    apk upgrade && \
    apk add bash curl jq ca-certificates

COPY config.json /etc/vault.d/
COPY startup.sh /opt/vault/startup.sh

RUN chmod +x /opt/vault/startup.sh

CMD ["sh", "/opt/vault/startup.sh"]
