#! /bin/bash

BAO_ADDR=http://127.0.0.1:8200
export BAO_ADDR
export BAO_API_ADDR="$BAO_ADDR"

bao server -config /etc/openbao.d &
export BAO_PID=$!
echo "OpenBao PID: $BAO_PID"

# Wait until the API answers (sys/seal-status answers sealed and uninitialised servers, too)
for i in $(seq 1 60); do
  curl -s -o /dev/null "$BAO_ADDR/v1/sys/seal-status" && break
  sleep 1
done

CONFIG_ROOT_DIRECTORY=/openbao/config/root
INIT_MSG_FILE=$CONFIG_ROOT_DIRECTORY/init_msg
if [ -f "$INIT_MSG_FILE" ]; then
    echo "OpenBao already initialized"
else
    mkdir -p $CONFIG_ROOT_DIRECTORY
    bao operator init -address=$BAO_ADDR -key-shares=3 -key-threshold=2 > $INIT_MSG_FILE
fi

ROOT_TOKEN=$(grep "Token" $INIT_MSG_FILE | cut -d: -f2 | xargs)
echo "$ROOT_TOKEN" > $CONFIG_ROOT_DIRECTORY/root_token

bao status -address=$BAO_ADDR
SEAL_STATUS=$?

echo $SEAL_STATUS

if [ $SEAL_STATUS -eq 2 ]; then
  echo "Unsealing OpenBao..."
  bao operator unseal $(grep "Key 1" $INIT_MSG_FILE | cut -d: -f2 | xargs)
  bao operator unseal $(grep "Key 2" $INIT_MSG_FILE | cut -d: -f2 | xargs)
fi

echo "Get SLM Root CA cert from OpenBao and add it to the trusted certificates (SSL_CERT_DIR)..."
mkdir -p "${SSL_CERT_DIR:-/opt/openbao/ca}"
curl -s http://localhost:8200/v1/pki_root_slm/cert/ca | jq -r .data.certificate > "${SSL_CERT_DIR:-/opt/openbao/ca}/slm_root_ca.crt"

wait -n

exit $?
