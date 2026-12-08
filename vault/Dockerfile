FROM hashicorp/vault:2.2.2

# Packages are installed as root, Vault itself runs as the upstream user vault (since 2.x).
USER root

RUN apk update && \
    apk upgrade && \
    apk add bash curl jq ca-certificates && \
    rm -rf /var/cache/apk/*

# /vault/config/root and /vault/file are mounted as named volumes: a new volume takes over the owner of the directory
# in the image, so both have to exist here and belong to vault. /opt/vault/ca receives the SLM root CA at startup.
RUN mkdir -p /vault/config/root /opt/vault/ca && \
    chown -R vault:vault /vault/config /vault/file /opt/vault/ca

COPY --chown=vault:vault config.json /etc/vault.d/
COPY --chown=vault:vault --chmod=0755 startup.sh /opt/vault/startup.sh

# Go reads the certificates in SSL_CERT_DIR in addition to the system bundle, so the SLM root CA can be trusted without
# writing to the system trust store (which needs root).
ENV SSL_CERT_DIR=/opt/vault/ca

USER vault

CMD ["bash", "/opt/vault/startup.sh"]
