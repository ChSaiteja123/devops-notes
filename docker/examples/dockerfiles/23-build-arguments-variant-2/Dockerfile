# Example: Build arguments with safe defaults
ARG ALPINE_VERSION=3.21
FROM alpine:${ALPINE_VERSION}
LABEL org.example.learning-example="23-build-arguments-variant-2"
ARG BUILD_LABEL=learning
LABEL org.example.build-label=${BUILD_LABEL}
CMD ["echo", "Build argument example"]
