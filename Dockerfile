FROM alpine:3.24.4 as build
RUN apk add xcaddy git
RUN xcaddy build v2.11.9 --with github.com/caddy-dns/cloudflare --output /caddy

FROM caddy:2.11.9 as final
COPY --from=build /caddy /usr/bin/caddy

