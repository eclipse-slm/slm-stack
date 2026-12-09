FROM prom/prometheus:v3.16.0

ENV TARGETS_URL=http://monitoring-aas:9081/actuator/prometheus-targets

COPY prometheus.yml /etc/prometheus/prometheus.yml
COPY startup.sh /etc/startup

USER root
RUN chmod +x /etc/startup
RUN chown nobody:nobody /etc/startup
USER nobody

ENTRYPOINT ["/etc/startup"]
CMD        [ "--config.file=/etc/prometheus/prometheus.yml", \
             "--storage.tsdb.path=/prometheus" ]