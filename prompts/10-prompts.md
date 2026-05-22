# 10 Prompt Templates for Trading With Claude

> Copy from here during Seg 16. Each template is paste-ready. Read full versions with usage notes in `prompting-masterclass.md` at the video project root.

---

## Template 1 — Paper Extraction

```
Read this paper [attached]. In 5 numbered points, give me: (1) the testable hypothesis in 1 sentence, (2) the exact entry/exit/hold conditions, (3) the timeframe and asset universe the paper tested, (4) the paper's claimed performance and confidence interval if any, (5) the single biggest weakness or limitation. Don't summarize the literature review. Don't recap the abstract. Just those 5 numbered points.
```

---

## Template 2 — Strategy Codification

```
I trade this strategy by hand. [Paste rules in plain English.] Convert this to a PineScript v5 indicator that plots entry markers on the chart. Don't optimize anything; use the parameters I gave you. Comment every condition so I can audit your logic line by line. If any of my rules are too vague to code precisely, ask me before guessing.
```

---

## Template 3 — Hypothesis Formalization

```
Here's a market observation I want to test: [observation in plain English]. Walk me through how a quant would formalize this into a testable hypothesis. What's the precise definition? What's the null? What data and sample size would I need? What 3 things could fool me into thinking this works when it doesn't? Don't suggest a strategy — just the testing framework.
```

---

## Template 4 — Backtest Audit

```
Here's a backtest result: [data / screenshot / numbers]. Before I trust this, walk me through the four-step audit: holdout split, Bonferroni correction, bootstrap confidence interval, walk-forward. For each step, tell me (a) what it tests, (b) what number I should look at, (c) whether my result passes. If you don't have enough info to compute one of the steps, tell me exactly what data you'd need.
```

---

## Template 5 — Daily Review

```
Here's my trade journal for today: [paste journal]. Here's the chart context: [screenshots/data]. Review the session honestly. Flag (a) trades I took outside my stated plan, (b) execution issues like moved stops or missed targets, (c) time-of-day or regime drift, (d) anything I should add to my journal template for next time. Be specific — name the trade numbers.
```

---

## Template 6 — Weekly Drift Check

```
Here are my last 5 trading days: [journal entries]. Compare this week's execution against my stated plan and my prior 4 weeks. Has anything drifted? Specifically check: (a) time-of-day distribution, (b) win rate by setup type, (c) average R, (d) any new behaviors I've added that aren't in the plan. If you see drift, propose ONE concrete adjustment for next week.
```

---

## Template 7 — Independent Strategy Review (Sub-Agent)

```
[Spawn sub-agent.] You haven't seen the prior conversation. I'm going to paste a strategy spec. Without any context except what's in the spec, critique it. What's wrong with it? What's missing? What would a senior quant flag in code review? Be ruthless. Don't be polite.
```

---

## Template 8 — PineScript Debug

```
Here's the PineScript I'm running: [paste code]. Here's the symptom: [describe — wrong markers, no plot, wrong calculation, etc.]. Don't rewrite the whole script — find the one or two lines causing the issue and explain why. If you need to see the chart output to diagnose, ask me for a screenshot.
```

---

## Template 9 — Cost / Slippage Sanity Check

```
Here's a backtest result: [numbers]. The result assumes [specify cost model: commissions, slippage, spread]. What's the result look like under (a) 2x slippage, (b) 50% wider spread, (c) commissions doubled? At what cost-multiplier does the edge disappear? If the edge survives 2x worse costs, that's a real edge. If it dies, the result is brittle.
```

---

## Template 10 — Strategy Retirement Check

```
I've been live-trading this strategy for [N] trades. Here are the results: [data]. Compare current live performance against the backtest 95% CI of [range]. Is the live result inside the CI, on the edge, or outside? If it's drifting outside, propose 3 hypotheses for why (regime change, execution issue, backtest overfit) and what data would distinguish between them. Recommend: continue / pause / retire.
```

---

*All 10 templates ship as a free PDF in the video description.*
