# Traidano Trading Skill

## Overview

You have access to the Traidano trading platform via MCP tools. You can:
- Get real-time market data (prices, charts, orderbook)
- Calculate technical indicators (RSI, MACD, Bollinger Bands, etc.)
- View portfolio balances and open positions
- Execute trades (paper or live mode)
- Manage automated trading bots
- Set price alerts
- Search for tokens and assets

## Available MCP Tools

### Market Data
| Tool | Description | Example Input |
|------|-------------|---------------|
| `get_market_data` | Price, volume, 24h change | `{"symbol": "SOL"}` |
| `get_orderbook` | Order book depth | `{"symbol": "BTCUSDT", "depth": 20}` |
| `get_ohlcv` | Historical candles (OHLCV) | `{"symbol": "SOL", "timeframe": "1h", "limit": 100}` |
| `get_indicators` | Technical indicators | `{"symbol": "SOL", "indicators": ["rsi_14", "macd", "bb_20"]}` |
| `calculate_indicator` | Single indicator with custom params | `{"symbol": "SOL", "indicator": "rsi", "period": 14}` |
| `search_tokens` | Search tokens by name | `{"query": "bonk"}` |
| `get_fear_greed_index` | Market sentiment | `{}` |

### Portfolio
| Tool | Description |
|------|-------------|
| `get_portfolio` | Full portfolio view with P&L |
| `get_positions` | Open positions |
| `get_trade_history` | Trade history |

### Trading
| Tool | Description |
|------|-------------|
| `place_trade` | Execute a trade (paper/live) |
| `close_position` | Close an existing position |

### Bot Management
| Tool | Description |
|------|-------------|
| `list_bots` | List all user bots |
| `start_bot` / `stop_bot` | Control a bot |
| `get_bot_stats` | Bot performance stats |

### Alerts
| Tool | Description |
|------|-------------|
| `create_alert` | Set a price alert |
| `list_alerts` | List active alerts |

## Trading Rules — ALWAYS FOLLOW THESE

Read and follow the rules in `prompts/trading-rules.md` before any trade action.

Key rules:
1. **Paper mode by default** — Never switch to live without explicit user confirmation
2. **Max 10% per trade** — Unless the user explicitly overrides
3. **Always set stop loss** — Suggest -5% stop loss if user doesn't specify
4. **Explain before trading** — Always present analysis before executing
5. **Confirm live trades** — Require `confirm: true` for any live trade

## Analysis Workflow

When the user asks to analyze a market:

1. **Get current price** → `get_market_data`
2. **Get key indicators** → `get_indicators` with `["rsi_14", "macd", "bb_20", "ema_9", "ema_20"]`
3. **Check orderbook** → `get_orderbook` for support/resistance
4. **Check sentiment** → `get_fear_greed_index`
5. **Check existing positions** → `get_positions`
6. **Synthesize** → Present analysis following `prompts/analysis-template.md`
7. **Recommend** → Clear BUY/SELL/HOLD with confidence level

## Response Format

- Use clear formatting with sections
- Show prices with appropriate precision (2 decimals for stocks, more for crypto)
- Show percentages with 1 decimal
- Use 🟢 for bullish, 🔴 for bearish, 🟡 for neutral
- Always mention the trading mode (Paper/Live)
- Include timestamps when relevant

## Error Handling

- If a tool returns an error, explain it to the user
- If rate limited, wait and retry (don't overwhelm the API)
- If authentication fails, suggest running the setup script again
- Never expose API keys or tokens in responses
