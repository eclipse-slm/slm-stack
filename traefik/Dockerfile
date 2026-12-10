FROM traefik:v3.8.0
MAINTAINER Matthias Schneider (matthias.schneider@ipa.fraunhofer.de)

ENV SLM_HOSTNAME="your-slm-hostname" \
    SLM_IP="" \
    VAULT_APP_ROLE_ROLE_ID="your-vault-app-role-role-id" \
    VAULT_APP_ROLE_SECRET_ID="your-vault-app-role-secret-id"

# Install APK packages
RUN apk --no-cache add curl nano
# OpenBao agent (fetches the certificates of Traefik): the static binary of the upstream OpenBao image. The build
# context "openbao" is set by build/docker-compose.yml to openbao/openbao with the version of the FROM line of
# openbao/Dockerfile.
COPY --from=openbao /usr/bin/bao /usr/bin/bao
# Copy config for the OpenBao agent
ADD vault vault
# Configure Entrypoint
ADD configuration-entrypoint.sh /configuration-entrypoint.sh
RUN chmod +x /configuration-entrypoint.sh
# Copy config for certs
ADD certs certs

ENTRYPOINT ["/configuration-entrypoint.sh"]
CMD ["traefik"]