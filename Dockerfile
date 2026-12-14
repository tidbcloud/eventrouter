FROM golang:1.27.4 AS builder

RUN mkdir /build
COPY . /build
RUN cd /build && make build

FROM alpine:3.25@sha256:69447917796609cfd4bc55d0e4989e311549510ca3c5ee4eb768e25dce5f78bc AS runtime

RUN apk update --no-cache && apk upgrade --no-cache && apk add --no-cache ca-certificates

COPY --from=builder /build/eventrouter /app/eventrouter

USER nobody:nobody

CMD ["/bin/sh", "-c", "/app/eventrouter -v 3 -logtostderr"]
