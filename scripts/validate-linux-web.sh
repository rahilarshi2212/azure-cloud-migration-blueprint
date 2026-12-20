#!/usr/bin/env bash
set -euo pipefail

URL="${1:-http://localhost}"

echo "=== Linux Nginx Post-Migration Check ==="

if systemctl is-active --quiet nginx; then
  echo "[PASS] nginx service is active"
else
  echo "[FAIL] nginx service is NOT active"
  exit 1
fi

nginx -t

STATUS="$(curl -s -o /dev/null -w '%{http_code}' --max-time 10 "${URL}")"
if [ "${STATUS}" -ge 200 ] && [ "${STATUS}" -lt 400 ]; then
  echo "[PASS] ${URL} returned HTTP ${STATUS}"
else
  echo "[FAIL] ${URL} returned HTTP ${STATUS}"
  exit 1
fi

echo "Disk usage summary:"
df -h /
