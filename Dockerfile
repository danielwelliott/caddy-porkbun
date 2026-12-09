FROM --platform=$BUILDPLATFORM docker.io/library/caddy:2.11.9-builder@sha256:0d050ef6a4631dce247bf0a33cc9c131ad3cf88b81f67f745d22c916a00202af AS builder

ARG TARGETOS TARGETARCH
RUN GOOS=${TARGETOS} GOARCH=${TARGETARCH} xcaddy build \
    --with github.com/caddy-dns/porkbun@ce0d8d12ed133b8438c28863f6bf3c63bf83a279

FROM docker.io/library/caddy:2.11.9@sha256:05d7be1eb161002c57802c6e55758fb833decec4de0ad085a91306d42c7dba41

COPY --from=builder /usr/bin/caddy /usr/bin/caddy
