# Example: Copy an artifact from a build stage
FROM alpine:3.21 AS builder
LABEL org.example.learning-example="11-multistage-copy"
RUN echo learning-artifact > /artifact.txt
FROM alpine:3.21
COPY --from=builder /artifact.txt /artifact.txt
CMD ["cat", "/artifact.txt"]
