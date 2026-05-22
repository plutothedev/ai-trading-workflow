# The Complete AI Trading Workflow — Command + Prompt Pack

> Every command, prompt, snippet, and configuration referenced in the video. Organized by segment. Free deliverable for everyone who watched the course.
>
> **How to use:** find the segment you're on, copy the relevant commands/prompts, paste into your terminal or Claude session. Everything in this PDF is paste-ready.
>
> **Video:** [YouTube link]
> **Discord:** [Discord invite]
> **Other free deliverables:** Course Map PDF · Trading-project CLAUDE.md template · Honest Backtest one-pager

---

## PART 1 — FOUNDATIONS (Segs 4–9)

### Seg 5 — Claude Code install

**Mac:**
```bash
curl -fsSL https://claude.ai/install.sh | bash
```

**Windows (PowerShell):**
```powershell
iwr -useb https://claude.ai/install.ps1 | iex
```

**Verify install:**
```bash
claude --version
```

(Check `https://docs.claude.com/en/docs/claude-code` for the latest install method — these change.)

### Seg 6 — API key + env variable (Windows)

**Set permanent env variable:**
```powershell
[System.Environment]::SetEnvironmentVariable('ANTHROPIC_API_KEY', 'sk-ant-paste-your-key-here', 'User')
```

**Verify (in a fresh PowerShell window):**
```powershell
echo $env:ANTHROPIC_API_KEY
```

**On Mac/Linux, add to `~/.zshrc` or `~/.bashrc`:**
```bash
export ANTHROPIC_API_KEY="sk-ant-paste-your-key-here"
```

### Seg 7 — Project structure + CLAUDE.md

**Recommended folder structure for any trading project:**
```
your-trading-project/
├── CLAUDE.md           ← persistent project context
├── research/           ← papers, extraction notes
├── strategies/         ← strategy specs + PineScript
├── backtest/           ← audit results, statistics
├── journal/            ← daily/weekly trade journal
└── ops/                ← runbooks, prompts, configs
```

**CLAUDE.md template:** see separate file `trading-project-CLAUDE.md` in this download bundle. Drop at the root of any new trading project. Customize the bracketed sections.

**Start a Claude session and verify CLAUDE.md loaded:**
```bash
cd /path/to/your-trading-project
claude
```

Then in the Claude session:
```
Read CLAUDE.md and tell me what kind of work I want to do in this project.
```

### Seg 8 — MCP servers

**List installed MCPs (inside a Claude session):**
```
/mcp
```

**Install Brave Search MCP (example):**
```bash
claude mcp add brave-search npx @modelcontextprotocol/server-brave-search
```
(Requires a free `BRAVE_API_KEY` from `brave.com/search/api`.)

### Seg 8 — TradingView MCP install

**Repo:** https://github.com/tradesdontlie/tradingview-mcp

**Easy install (paste into Claude Code):**
```
Install the TradingView MCP server. Clone https://github.com/tradesdontlie/tradingview-mcp.git, run npm install, add it to my MCP config at ~/.claude/.mcp.json, and launch TradingView with the debug port. Then verify the connection with tv_health_check.
```

**Manual install:**
```bash
git clone https://github.com/tradesdontlie/tradingview-mcp.git
cd tradingview-mcp
npm install
```

**Launch TradingView with debug port (Windows):**
```powershell
"C:\Path\To\TradingView.exe" --remote-debugging-port=9222
```

**Launch TradingView with debug port (Mac):**
```bash
./scripts/launch_tv_debug_mac.sh
```

**Add to Claude Code MCP config** (`~/.claude/.mcp.json` or project `.mcp.json`):
```json
{
  "mcpServers": {
    "tradingview": {
      "command": "node",
      "args": ["/full/path/to/tradingview-mcp/src/server.js"]
    }
  }
}
```

**Verify (in Claude session):**
```
Use tv_health_check to verify TradingView is connected.
```

**Use it (read live chart):**
```
Using the TradingView MCP, tell me: what symbol and timeframe is my chart on, the current price, and the last 5 candles' OHLC.
```

