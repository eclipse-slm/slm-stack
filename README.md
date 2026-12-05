# SLM stack

Container images of the third-party components that the Eclipse SLM stack is built on. Each image is an upstream image
plus the configuration SLM needs (entrypoints, themes, Vault agent templates, ...). The images are deployed by the
[ansible-collection-slm](https://github.com/eclipse-slm/ansible-collection-slm) through the
[slm-installer](https://github.com/eclipse-slm/slm-installer).

| Image | Based on | What SLM adds |
|---|---|---|
| `aas-broker` | `eclipse-mosquitto` | Mosquitto configuration of the AAS broker |
| `aas-gui` | `eclipsebasyx/aas-gui` | SLM logo and primary colour |
| `consul` | `hashicorp/consul` | Entrypoint that adds the SLM root CA from Vault to the trust store |
| `keycloak` | `quay.io/keycloak/keycloak` | Database and path defaults, the `fabos` login theme |
| `prometheus` | `prom/prometheus` | Scrape configuration with Consul service discovery, startup script |
| `traefik` | `traefik` | Vault agent that fetches the certificates, dynamic configuration |
| `vault` | `hashicorp/vault` | Server configuration and the startup script that initialises and unseals Vault |

## Images and tags

`ghcr.io/eclipse-slm/slm-stack/<image>:<tag>`, e.g. `ghcr.io/eclipse-slm/slm-stack/keycloak:26.8.2`. The tag is the
version of the upstream component the image is based on. The versions are set in `build/.env`; the `FROM` line of the
Dockerfile has to name the same version.

Pull requests build the images without pushing them. A merge to `main` (or a push to a `release/*` branch) pushes them.

## Build locally

```
cd build
docker compose build              # all images
docker compose build keycloak     # one image
```

## History

The images were part of [eclipse-slm/slm](https://github.com/eclipse-slm/slm) (`stack/src`) until the stack moved into
this repository, with their history. The names changed with the move: `ghcr.io/eclipse-slm/<name>` became
`ghcr.io/eclipse-slm/slm-stack/<name>` and `monitoring-prometheus` became `prometheus`.

## License

Apache License 2.0, see [LICENSE](LICENSE).
