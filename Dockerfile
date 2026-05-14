# .github/actions/hash-path/Dockerfile
FROM alpine:3.20

RUN apk add --no-cache coreutils tar findutils bash

COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

ENTRYPOINT ["/entrypoint.sh"]