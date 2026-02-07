# Example: Bot Management

## User Prompt

"List my bots and show their performance"

## Expected Agent Behavior

1. Call `list_bots` to get all user bots
2. For each active bot, call `get_bot_stats` to get performance metrics
3. Present a summary table with bot status and P&L
4. Highlight any bots that need attention (losing, stopped, errors)

## Expected Output

```
🤖 Your Trading Bots

| Bot | Strategy | Symbol | Status | 24h P&L | Total P&L |
|-----|----------|--------|--------|---------|-----------|
| RSI Bot | RSI Oversold | SOL | 🟢 Running | +$45.20 | +$312.50 |
| Grid Bot | Grid Trading | BTC | 🟢 Running | +$12.80 | +$89.40 |
| MACD Bot | MACD Cross | ETH | 🔴 Stopped | — | -$23.10 |

Recommendations:
- RSI Bot is performing well, no changes needed
- MACD Bot on ETH has been stopped with a loss — review strategy
  parameters before restarting
```

## Common Actions

- "Start my RSI bot" → Call `start_bot` with bot ID
- "Stop all bots" → Call `stop_bot` for each active bot
- "How is my grid bot doing?" → Call `get_bot_stats` for that specific bot
