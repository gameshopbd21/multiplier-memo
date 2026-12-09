# Multiplier Memo

**Track:** Base Stocks Maxxing Season — Agentic Stock Finance
**X:** @ShohanHossain_4
**Deadline:** Dec 12, 2026, 11:59 PM UTC

## The distinct idea
Most stock agents chase price, yield, or trades. Multiplier Memo does the unglamorous job nobody explains: when a tokenized stock on Base changes its multiplier after a split or reinvested dividend, the agent tells the holder — in one plain-English memo — what changed, how many effective shares they now represent, and how their cost basis per share adjusts. It also emits machine-readable JSON so other agents, wallets, and tax tools can consume the same explanation.

## What it does
- Simulates split, reinvested-dividend, and reverse-split multiplier changes
- Computes effective shares before/after
- Keeps total cost basis constant and adjusts cost per effective share
- Produces an audit memo + agent-readable JSON
- Read-only by design: no trading, no custody, no wallet signing, no US trading enablement

## Run
Open `index.html`, or serve the folder:
```bash
python3 -m http.server 8000
```
Tests:
```bash
node tests/agent.test.js
```

## Demo
`demo/multiplier-memo-demo.mp4` (captioned walkthrough) and `demo/thumbnail.png`.

## Safety / compliance note
Sample data only. Not financial advice and not an offer or solicitation to buy or sell any security or tokenized stock. Production version would read public Base tokenized-stock multiplier data read-only.
