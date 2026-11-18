# Example: Build arguments with safe defaults
ARG ALPINE_VERSION=3.21
FROM alpine:${ALPINE_VERSION}
LABEL org.example.learning-example="03-build-arguments"
ARG BUILD_LABEL=learning
LABEL org.example.build-label=${BUILD_LABEL}
CMD ["echo", "Build argument example"]