**Use it (push PineScript to editor):**
```
Take the VWAP-reversion strategy spec from strategies/path-b-vwap-reversion.md and write me a minimal PineScript v5 indicator that implements it. Use pine_set_source to push it to my TradingView Pine Editor. Then use pine_smart_compile to compile it.
```

### Seg 9 — PineScript v5 essentials (minimum readable script)

```pinescript
//@version=5
indicator("VWAP-Reversion Long", overlay=true)

// Inputs
extension_ticks = input.int(30, "Min extension from VWAP (ticks)")

// Computations
vwap_val = ta.vwap
below_vwap = (vwap_val - low) >= extension_ticks * syminfo.mintick
bar_reverses_up = close > open

// Signal
long_signal = below_vwap and bar_reverses_up

// Plot
plotshape(long_signal, style=shape.triangleup, color=color.green, location=location.belowbar)

// Alert wiring
alertcondition(long_signal, title="Long entry", message="VWAP reversion long")
```

---

## PART 2 — PROMPTING MASTERCLASS (Segs 10–16)

### Seg 10 — Anatomy of a great trading prompt

**5 components:** Role · Context · Task · Constraints · Verification ask.

**Bad prompt (do not do this):**
```
What's a good trading strategy for NQ?
```

**Good prompt (do this):**
```
You are a quant research partner with an intraday-microstructure bias. I trade NQ futures on the 5-minute and 15-minute timeframes during the New York open session (9:30–11:30 ET). I'm interested in liquidity-sweep mean-reversion setups specifically — price taking out the prior session's high or low and reversing within 30 minutes.

Task: walk me through how a quant would formalize this into a testable hypothesis. Specify (a) the precise entry trigger, (b) the precise exit conditions, (c) the holding-time cap, (d) what data I'd need to backtest, (e) what would invalidate the hypothesis.

Constraints: don't give me a finished strategy. Give me the testing framework. Don't optimize parameters; treat any thresholds as variables I'll test later. Don't use the words "guaranteed," "always," or "never."

Before answering, restate my request in your own words and flag any ambiguity in what I've asked.
```

### Seg 12 — Multi-turn patterns

**Checkpoint prompt (every 10-15 turns):**
```
Summarize where we are in this conversation in 5 lines or fewer. Include: what we're working on, what we've decided so far, what's still open.
```

### Seg 14 — Sub-agents

**Independent strategy review (spawn sub-agent):**
```
I want you to spawn a sub-agent for an independent strategy review. Pass it this strategy spec:

[PASTE YOUR STRATEGY SPEC HERE]

Sub-agent instructions: critique this strategy. Without prior context. What's wrong, what's missing, what would a senior quant flag in code review. Be ruthless. Don't be polite.
```

### Seg 16 — The 10 Trading Prompt Templates

See separate file `claude-trading-prompts.md` in this bundle — or below in this document under each segment where each template is used.

---

## PART 3 — PATH A: QUANT RESEARCH (Segs 17–20)

### Seg 17 — Paper sources

- **Google Scholar:** https://scholar.google.com
- **SSRN:** https://www.ssrn.com
- **arXiv q-fin:** https://arxiv.org/list/q-fin/recent

**Recommended starting search patterns:**
- `"market microstructure"`
- `"liquidity provision"`
- `"intraday momentum"`
- `"opening range breakout"`
- `"overnight drift"`
- `"volume profile"`

### Seg 19 — Template 1: Paper Extraction

```
Read this paper [attached]. In 5 numbered points, give me: (1) the testable hypothesis in 1 sentence, (2) the exact entry/exit/hold conditions, (3) the timeframe and asset universe the paper tested, (4) the paper's claimed performance and confidence interval if any, (5) the single biggest weakness or limitation. Don't summarize the literature review. Don't recap the abstract. Just those 5 numbered points.
```

**Follow-up after extraction (adapt to your instrument):**
```
Take that hypothesis and tell me: what's the smallest version of this I could test on [YOUR INSTRUMENT] [YOUR TIMEFRAME] without needing the [paper's special universe]? Keep the core insight but adapt the implementation. Give me a 5-line strategy spec.
```

---

