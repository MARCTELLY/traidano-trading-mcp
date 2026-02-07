# Example: Market Analysis

## User Prompt

"Analyze SOL and tell me if I should buy"

## Expected Agent Behavior

1. Call `get_market_data` with `{"symbol": "SOL"}`
2. Call `get_indicators` with
   `{"symbol": "SOL", "indicators": ["rsi_14", "macd", "bb_20", "ema_9", "ema_20"]}`
3. Call `get_orderbook` with `{"symbol": "SOL", "depth": 20}`
4. Call `get_fear_greed_index`
5. Call `get_positions` (check if already holding SOL)
6. Synthesize using the analysis template
7. Give clear BUY/SELL/HOLD recommendation with confidence

## Expected Output

A structured analysis following `prompts/analysis-template.md` with:
- Current price and 24h change
- Indicator values and interpretation
- Support/resistance from orderbook
- Market sentiment
- Clear signal with reasoning
- If BUY: suggested entry, SL, TP, and position size
