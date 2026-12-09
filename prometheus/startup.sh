#!/bin/sh
# Prometheus refuses to use environment vars.

sed -i "s;%%TARGETS_URL%%;${TARGETS_URL};g" /etc/prometheus/prometheus.yml

cat /etc/prometheus/prometheus.yml

exec /bin/prometheus "$@"
