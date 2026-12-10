FROM openbao/openbao:2.7.3

# OpenBao is the open-source fork of Vault (MPL 2.0, Linux Foundation) with the same API and CLI. The upstream image
# links vault -> bao, so scripts and health checks that call vault keep working.

# Packages are installed as root, OpenBao itself runs as the upstream user openbao.
USER root

RUN apk update && \
    apk upgrade && \
    apk add bash curl jq ca-certificates && \
    rm -rf /var/cache/apk/*

# /openbao/config/root and /openbao/file (integrated storage, OpenBao has no file storage) are mounted as named volumes: a new volume takes over the owner of the
# directory in the image, so both have to exist here and belong to openbao. /opt/openbao/ca receives the SLM root CA at
# startup.
RUN mkdir -p /openbao/config/root /openbao/file /opt/openbao/ca && \
    chown -R openbao:openbao /openbao/config /openbao/file /opt/openbao/ca

COPY --chown=openbao:openbao config.json /etc/openbao.d/
COPY --chown=openbao:openbao --chmod=0755 startup.sh /opt/openbao/startup.sh

# Go reads the certificates in SSL_CERT_DIR in addition to the system bundle, so the SLM root CA can be trusted without
# writing to the system trust store (which needs root).
ENV SSL_CERT_DIR=/opt/openbao/ca \
    BAO_ADDR=http://127.0.0.1:8200

USER openbao

ENTRYPOINT ["/usr/bin/dumb-init", "--"]
CMD ["bash", "/opt/openbao/startup.sh"]
