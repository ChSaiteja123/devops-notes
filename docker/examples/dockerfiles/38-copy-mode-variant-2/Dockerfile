# Example: Set copied-file permissions
FROM alpine:3.21
LABEL org.example.learning-example="38-copy-mode-variant-2"
WORKDIR /opt/learning
COPY --chmod=0644 dockerfiles/context/message.txt message.txt
CMD ["cat", "message.txt"]
