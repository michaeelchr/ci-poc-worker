FROM golang:1.23-alpine AS build
WORKDIR /src
COPY go.mod go.sum ./
ARG CACHE_BUST=0
RUN echo "cache-bust=$CACHE_BUST" && go mod download
COPY . .
ARG FAIL_DOCKER=0
RUN if [ "$FAIL_DOCKER" = "1" ]; then echo "main.go:9:2: undefined: config.Load" >&2; exit 1; fi
RUN CGO_ENABLED=0 go build -o /worker .

FROM alpine:3.20
COPY --from=build /worker /worker
CMD ["/worker"]
