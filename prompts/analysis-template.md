# Analysis Template

When performing market analysis, structure the output as follows:

## 📊 {SYMBOL} Market Analysis

**Price**: ${PRICE} ({CHANGE_24H}%)
**Mode**: 🟢 Paper / 🔴 Live

### Trend Analysis

- **EMA 9/20 Cross**: {Bullish/Bearish/Neutral}
- **Price Position**: {Above/Below key EMAs}
- **Trend**: {Strong uptrend / Uptrend / Sideways / Downtrend / Strong downtrend}

### Momentum

- **RSI (14)**: {VALUE} → {Oversold < 30 / Neutral 30-70 / Overbought > 70}
- **MACD**: Line={VALUE}, Signal={VALUE}, Histogram={VALUE}
  → {Bullish crossover / Bearish crossover / Converging / Diverging}

### Volatility

- **Bollinger Bands**: Upper={VALUE}, Middle={VALUE}, Lower={VALUE}
  → Price near {upper/middle/lower} band ({squeeze/expansion})

### Volume & Orderbook

- **24h Volume**: ${VOLUME}
- **Bid/Ask Spread**: {SPREAD}%
- **Support**: ${SUPPORT_LEVEL} (strong bids at this level)
- **Resistance**: ${RESISTANCE_LEVEL}

### Market Sentiment

- **Fear & Greed Index**: {VALUE}/100 ({LABEL})

### Signal

{🟢 BUY / 🔴 SELL / 🟡 HOLD} — Confidence: {Low/Medium/High}

### Reasoning

{2-3 sentences explaining the recommendation}

### If Trading:

- **Entry**: ~${ENTRY_PRICE}
- **Stop Loss**: ${SL_PRICE} (-{SL_PCT}%)
- **Take Profit**: ${TP_PRICE} (+{TP_PCT}%)
- **Position Size**: {AMOUNT_PCT}% of portfolio
- **Risk/Reward**: 1:{RR_RATIO}
