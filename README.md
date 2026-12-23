# SLM stack

Container images of the third-party components that the Eclipse SLM stack is built on. Each image is an upstream image
plus the configuration SLM needs (entrypoints, themes, OpenBao agent templates, ...), or the plain upstream image when SLM
adds nothing. Every third-party image the stack deploys belongs here, also the plain ones: Dependabot can only follow the
`FROM` lines of Dockerfiles, not image references in the Ansible collection, so an image pinned only there would never be
updated. The images are deployed by the
[ansible-collection-slm](https://github.com/eclipse-slm/ansible-collection-slm) through the
[slm-installer](https://github.com/eclipse-slm/slm-installer).

| Image | Based on | What SLM adds |
|---|---|---|
| `aas-broker` | `eclipse-mosquitto` | Mosquitto configuration of the AAS broker |
| `aas-discovery` | `eclipsebasyx/aas-discovery` | Nothing: pins the version |
| `aas-environment` | `eclipsebasyx/aas-environment` | Nothing: pins the version |
| `aas-gui` | `eclipsebasyx/aas-gui` | SLM logo and primary colour |
| `aas-registry-log-mongodb` | `eclipsebasyx/aas-registry-log-mongodb` | Nothing: pins the version |
| `asset-link-registry` | `ghcr.io/industrial-asset-hub/asset-link-sdk/registry` | Nothing: pins the version |
| `consul` | `hashicorp/consul` | Entrypoint that adds the SLM root CA from OpenBao to the trust store |
| `consul-esm` | `hashicorp/consul-esm` | Nothing: pins the version |
| `docker-socket-proxy` | `tecnativa/docker-socket-proxy` | Nothing: pins the version |
| `keycloak` | `quay.io/keycloak/keycloak` | Database and path defaults, the `fabos` login theme (styles, images and the font Geist under the SIL Open Font License; pages and texts come from Keycloak) |
| `mariadb` | `mariadb` | Nothing: pins the version of the SLM databases (LTS series 11.8, Dependabot proposes patch updates only) |
| `mongo` | `mongo` | Nothing: pins the version |
| `oauth2-proxy` | `quay.io/oauth2-proxy/oauth2-proxy` | Nothing: pins the version |
| `openbao` | `openbao/openbao` | Server configuration and the startup script that initialises and unseals OpenBao (the open-source fork of Vault, MPL 2.0; the services use it through its Vault-compatible API) |
| `prometheus` | `prom/prometheus` | Scrape configuration (HTTP service discovery of prometheus-aas, 60 s and a keep list for the resources), startup script |
| `rabbitmq` | `rabbitmq` | Nothing: pins the version |
| `silo` | `pgsty/silo` | Nothing: pins the version |
| `submodel-registry-log-mongodb` | `eclipsebasyx/submodel-registry-log-mongodb` | Nothing: pins the version |
| `traefik` | `traefik` | OpenBao agent that fetches the certificates, dynamic configuration |

## Images and tags

`ghcr.io/eclipse-slm/slm-stack/<image>:<tag>`, e.g. `ghcr.io/eclipse-slm/slm-stack/keycloak:26.8.2`. The tag is the
version of the upstream component the image is based on. The only place that names it is the first `FROM` line of the
Dockerfile (`build/versions.sh` reads the tag from there, a `FROM` without a fixed version fails the build), so the tag
of a published image cannot differ from its content. To update a component, change that line.

The OpenBao agent in the `traefik` image is copied from the upstream image with the version of the `openbao` image
(build context `openbao` in `build/docker-compose.yml`).

The consumers pin these tags themselves (the Ansible collection `ansible-collection-slm` in `roles/env/defaults/main.yml`),
so a new version is deployed after the pin there is changed, see [Using a new version](#using-a-new-version).

Pull requests build the images without pushing them. A merge to `main` (or a push to a `release/*` branch) pushes them.

## Build locally

```
build/build.sh build              # all images
build/build.sh build keycloak     # one image
build/build.sh versions           # the tags that are derived from the Dockerfiles
```

## Using a new version

1. Change the `FROM` line of the Dockerfile and merge: the image is published with the new tag.
2. Change the pin of the image in `roles/env/defaults/main.yml` of
   [ansible-collection-slm](https://github.com/eclipse-slm/ansible-collection-slm). Its CI compares the pins with the
   Dockerfiles of this repository and reports a difference.
3. Test the installation with the new version on a VM before the collection is released.

## History

The images were part of [eclipse-slm/slm](https://github.com/eclipse-slm/slm) (`stack/src`) until the stack moved into
this repository, with their history. The names changed with the move: `ghcr.io/eclipse-slm/<name>` became
`ghcr.io/eclipse-slm/slm-stack/<name>` and `monitoring-prometheus` became `prometheus`.

## License

Apache License 2.0, see [LICENSE](LICENSE).
