# Example: Run as a dedicated non-root user
FROM alpine:3.21
LABEL org.example.learning-example="08-non-root-user"
RUN adduser -D -u 10001 learner
USER 10001:10001
CMD ["sh", "-c", "id"]