## PART 4 — PATH B: BUILD FROM SCRATCH (Segs 21–24)

### Seg 22 — Template 3: Hypothesis Formalization

```
Here's a market observation I want to test: [observation in plain English].

Walk me through how a quant would formalize this into a testable hypothesis. What's the precise definition? What's the null? What data and sample size would I need? What 3 things could fool me into thinking this works when it doesn't?

Don't suggest a strategy — just the testing framework.
```

### Seg 23 — The 5 statistical questions

Print these and keep them above your desk. Run them on every strategy:

1. How many trades does this generate per period?
2. What's the null hypothesis?
3. How many parameters? Any optimization?
4. What sample size is needed for a 95% CI to not cross zero?
5. What 3 things could fool me into thinking this works when it doesn't?

---

## PART 5 — PATH C: IMPLEMENT YOUR OWN (Segs 25–26)

### Seg 26 — Template 2: Strategy Codification

```
I trade this strategy by hand. Convert it to a PineScript v5 indicator that plots entry markers on the chart. Don't optimize anything; use the parameters I gave you. Comment every condition so I can audit your logic line by line. If any of my rules are too vague to code precisely, ask me before guessing.

Strategy: [STRATEGY NAME]

[Paste your plain-English rules here. Include vague rules — Claude will ask you to discretize them.]
```

---

## PART 6 — IMPLEMENTATION (Segs 27–28)

### Seg 27 — Asking Claude for PineScript

**Specific ask template (works ~70% on first try):**
```
Write me a PineScript v5 indicator that implements [STRATEGY NAME].

Long entry conditions:
- [condition 1]
- [condition 2]
- [time window]

Exits:
- Target: [exit condition]
- Stop: [stop condition]
- Time exit: [time cap]

Specs:
- Parameterize: [list values that should be inputs]
- Hardcode: [list structural constants]
- Comment every condition
- Plot a [shape] [color] at long entries
- Include an alertcondition() at the bottom wired to the long signal
```

### Seg 27 — 3-iteration debug loop

**Debug prompt (paste error verbatim):**
```
Pine Editor returned this error: [paste error text exactly]

Find the smallest fix. Don't rewrite the whole script. Tell me which lines to change.
```

**Cap at iteration 3.** Past 3, restart the session with more context.

---

## PART 7 — PLOTTING (Segs 29–30)

### Seg 30 — Alert configuration

**PineScript line to add to your indicator:**
```pinescript
alertcondition(long_signal, title="Long entry", message="VWAP reversion long")
```

**TradingView alert wiring steps:**
1. Right-click chart → "Add Alert" (or clock icon)
2. Condition dropdown → select your indicator → select the alertcondition
3. Frequency → **"Once Per Bar Close"** (critical — not "Every bar")
4. Expiration → open-ended or maximum allowed
5. Notifications → check "Notify on app" (push to phone)
6. Webhook URL → leave empty for now (filled in when bot is wired in Part 11)

**JSON payload template for alert message** (paste into the "Message" field):
```json
{
  "symbol": "{{ticker}}",
  "signal": "VWAP_LONG",
  "price": {{close}},
  "time": "{{timenow}}",
  "stop": "15 ticks below entry",
  "target": "VWAP touch"
}
```

Double-brace placeholders (`{{ticker}}`, `{{close}}`, `{{timenow}}`) are TradingView variables — substituted at alert fire time.

---

## PART 8 — HONEST BACKTESTING (Segs 31–34)

### Seg 31 — The 4-step audit checklist

For every backtest result before deploying capital:

1. **Holdout split** — train on first 70%, lock parameters, test on holdout 30% ONCE. Never look at holdout twice.
2. **Bonferroni correction** — `corrected_p = raw_p × N` where N = number of configurations tested. If corrected p > 0.05, result is noise.
3. **Bootstrap CI** — resample trades 10,000 times. If 95% CI crosses zero, edge isn't demonstrated.
4. **Walk-forward** — non-overlapping windows, OR block bootstrap by month-long blocks.

### Seg 31 — Sample size rules

- 100+ trades minimum for any conclusion
- 300+ trades for confidence
- 500+ trades before deploying real capital without forward-test

