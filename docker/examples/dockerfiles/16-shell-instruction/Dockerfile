# Example: Choose a shell for RUN instructions
FROM alpine:3.21
LABEL org.example.learning-example="16-shell-instruction"
SHELL ["/bin/ash", "-c"]
RUN echo shell-example > /shell.txt
CMD ["cat", "/shell.txt"]
