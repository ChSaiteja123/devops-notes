# Example: Choose a shell for RUN instructions
FROM alpine:3.21
LABEL org.example.learning-example="36-shell-instruction-variant-2"
SHELL ["/bin/ash", "-c"]
RUN echo shell-example > /shell.txt
CMD ["cat", "/shell.txt"]
