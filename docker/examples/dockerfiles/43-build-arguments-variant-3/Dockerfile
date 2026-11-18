# Example: Build arguments with safe defaults
ARG ALPINE_VERSION=3.21
FROM alpine:${ALPINE_VERSION}
LABEL org.example.learning-example="43-build-arguments-variant-3"
ARG BUILD_LABEL=learning
LABEL org.example.build-label=${BUILD_LABEL}
CMD ["echo", "Build argument example"]
