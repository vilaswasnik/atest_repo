import subprocess

services = ["httpd", "sshd", "mysql"]

for service in services:
    result = subprocess.run(["systemctl", "is-active", service], capture_output=True, text=True)
    if result.stdout.strip() == "active":
        print(service, "is running")
    else:
        print(service, "is not running")
