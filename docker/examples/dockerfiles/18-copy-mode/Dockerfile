# Example: Set copied-file permissions
FROM alpine:3.21
LABEL org.example.learning-example="18-copy-mode"
WORKDIR /opt/learning
COPY --chmod=0644 dockerfiles/context/message.txt message.txt
CMD ["cat", "message.txt"]
