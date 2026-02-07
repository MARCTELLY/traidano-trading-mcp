# Traidano Trading Skill for Claude Code

Trade crypto and stocks through natural language using Claude Code + Traidano.

## Quick Start

### 1. Install the skill

```bash
# Via Claude Code skill manager
claude-code skill install traidano-trading

# Or manually
git clone https://github.com/traidano/claude-code-skill ~/.claude-code/skills/traidano-trading
```

### 2. Get your API key

1. Create a free account at [traidano.com](https://traidano.com)
2. Go to **Settings > MCP Connections**
3. Click **New Connection**, name it "Claude Code"
4. Copy the API key (starts with `trd_`)

### 3. Run setup

```bash
~/.claude-code/skills/traidano-trading/scripts/setup.sh
```

### 4. Start trading

Open Claude Code and try:

> "What's the current price of SOL?"

> "Analyze BTC with RSI, MACD and Bollinger Bands"

> "Show me my portfolio"

> "Buy 5% of my portfolio in SOL with a 5% stop loss" *(paper mode)*

> "Set an alert when ETH goes above $4000"

> "List my active bots and show their performance"

## What You Can Do

| Action | Example |
|--------|---------|
| **Market Analysis** | "Analyze SOL — give me RSI, MACD, and Bollinger Bands" |
| **Portfolio View** | "Show my portfolio summary with P&L" |
| **Paper Trading** | "Paper trade: buy 10% SOL with -5% stop loss" |
| **Price Alerts** | "Alert me when BTC drops below $60,000" |
| **Bot Management** | "Start my RSI bot on SOL" |
| **Token Search** | "Find me tokens with high volume on Solana" |
| **Fear & Greed** | "What's the current market sentiment?" |

## Safety Features

- **Paper mode by default** — No real money at risk until you explicitly enable live trading
- **Stop loss required** — Every trade suggestion includes a stop loss
- **Position limits** — Max 10% per trade, max 50% total exposure
- **Circuit breaker** — Automatic stop if daily loss exceeds 5%
- **Confirmation required** — Live trades require explicit confirmation

## Permissions

Configure permissions when creating your MCP connection:

| Permission | Description | Default |
|-----------|-------------|---------|
| `market_data` | Price, volume, orderbook | On |
| `indicators` | Technical indicators | On |
| `portfolio_read` | View balances, positions | On |
| `search` | Search tokens | On |
| `trade_paper` | Paper trading | On |
| `trade_live` | Live trading | Off |
| `bot_management` | Start/stop bots | Off |
| `alerts` | Price alerts | On |

## Troubleshooting

```bash
# Verify your connection
~/.claude-code/skills/traidano-trading/scripts/verify.sh

# Re-run setup with a new key
~/.claude-code/skills/traidano-trading/scripts/setup.sh
```

## Support

- [Documentation](https://docs.traidano.com/skills/claude-code)
- [Discord](https://discord.gg/traidano)
- [Issues](https://github.com/traidano/claude-code-skill/issues)
