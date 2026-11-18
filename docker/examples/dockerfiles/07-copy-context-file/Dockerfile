# Example: Copy a local build-context file
FROM alpine:3.21
LABEL org.example.learning-example="07-copy-context-file"
WORKDIR /opt/learning
COPY dockerfiles/context/message.txt ./message.txt
CMD ["cat", "message.txt"]
