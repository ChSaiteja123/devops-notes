# Example: Install an Alpine package without caching index files
FROM alpine:3.21
LABEL org.example.learning-example="32-package-install-variant-2"
RUN apk add --no-cache ca-certificates
CMD ["sh", "-c", "echo package example"]
