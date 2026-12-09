#!/bin/sh
# Creates the password file from MQTT_USER_<NAME>=<password> (<NAME> lower case, '_' -> '-') and starts mosquitto.
set -eu
PASSWD=/mosquitto/config/passwd
: > "$PASSWD"
chmod 0700 "$PASSWD"
count=0
for var in $(env | sed -n 's/^\(MQTT_USER_[A-Za-z0-9_]*\)=.*/\1/p'); do
  password=$(printenv "$var")
  [ -n "$password" ] || { echo "aas-broker: $var is empty" >&2; exit 1; }
  user=$(echo "${var#MQTT_USER_}" | tr 'A-Z_' 'a-z-')
  mosquitto_passwd -b "$PASSWD" "$user" "$password"
  count=$((count + 1))
done
if [ "$count" -eq 0 ]; then
  echo "aas-broker: no users configured (set MQTT_USER_<NAME>=<password>)" >&2
  exit 1
fi
chown mosquitto:mosquitto "$PASSWD" 2>/dev/null || true
exec mosquitto -c /mosquitto/config/mosquitto.conf
