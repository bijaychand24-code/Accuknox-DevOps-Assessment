
#!/bin/bash

# Application Health Checker

URL="${1:-}"

if ! command -v curl >/dev/null 2>&1; then
    echo "ERROR: curl is not installed."
    exit 1
fi

if [[ -z "$URL" ]]; then
    echo "Usage: $0 <application-url>"
    exit 1
fi

if [[ ! "$URL" =~ ^https?:// ]]; then
    echo "ERROR: URL must start with http:// or https://"
    exit 1
fi

echo "================================"
echo "    APPLICATION HEALTH CHECK"
echo "================================"
echo "URL: $URL"

if HTTP_CODE=$(curl -sS -L \
    --connect-timeout 5 \
    --max-time 10 \
    -o /dev/null \
    -w "%{http_code}" \
    "$URL" 2>/dev/null); then

    if [[ "$HTTP_CODE" =~ ^[23][0-9]{2}$ ]]; then
        echo "Status: UP"
        echo "HTTP Code: $HTTP_CODE"
        exit 0
    else
        echo "Status: DOWN"
        echo "HTTP Code: $HTTP_CODE"
        exit 1
    fi
else
    echo "Status: DOWN"
    echo "Reason: Connection failed or timed out."
    exit 1
fi
