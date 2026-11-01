# feed-node

Small container that serves a WebSocket endpoint on the port the platform assigns.
TLS and the public hostname are provided by the platform ingress; nothing is terminated here.

Build args / env:
- `XRAY_VER` (build arg) - upstream release version, currently 26.10.31
- `UUID`, `WS_PATH`, `PORT` (runtime env)

Default client parameters are in `.env.defaults`.
