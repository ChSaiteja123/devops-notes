from http.server import BaseHTTPRequestHandler, HTTPServer


class LearningHandler(BaseHTTPRequestHandler):
    def do_GET(self):
        responses = {
            "/": (200, b"DevOps Docker learning example\n"),
            "/health": (200, b"ok\n"),
            "/version": (200, b"1.0.0\n"),
        }
        status, body = responses.get(self.path, (404, b"not found\n"))
        self.send_response(status)
        self.send_header("Content-Type", "text/plain; charset=utf-8")
        self.send_header("Content-Length", str(len(body)))
        self.end_headers()
        self.wfile.write(body)

    def log_message(self, format, *args):
        print("%s - %s" % (self.address_string(), format % args))


if __name__ == "__main__":
    HTTPServer(("0.0.0.0", 8080), LearningHandler).serve_forever()
