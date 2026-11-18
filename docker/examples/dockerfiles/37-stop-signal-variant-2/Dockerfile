# Example: Set an explicit stop signal
FROM alpine:3.21
LABEL org.example.learning-example="37-stop-signal-variant-2"
STOPSIGNAL SIGTERM
CMD ["sh", "-c", "trap 'exit 0' TERM; while :; do sleep 1; done"]
