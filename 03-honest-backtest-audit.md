# Honest Backtest — The 4-Step Audit

> Print this. Stick it above your desk. Run every backtest result through it before you trust a single number.
>
> Free from *The Complete AI Trading Workflow* video.

---

## Step 1 — HOLDOUT SPLIT

**Rule:** Train on the first 70% of historical data. LOCK parameters. Test on the last 30% ONCE. Never look at the holdout twice.

**Pass:** holdout numbers track training numbers (similar Sharpe / win rate / drawdown)
**Fail:** holdout falls off a cliff vs training — strategy was overfit

**The brutal rule:** if you see bad holdout results and go back to re-tune, you've burned the holdout. Get fresh data. Start over. No exceptions.

---

## Step 2 — BONFERRONI CORRECTION

**Formula:**
```
corrected_p = raw_p × N
```
Where N = number of parameter configurations you tested.

**Worked example:**
- Tested 150 parameter combos. Best one shows raw p = 0.01.
- corrected_p = 0.01 × 150 = **1.5** → NOT significant, result is noise.

- Same backtest, raw p = 0.0001.
- corrected_p = 0.0001 × 150 = **0.015** → significant, real edge.

**The rule:** if you grid-search 200+ configurations, your "winning" result almost always dies under Bonferroni. That's the multiple testing problem catching the noise.

---

## Step 3 — BOOTSTRAP CONFIDENCE INTERVAL

**Process:**
1. Take your list of trade R-multiples.
2. Resample 10,000 times with replacement.
3. Compute the average each time → 10,000 averages.
4. Sort. Drop the bottom 2.5% + top 2.5%. What's left = your 95% CI.

**Pass:** CI all positive (e.g. [+0.05R, +0.55R]) → real edge demonstrated
**Fail:** CI crosses zero (e.g. [-0.10R, +0.70R]) → not proven, don't deploy

**Ask Claude:**
```
I have a list of trade R-multiples: [paste them]. Run a bootstrap with 10,000 resamples. Compute the 95% CI of the average. Verdict — lower bound positive or crosses zero?
```

---

## Step 4 — WALK-FORWARD + BIAS CHECKS + COST MODELING

### Walk-forward
- **Non-overlapping windows ONLY.** 5 separate time periods, each tested independently.
- Overlapping windows = statistical theater. Same data dressed up to look like multiple tests.

### Bias checks
- **Look-ahead** — Did you use info your strategy didn't actually have yet? (e.g., close price for an entry that fired intra-bar)
- **Survivorship** — Are you testing on a universe that's already excluded failures?
- **Phantom fills** — Did you assume fills at prices the market only touched? Require trade-through by 1+ tick.

### Cost modeling — the 2x rule
Run your backtest at **2x worse costs** than realistic:
- Double commissions
- Double slippage
- 50% wider spread

**Pass:** edge survives 2x worse costs → real edge, robust enough for live
**Fail:** edge dies at 2x → brittle, real-world friction will eat it alive

---

## SAMPLE SIZE RULES

- **100+ trades** — minimum for any conclusion
- **300+ trades** — confidence
- **500+ trades** — deployment-grade without forward test

Below 100 trades is guessing dressed up as data.

---

## DEPLOYMENT VERDICT

Run all 4 steps. Then ask Claude:

```
Walk me through the four-step audit on this backtest result: [data].

Tell me which steps pass, which fail. End with a verdict: GREEN (deploy small), YELLOW (more testing needed), or RED (move on).
```

---

## NONE OF THESE STEPS ARE OPTIONAL

Each step alone is necessary. None of them work alone. You need all four to actually trust a backtest result.

Skip any one of them, and you're still guessing.

The strategies that survive all four — those are the ones worth your forward-test capital.

---

*Free from The Complete AI Trading Workflow course · paidbypluto*
