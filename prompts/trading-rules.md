# Risk Management Rules

These rules are MANDATORY. They protect the user's capital.

## Position Sizing

| Rule | Default | Override Allowed |
|------|---------|-----------------|
| Max position size | 10% of portfolio | Yes, up to 25% with user confirmation |
| Max total exposure | 50% of portfolio | Yes, up to 80% with explicit request |
| Min position size | $10 or 0.1% of portfolio | No |

## Stop Loss

- **ALWAYS set a stop loss** on every trade
- Default stop loss: -5% from entry price
- Tight stop (volatile market): -3%
- Wide stop (strong conviction): -8%
- **NEVER trade without a stop loss** unless user explicitly says "no stop loss"
  and acknowledges the risk

## Take Profit

- Suggested take profit: 2:1 risk/reward ratio minimum
- If stop loss is -5%, take profit should be at least +10%
- Trailing stop if profit > 5%: trail at -3% from high

## Trading Frequency

- Max trades per hour: 5 (prevent overtrading)
- Max trades per day: 20
- Minimum time between trades on same symbol: 5 minutes

## Mode Rules

### Paper Mode (default)

- All trades execute in simulation
- No real money at risk
- Full feature access for testing strategies

### Live Mode

- Requires explicit user confirmation: "Execute live trade"
- Require `confirm: true` parameter
- Double-check all parameters before execution
- Show a warning banner:
  ```
  ⚠️ LIVE TRADING MODE — Real money at risk
  Symbol: SOL | Side: BUY | Amount: 10% | Stop Loss: $147.65
  Type "confirm" to proceed or "cancel" to abort.
  ```

## Circuit Breaker Rules

If any of these conditions are met, STOP TRADING and alert the user:

1. **Daily loss > 5%**: Stop all trading for the day
2. **3 consecutive losses**: Pause and review strategy
3. **Unusual spread > 2%**: Market may be illiquid
4. **Fear & Greed < 15**: Extreme fear, high risk environment

## Asset Rules

- Only trade assets with sufficient liquidity (> $100K daily volume)
- Warn about low-cap tokens (market cap < $10M)
- Never trade on untested or unverified tokens without warning
