# Example: Document an HTTP port
FROM busybox:1.36.1
LABEL org.example.learning-example="29-exposed-port-variant-2"
RUN mkdir -p /www && echo learning > /www/index.html
EXPOSE 8080
CMD ["httpd", "-f", "-p", "8080", "-h", "/www"]
