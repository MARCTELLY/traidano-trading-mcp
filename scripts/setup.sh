#!/usr/bin/env bash
set -euo pipefail

# ══════════════════════════════════════════════════════
#  Traidano Trading Skill — Setup
# ══════════════════════════════════════════════════════

BOLD='\033[1m'
GREEN='\033[0;32m'
YELLOW='\033[0;33m'
RED='\033[0;31m'
NC='\033[0m'

echo -e "${BOLD}🦎 Traidano Trading Skill — Setup${NC}"
echo ""
echo "This script will configure your Traidano API connection."
echo ""
echo "To get your API key:"
echo "  1. Go to https://app.traidano.com/settings/connections"
echo "  2. Click 'New MCP Connection'"
echo "  3. Name it 'Claude Code' (or whatever you prefer)"
echo "  4. Set permissions (recommended: market_data + portfolio_read + trade_paper)"
echo "  5. Copy the generated API key"
echo ""

# Read API key securely (no echo)
read -s -p "Paste your Traidano API key: " api_key
echo ""

# Basic validation
if [[ -z "$api_key" ]]; then
    echo -e "${RED}Error: API key cannot be empty${NC}"
    exit 1
fi

if [[ ! "$api_key" =~ ^trd_ ]]; then
    echo -e "${YELLOW}Warning: API key should start with 'trd_'. Are you sure this is correct?${NC}"
    read -p "Continue anyway? (y/N) " confirm
    if [[ "$confirm" != "y" && "$confirm" != "Y" ]]; then
        echo "Aborted."
        exit 1
    fi
fi

# Test connection
echo -e "\n${YELLOW}Testing connection...${NC}"
response=$(curl -s -o /dev/null -w "%{http_code}" \
    -H "Authorization: Bearer $api_key" \
    -H "Content-Type: application/json" \
    "https://api.traidano.com/mcp/v1/health" 2>/dev/null || echo "000")

if [[ "$response" == "200" ]]; then
    echo -e "${GREEN}✓ Connection successful!${NC}"
elif [[ "$response" == "401" ]]; then
    echo -e "${RED}✗ Authentication failed. Check your API key.${NC}"
    exit 1
elif [[ "$response" == "000" ]]; then
    echo -e "${YELLOW}⚠ Could not reach Traidano API. Saving key anyway — it will work when the API is reachable.${NC}"
else
    echo -e "${YELLOW}⚠ Unexpected response (HTTP $response). Saving key anyway.${NC}"
fi

# Store in Claude Code config (protected file)
config_dir="${HOME}/.config/claude-code"
mkdir -p "$config_dir"
config_file="$config_dir/env"

# Check if key already exists
if grep -q "TRAIDANO_API_KEY" "$config_file" 2>/dev/null; then
    # Replace existing key
    sed -i.bak "s|TRAIDANO_API_KEY=.*|TRAIDANO_API_KEY=${api_key}|" "$config_file"
    rm -f "${config_file}.bak"
    echo -e "\n${GREEN}✓ API key updated in ${config_file}${NC}"
else
    # Append key
    echo "TRAIDANO_API_KEY=${api_key}" >> "$config_file"
    echo -e "\n${GREEN}✓ API key saved to ${config_file}${NC}"
fi

# Protect the file
chmod 600 "$config_file"

echo ""
echo -e "${BOLD}Setup complete!${NC}"
echo ""
echo "You can now use Traidano in Claude Code:"
echo '  → "Analyze SOL price and tell me if I should buy"'
echo '  → "Show me my portfolio"'
echo '  → "Set an alert when BTC goes above 100000"'
echo ""
echo -e "${YELLOW}Note: Trading is in paper mode by default (no real money).${NC}"
echo "To enable live trading, update your connection settings at:"
echo "  https://app.traidano.com/settings/connections"
