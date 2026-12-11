FROM --platform=$BUILDPLATFORM docker.io/library/caddy:2.11.9-builder@sha256:0d050ef6a4631dce247bf0a33cc9c131ad3cf88b81f67f745d22c916a00202af AS builder

ARG TARGETOS TARGETARCH
RUN GOOS=${TARGETOS} GOARCH=${TARGETARCH} xcaddy build \
    --with github.com/caddy-dns/porkbun@ce0d8d12ed133b8438c28863f6bf3c63bf83a279

FROM docker.io/library/caddy:2.11.9@sha256:ba5419d52b77fc3e52d78418342ed27f009d9d36dbae790d12a5dfbbde1b4ab7

COPY --from=builder /usr/bin/caddy /usr/bin/caddy
