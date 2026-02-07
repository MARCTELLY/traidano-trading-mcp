# Example: Portfolio Management

## User Prompt

"Show me my portfolio and suggest any changes"

## Expected Agent Behavior

1. Call `get_portfolio` for balances
2. Call `get_positions` for open positions
3. For each position, call `get_market_data` to get current price
4. Calculate overall exposure and risk
5. Present report using `prompts/report-template.md`
6. Make specific suggestions (rebalance, close losers, etc.)

## Expected Output

A structured portfolio report with:
- Total value and P&L summary
- Asset allocation breakdown table
- Open positions with current P&L
- Risk metrics (exposure, largest position)
- Actionable recommendations based on current market conditions
