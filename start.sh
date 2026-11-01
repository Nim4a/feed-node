#!/bin/sh
# Writes an Xray config from env at boot, then serves it.
# TLS and the public hostname come from the platform ingress; nothing is terminated here.
set -e
PORT="${PORT:-8080}"
if [ -z "$UUID" ]; then
  # shortcut: hex is random so version/variant nibbles are not RFC-correct; xray accepts any UUID-shaped id
  UUID="$(od -An -tx1 -N16 /dev/urandom | tr -d ' \n' | sed -E 's/(.{8})(.{4})(.{4})(.{4})(.{12})/\1-\2-\3-\4-\5/')"
  echo "generated UUID: $UUID"
fi
WS_PATH="${WS_PATH:-/api/v1/feed}"
XRAY_BIN="${XRAY_BIN:-/usr/local/bin/xray}"
CONF="${CONF:-/etc/xray.json}"
cat > "$CONF" <<EOF
{
  "log": { "loglevel": "warning" },
  "inbounds": [{
    "listen": "0.0.0.0", "port": $PORT, "protocol": "vless",
    "settings": { "clients": [{ "id": "$UUID" }], "decryption": "none" },
    "streamSettings": { "network": "ws", "wsSettings": { "path": "$WS_PATH" } }
  }],
  "outbounds": [
    { "protocol": "freedom", "tag": "direct" },
    { "protocol": "blackhole", "tag": "block" }
  ]
}
EOF
echo "listening on $PORT, ws path $WS_PATH"
exec "$XRAY_BIN" -c "$CONF"