### Seg 32 — Holdout date filter (Pine script gate)

**Ask Claude to add date filter inputs:**
```
Modify this strategy to add input.time() parameters for start_date and end_date. Gate all entries to only fire when current bar time is between start_date and end_date. Keep everything else the same.
```

### Seg 33 — Template 4: Bootstrap Backtest Audit

```
I have a list of trade R-multiples: [paste them here as a comma-separated list].

Run a bootstrap with 10,000 resamples. Compute the 95% confidence interval of the average. Tell me the lower bound and upper bound. Verdict — is the lower bound positive (real edge) or does the range cross zero (not proven)?
```

### Seg 33 — Full audit prompt (combines all 4 steps)

```
Here's a backtest result: [data / screenshot / numbers].

Before I trust this, walk me through the four-step audit:
1. Holdout split — did I do this? If not, what would I need to set up?
2. Bonferroni correction — how many parameter combos did I test? What's the corrected p-value?
3. Bootstrap CI — run a 10,000-resample bootstrap on the trade list. Is the 95% CI lower bound positive?
4. Walk-forward — did I use non-overlapping windows?

For each step, tell me (a) what it tests, (b) the number I should look at, (c) pass or fail.

End with a deployment verdict: GREEN (deploy small), YELLOW (more testing needed), or RED (move on).
```

---

## PART 9 — EXECUTION & RISK (Segs 35–36)

> Segments to be filmed. Commands and prompts will be added here.

---

## PART 10 — COMPOUNDING LOOP (Segs 37–38)

### Seg 38 — Template 5: Daily Review

```
Here's my trade journal for today: [paste journal].
Here's the chart context: [screenshots/data if applicable].

Review the session honestly. Flag:
(a) trades I took outside my stated plan
(b) execution issues — moved stops, missed targets
(c) time-of-day or regime drift
(d) anything I should add to my journal template for next time

Be specific — name the trade numbers.
```

### Template 6: Weekly Drift Check

```
Here are my last 5 trading days: [journal entries].

Compare this week's execution against my stated plan and my prior 4 weeks. Has anything drifted? Specifically check:
(a) time-of-day distribution
(b) win rate by setup type
(c) average R per trade
(d) any new behaviors I've added that aren't in the plan

If you see drift, propose ONE concrete adjustment for next week.
```

### Template 10: Strategy Retirement Check

```
I've been live-trading this strategy for [N] trades. Here are the results: [data].

Compare current live performance against the backtest 95% CI of [range]. Is the live result inside the CI, on the edge, or outside?

If it's drifting outside, propose 3 hypotheses for why (regime change, execution issue, backtest overfit) and what data would distinguish between them.

Recommend: continue / pause / retire.
```

---

## PART 11 — AUTOMATION (Segs 39–40)

> Segments to be filmed. Telegram bot setup and webhook routing commands will be added here after filming.

---

## PART 12 — OUTRO (Segs 41–42)

### Free deliverables in the video description

- **The Complete AI Trading Workflow Course Map** (PDF)
- **This Command + Prompt Pack** (this document, as PDF)
- **Trading-project CLAUDE.md template** (`trading-project-CLAUDE.md`)
- **The 10 Trading Prompts** (`claude-trading-prompts.md`)
- **Honest Backtest One-Pager** (audit checklist as PDF)
- **Three demo PineScript files** (paper-extracted / scratch-built / pre-existing-style)

### Discord

[Discord invite link — added before publish]

---

## How to convert this document to PDF

**Option 1 — VS Code with Markdown PDF extension:**
1. Install "Markdown PDF" extension in VS Code
2. Open this file
3. Ctrl+Shift+P → "Markdown PDF: Export (pdf)"

**Option 2 — Pandoc (command line):**
```bash
pandoc complete-command-pack.md -o complete-command-pack.pdf
```

**Option 3 — Print to PDF from VS Code preview:**
1. Open file → Ctrl+Shift+V for preview
2. Right-click in preview → Print → Save as PDF

---

*This pack updates as the video is filmed. Latest version always available at the video description link.*
