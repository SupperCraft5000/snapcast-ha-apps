FROM debian:trixie-slim@sha256:faa19aad47c2bab02ff384beff2e98af8a452d6a089015a639b502e123d48979 AS download

ARG TARGETARCH
ARG RELEASE_TAG=v0.36.0-sc5000.3

# Lines copied from SHA256SUMS of the release, one per architecture
COPY packages.sha256 /
RUN set -eu; \
    apt-get update; \
    apt-get install -y --no-install-recommends ca-certificates curl; \
    mkdir /packages; \
    cd /packages; \
    grep "_${TARGETARCH:?build with BuildKit}_" /packages.sha256 > /tmp/SHA256SUMS; \
    test "$(wc -l < /tmp/SHA256SUMS)" -eq 1; \
    file="$(sed 's/^[0-9a-f]* [ *]//' /tmp/SHA256SUMS)"; \
    curl -fsSL --proto '=https' --proto-redir '=https' --retry 3 -o "$file" \
        "https://github.com/SupperCraft5000/snapcast/releases/download/${RELEASE_TAG}/$file"; \
    sha256sum --strict -c /tmp/SHA256SUMS


FROM debian:trixie-slim@sha256:faa19aad47c2bab02ff384beff2e98af8a452d6a089015a639b502e123d48979

RUN --mount=type=bind,from=download,source=/packages,target=/packages \
    set -eu; \
    apt-get update; \
    apt-get install -y --no-install-recommends ca-certificates jq /packages/*.deb; \
    rm -rf /var/lib/apt/lists/*; \
    snapclient --version

COPY --chmod=0755 run.sh /run.sh

CMD ["/run.sh"]

ARG BUILD_ARCH
ARG BUILD_VERSION
LABEL \
    io.hass.version="${BUILD_VERSION}" \
    io.hass.type="app" \
    io.hass.arch="${BUILD_ARCH}" \
    org.opencontainers.image.title="Home Assistant app: Snapclient (unofficial fork)" \
    org.opencontainers.image.description="Snapcast client from the fork SupperCraft5000/snapcast" \
    org.opencontainers.image.source="https://github.com/SupperCraft5000/snapcast-ha-apps" \
    org.opencontainers.image.version="${BUILD_VERSION}" \
    org.opencontainers.image.licenses="GPL-3.0-or-later"
