# Example: Copy a local build-context file
FROM alpine:3.21
LABEL org.example.learning-example="27-copy-context-file-variant-2"
WORKDIR /opt/learning
COPY dockerfiles/context/message.txt ./message.txt
CMD ["cat", "message.txt"]
