# Example: Run as a dedicated non-root user
FROM alpine:3.21
LABEL org.example.learning-example="48-non-root-user-variant-3"
RUN adduser -D -u 10001 learner
USER 10001:10001
CMD ["sh", "-c", "id"]
