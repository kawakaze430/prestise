# syntax=docker/dockerfile:1
FROM golang:1.24.8-alpine3.22 AS build
ENV CGO_ENABLED=0 GOTOOLCHAIN=local GOBIN=/out
# Official MinIO Community RELEASE.2025-10-15T17-29-55Z.
# Go's module proxy and checksum database verify the pinned source.
RUN go install -p 2 github.com/minio/minio@v0.0.0-20251015172955-9e49d5e7a648 \
    && cp /go/pkg/mod/github.com/minio/minio@v0.0.0-20251015172955-9e49d5e7a648/LICENSE /out/LICENSE

FROM alpine:3.22
COPY --from=build /etc/ssl/certs/ca-certificates.crt /etc/ssl/certs/ca-certificates.crt
COPY --from=build /out/minio /usr/local/bin/minio
COPY --from=build /out/LICENSE /usr/share/licenses/minio/LICENSE
ENTRYPOINT ["/usr/local/bin/minio"]
CMD ["server", "/data"]
