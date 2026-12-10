import urllib.request
import urllib.error
import ssl
import sys

url = sys.argv[1] if len(sys.argv) > 1 else "https://wisecow.local"

print("================================")
print("   APPLICATION HEALTH CHECKER")
print("================================")

print(f"Checking URL: {url}")

# Resolve wisecow.local to the ALB IP
if "wisecow.local" in url:
    import socket

    original_getaddrinfo = socket.getaddrinfo

    def custom_getaddrinfo(host, port, *args, **kwargs):
        if host == "wisecow.local":
            host = "13.204.35.165"
        return original_getaddrinfo(host, port, *args, **kwargs)

    socket.getaddrinfo = custom_getaddrinfo

try:
    context = ssl._create_unverified_context()

    response = urllib.request.urlopen(
        url, timeout=10, context=context
    )

    print("Application Status: UP")
    print(f"HTTP Status Code: {response.getcode()}")

except Exception as error:
    print("Application Status: DOWN")
    print(f"Error: {error}")
