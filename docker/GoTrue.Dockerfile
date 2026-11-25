# syntax=docker/dockerfile:1
FROM golang:1.23.7-alpine3.20 AS build
WORKDIR /src
ENV CGO_ENABLED=0
COPY go.mod go.sum ./
RUN go mod download && go mod verify
COPY . .
RUN go build -mod=readonly -buildvcs=false -o /out/auth .

FROM alpine:3.20
RUN adduser -D -u 1000 supabase
COPY --from=build /etc/ssl/certs/ca-certificates.crt /etc/ssl/certs/ca-certificates.crt
COPY --from=build /out/auth /usr/local/bin/auth
USER supabase
CMD ["auth"]
