# Example: Add a local HTTP health check
FROM busybox:1.36.1
LABEL org.example.learning-example="30-healthcheck-variant-2"
RUN mkdir -p /www && echo ok > /www/health
EXPOSE 8080
HEALTHCHECK --interval=30s --timeout=3s --retries=3 CMD wget -q -O /dev/null http://127.0.0.1:8080/health || exit 1
CMD ["httpd", "-f", "-p", "8080", "-h", "/www"]
