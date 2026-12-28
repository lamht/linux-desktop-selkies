FROM ghcr.io/linuxserver/baseimage-selkies:debiantrixie

ENV TITLE="Linux Desktop Selkies" \
    PIXELFLUX_WAYLAND=true \
    SELKIES_DESKTOP=true

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
       ca-certificates curl gnupg \
       qbittorrent \
       fonts-noto-core fonts-noto-cjk fonts-noto-color-emoji \
       xdg-utils \
    && curl -fsSL https://browser-linux.coccoc.com/deb/public.gpg \
       | gpg --yes --dearmor -o /etc/apt/trusted.gpg.d/coccoc-browser.gpg \
    && echo "deb [arch=any] https://browser-linux.coccoc.com/deb/ stable main" \
       > /etc/apt/sources.list.d/coccoc-browser.list \
    && apt-get update \
    && apt-get install -y --no-install-recommends coccoc-browser-stable \
    && install -d /etc/opt/coccoc-browser/policies/managed \
    && printf '%s\\n' \
       '{' \
       '  "DownloadDefaultDirectory": "/download",' \
       '  "PromptForDownloadLocation": false' \
       '}' \
       > /etc/opt/coccoc-browser/policies/managed/downloads.json \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/* /var/tmp/* /tmp/*

COPY root/ /

RUN chmod +x /custom-cont-init.d/10-desktop-config /usr/local/bin/coccoc-selkies

EXPOSE 3001
VOLUME ["/config", "/download"]
