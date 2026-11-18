# Example: Working directory and generated file
FROM alpine:3.21
LABEL org.example.learning-example="46-working-directory-variant-3"
WORKDIR /opt/learning
RUN printf 'Created during build.\n' > message.txt
CMD ["cat", "message.txt"]
