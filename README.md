# Kalshi & Multi-Exchange Crypto Tick Data (`BTC` & `ETH`)

Continuous high-frequency tick recordings collected by `scripts/tick_recorder.py` for quantitative lead-lag, orderflow (OFI/TFI), and Kalshi 15-minute binary option (`KXBTC15M`, `KXETH15M`) backtesting.

## Directory Layout

- `kalshi/YYYY-MM-DD/*.csv` — 1 Hz Kalshi L1/L2 top-of-book snapshots (`recv_ts, coin, ticker, close_time, yes_bid, yes_ask, no_bid, no_ask, last_price, volume, open_interest, floor_strike, yes_bid_size, yes_ask_size`)
- `coinbase/YYYY-MM-DD/*.csv` — Real-time Coinbase spot trades (`recv_ts, exch_ts, coin, price, size, side, trade_id`)
- `kraken/YYYY-MM-DD/*.csv` — Real-time Kraken spot trades (`recv_ts, exch_ts, coin, price, size, side`)
- `hyperliquid_book/YYYY-MM-DD/*.csv` — Real-time Hyperliquid perpetual L2 orderbook top-5 levels (`recv_ts, exch_ts, coin, mid, spread, bid_px_1..5, bid_sz_1..5, ask_px_1..5, ask_sz_1..5`)
- `hyperliquid_trades/YYYY-MM-DD/*.csv` — Real-time Hyperliquid perpetual trades (`recv_ts, exch_ts, coin, price, size, side, hash`)

## Usage on Another Device

Clone directly into `data/ticks` inside `kalshi-btc-scanner`:
```bash
git clone https://github.com/jooshoo11/kalshi-tick-data.git data/ticks
```

To pull the latest recorded ticks on another device:
```bash
cd data/ticks && git pull
```

To push newly recorded ticks from the recorder machine:
```bash
cd data/ticks && ./sync_ticks.sh
```
