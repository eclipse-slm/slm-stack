# Mosquitto 2.1 is published only as -alpine (eclipse-mosquitto:2.1.x-alpine); Dependabot follows the tag suffix, so it stays on this line.
FROM eclipse-mosquitto:2.1.4-alpine
COPY mosquitto.conf acl /mosquitto/config/
COPY entrypoint.sh /entrypoint-slm.sh
RUN chmod +x /entrypoint-slm.sh

ENTRYPOINT ["/entrypoint-slm.sh"]

HEALTHCHECK --interval=5s --timeout=10s --start-period=1s --retries=3 \
 CMD mosquitto_sub -p 1884 -u healthcheck -P "$MQTT_USER_HEALTHCHECK" -t 'healthcheck' -C 1 -E -i probe -W 3
