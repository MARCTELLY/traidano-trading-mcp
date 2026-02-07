# Example: Create Alert

## User Prompt

"Alert me when BTC goes above $100,000"

## Expected Agent Behavior

1. Parse the natural language request into alert parameters
2. Call `create_alert` with:
   ```json
   {
       "symbol": "BTC",
       "condition": "above",
       "price": 100000,
       "message": "BTC crossed above $100,000"
   }
   ```
3. Confirm the alert was created
4. Show current BTC price for context (how far from trigger)

## Expected Output

```
✅ Alert created

Symbol: BTC
Condition: Price above $100,000.00
Current price: $97,450.00 (2.6% away from trigger)

You'll be notified when BTC crosses $100,000.
```

## Variations

- "Alert me if SOL drops below $150" → condition: "below", price: 150
- "Notify me if ETH moves 5%" → condition: "pct_change", threshold: 5
- "Set alerts at BTC support levels" → analyze orderbook first, then set
  alerts at identified support levels
