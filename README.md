# The Complete AI Trading Workflow — Free Resources

Companion resources for the YouTube video **The Complete AI Trading Workflow — Claude + TradingView (Build, Plot, Audit, Trade Any Strategy)**.

Three strategy-origin paths → one shared pipeline → audit-first deployment. Everything used in the video is here.

> ⚠️ **None of this is financial advice.** The strategies in this repo are educational demos. They are not the strategies I trade live. Anything you run with real money — audit it yourself, paper-trade it, and size accordingly.

---

## What's in here

| # | File | What it is |
|---|---|---|
| 1 | [`01-course-map.md`](01-course-map.md) | One-page course outline — what every segment covers |
| 2 | [`02-command-pack.md`](02-command-pack.md) | Every Claude prompt, PowerShell command, and config snippet from the video, segment by segment |
| 3 | [`03-honest-backtest-audit.md`](03-honest-backtest-audit.md) | The 4-step audit (Holdout / Bonferroni / Bootstrap / Walk-forward). Print it, stick it above your desk |
| 4 | [`prompts/10-prompts.md`](prompts/10-prompts.md) | The 10 prompt templates — paper extraction, strategy codification, audit, daily review, drift check, sub-agent review, PineScript debug, cost/slippage sanity, retirement check |
| 5 | [`templates/trading-project-CLAUDE.md`](templates/trading-project-CLAUDE.md) | Production-grade `CLAUDE.md` template for your own trading project — hard-codes the 4-step audit, conversation patterns, model routing, position sizing defaults |
| 6 | [`pinescripts/`](pinescripts/) | Three demo PineScript v5 indicators — one per path covered in the video |

---

## Demo strategies — the three paths

These are **demo strategies**. They show the workflow, not my live edge. Each one needs to be run through the 4-step audit before any real capital touches it.

### Path A — Opening Range Breakout
[`pinescripts/path-a-orb.pine`](pinescripts/path-a-orb.pine)

Configurable opening-range window (default 5 minutes). RTH-gated. One trade per side per session. Emits JSON alert payloads ready for a Telegram webhook.

Inspired by the methodology in the Zarattini ORB literature. Educational only.

### Path B — VWAP Reversion
[`pinescripts/path-b-vwap-reversion.pine`](pinescripts/path-b-vwap-reversion.pine)

Long-only. Looks for price stretched at least N ticks below VWAP (default 30), then a bullish reclaim bar. Built from scratch on camera in the video.

### Path C — Daily Pivot-Point Bounce
[`pinescripts/path-c-pivot-bounce.pine`](pinescripts/path-c-pivot-bounce.pine)

Daily classical pivots (PP / R1 / S1 / R2 / S2). Long bounce off S1, short rejection off R1. One trade per side per day.

---

## How to use this repo

1. **Watch the video first.** This repo is the workbook — the video is the lecture. The files make sense in context.
2. **Open `01-course-map.md`.** It maps every file to the segment it appears in.
3. **Drop the PineScripts into TradingView.** Pine Editor → New → paste → Add to chart. Customize the inputs.
4. **Read `03-honest-backtest-audit.md` before you trust any backtest result.** This part is non-negotiable.
5. **Use `templates/trading-project-CLAUDE.md`** as the starting point for your own Claude-Code-driven trading project.
6. **`prompts/10-prompts.md`** is the prompt library. Copy / adapt / paste.

---

## The stack

- **Claude Code** + **Anthropic API** — strategy work, audits, debugging, daily review
- **TradingView** + **PineScript v5** — chart, indicator, backtest
- **TradingView MCP** ([`tradesdontlie/tradingview-mcp`](https://github.com/tradesdontlie/tradingview-mcp)) — programmatic TradingView access from Claude Code
- **Tradovate** — sim broker for paper-trading the manual loop
- **Telegram bot** — phone alerts (covered conceptually in the video; full automation walkthrough in a follow-up video)

---

## Discipline rules — non-negotiable

1. **No deployment without all 4 audit steps passing.** Holdout, Bonferroni, Bootstrap, Walk-forward. Each one alone is necessary. None of them work alone.
2. **100+ trades minimum** for any conclusion. 300+ for confidence. 500+ for deployment-grade.
3. **Cost model at 2× realistic.** Double commissions, double slippage, 50% wider spread. If the edge dies, it wasn't real.
4. **Burned the holdout? Get fresh data. Start over.** No exceptions.
5. **Paper trade first.** Always.

---

## Stay in the loop

- 🎥 [YouTube → @buildingpluto](https://www.youtube.com/@buildingpluto)
- 💬 [Discord community](https://discord.gg/your-invite) *(replace with your real invite)*
- 🐦 [Twitter / X](https://twitter.com/buildingpluto) *(replace if different)*

---

## License

MIT — see [`LICENSE`](LICENSE). Use it, modify it, ship it. Just don't blame me if it loses money.
