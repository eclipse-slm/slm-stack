#!/bin/sh
# Prometheus refuses to use environment vars.

if [ -z "${TARGETS_URL:-}" ]; then
  echo "TARGETS_URL is not set (HTTP service discovery of prometheus-aas, e.g. http://monitoring:9081/actuator/prometheus-targets)" >&2
  exit 1
fi

sed -i "s;%%TARGETS_URL%%;${TARGETS_URL};g" /etc/prometheus/prometheus.yml

cat /etc/prometheus/prometheus.yml

exec /bin/prometheus "$@"
