#!/usr/bin/env bash
set -euo pipefail

echo "🔍 Verifying Traidano connection..."

# Load config
config_file="${HOME}/.config/claude-code/env"
if [[ ! -f "$config_file" ]]; then
    echo "❌ Config file not found. Run setup.sh first."
    exit 1
fi

source "$config_file"

if [[ -z "${TRAIDANO_API_KEY:-}" ]]; then
    echo "❌ TRAIDANO_API_KEY not set. Run setup.sh first."
    exit 1
fi

echo "API Key: trd_****${TRAIDANO_API_KEY: -4}"

# Test health endpoint
response=$(curl -s -w "\n%{http_code}" \
    -H "Authorization: Bearer $TRAIDANO_API_KEY" \
    "https://api.traidano.com/mcp/v1/health" 2>/dev/null)

http_code=$(echo "$response" | tail -n1)
body=$(echo "$response" | head -n-1)

if [[ "$http_code" == "200" ]]; then
    echo "✅ Connection OK"
    echo "   Server: $(echo "$body" | python3 -c \
        'import sys,json; print(json.load(sys.stdin).get("version","unknown"))' \
        2>/dev/null || echo 'unknown')"
    echo "   Mode: $(echo "$body" | python3 -c \
        'import sys,json; print(json.load(sys.stdin).get("mode","unknown"))' \
        2>/dev/null || echo 'unknown')"
else
    echo "❌ Connection failed (HTTP $http_code)"
    echo "   $body"
fi
