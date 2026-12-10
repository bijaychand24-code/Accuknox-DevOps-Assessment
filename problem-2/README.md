# Problem 2 – Bash Shell Scripting

This project contains two Linux automation scripts developed using Bash.

## 1. System Health Monitor (`system_health.sh`)

Monitors important Linux system information:

- Current date and hostname
- System uptime
- CPU load average
- Memory and swap usage
- Disk usage
- Top 5 CPU-consuming processes

**Run:**
```bash
chmod +x system_health.sh
./system_health.sh
```

## 2. Application Health Checker (`app_health_checker.sh`)

Checks the availability of a web application using HTTP requests.

Features:
- Checks HTTP and HTTPS URLs.
- Follows redirects.
- Displays HTTP status code.
- Reports application UP or DOWN.
- Uses connection and request timeouts.
- Returns appropriate exit codes.

**Run:**
```bash
chmod +x app_health_checker.sh
./app_health_checker.sh https://example.com
```

**Requirements:**
- Linux
- Bash
- curl (for application health checks)

## Validation

Both scripts passed Bash syntax validation using `bash -n`.

Test results:
- `https://example.com` – HTTP 200 (UP)
- `http://localhost:9999` – Connection failed (DOWN)

## Technologies

- Bash Shell Scripting
- Linux
- curl
- Git and GitHub
