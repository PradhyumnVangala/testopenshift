# Use official Go image to build
FROM golang:1.22 AS builder

WORKDIR /app
COPY . .

RUN go mod init helloworld && go mod tidy
RUN go build -o hello .

# Small runtime image
FROM gcr.io/distroless/base-debian12

WORKDIR /app
COPY --from=builder /app/hello .

# Use non-root for OpenShift
USER 65532:65532

EXPOSE 8080
CMD ["./hello"]
