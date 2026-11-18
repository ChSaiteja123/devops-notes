# Example: Install an Alpine package without caching index files
FROM alpine:3.21
LABEL org.example.learning-example="12-package-install"
RUN apk add --no-cache ca-certificates
CMD ["sh", "-c", "echo package example"]
