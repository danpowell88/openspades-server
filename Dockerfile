# Ace of Spades 0.75 server (piqueserver) for OpenSpades / BetterSpades clients.
FROM python:3.12-slim-bookworm AS build
ARG PIQUESERVER_VERSION=1.4.2
RUN apt-get update && apt-get install -y --no-install-recommends build-essential && rm -rf /var/lib/apt/lists/*
RUN python -m venv /opt/venv && /opt/venv/bin/pip install --no-cache-dir "piqueserver[from]==${PIQUESERVER_VERSION}" && \
    /opt/venv/bin/piqueserver --version

FROM python:3.12-slim-bookworm
LABEL org.opencontainers.image.title="piqueserver (Ace of Spades 0.75 / OpenSpades server)" \
      org.opencontainers.image.source="https://github.com/danpowell88/openspades-server"
COPY --from=build /opt/venv /opt/venv
COPY entrypoint.sh /opt/entrypoint.sh
RUN chmod 755 /opt/entrypoint.sh && useradd -r -u 10001 -m -d /data -s /usr/sbin/nologin aos
ENV PATH=/opt/venv/bin:$PATH \
    PYTHONUNBUFFERED=1 \
    EXTRA_ARGS=""
# /data: piqueserver config dir (config.toml, maps/, scripts/, logs/).
VOLUME ["/data"]
USER aos
WORKDIR /data
EXPOSE 32887/udp
ENTRYPOINT ["/opt/entrypoint.sh"]
