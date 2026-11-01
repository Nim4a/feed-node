FROM alpine:3.20
ARG XRAY_VER
RUN apk add --no-cache ca-certificates curl unzip \
 && case "$(uname -m)" in x86_64) A=64;; aarch64) A=arm64-v8a;; *) A=64;; esac \
 && curl -fsSL -o /tmp/x.zip https://github.com/XTLS/Xray-core/releases/download/v${XRAY_VER}/Xray-linux-${A}.zip \
 && unzip -q /tmp/x.zip -d /usr/local/bin xray geoip.dat geosite.dat \
 && chmod +x /usr/local/bin/xray && rm /tmp/x.zip
COPY start.sh /start.sh
EXPOSE 8080
ENTRYPOINT ["/bin/sh","/start.sh"]
