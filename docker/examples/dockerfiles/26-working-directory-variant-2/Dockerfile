# Example: Working directory and generated file
FROM alpine:3.21
LABEL org.example.learning-example="26-working-directory-variant-2"
WORKDIR /opt/learning
RUN printf 'Created during build.\n' > message.txt
CMD ["cat", "message.txt"]
