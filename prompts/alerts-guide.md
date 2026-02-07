# Alerts Guide

## Creating Alerts

Use the `create_alert` tool to set price alerts. The user can request alerts in
natural language, and you should translate them into the correct parameters.

## Alert Types

### Price Above
Trigger when price crosses above a threshold.

```json
{
    "symbol": "BTC",
    "condition": "above",
    "price": 100000,
    "message": "BTC crossed above $100,000"
}
```

### Price Below
Trigger when price drops below a threshold.

```json
{
    "symbol": "ETH",
    "condition": "below",
    "price": 3000,
    "message": "ETH dropped below $3,000"
}
```

### Percentage Change
Trigger on a percentage move from current price.

```json
{
    "symbol": "SOL",
    "condition": "pct_change",
    "threshold": -10,
    "message": "SOL dropped 10% from alert creation price"
}
```

## Managing Alerts

- `list_alerts` — Show all active alerts with their conditions
- `create_alert` — Create a new alert

## Best Practices

- Set alerts at key support/resistance levels identified in analysis
- Use percentage-based alerts for volatile assets
- Combine alerts with analysis: "Alert me when RSI drops below 30"
  translates to monitoring the price level where RSI would reach 30
- Always confirm alert parameters before creating
