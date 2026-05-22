---
type: course-curriculum
created: 2026-05-19
video: 2026-05-nq-claude-tradingview-workflow
status: draft-v1-master
target-runtime: ~3hr (180min)
---

# Course Curriculum — One-Page Master Outline

> The spine of the video. Each row is a segment. Use this for chapter markers in YouTube, the description, the free deliverable PDF, and the script.

**Target runtime:** ~3 hours (2.5–3.5hr acceptable range)
**Segment count:** 41 segments grouped into 12 parts
**Format:** course-style with explicit part-divider slates between major sections

---

## PART 0 — Cold Open (0:00 – 0:05)

| # | Segment | Target time |
|---|---|---|
| 1 | Hook | 0:30 |
| 2 | What this video is / who it's for / who it's not for | 2:30 |
| 3 | The principle + the 12-part course map | 2:00 |

## PART 1 — Foundations (0:05 – 0:25)

| # | Segment | Target time |
|---|---|---|
| 4 | TradingView setup (free vs Premium, why) | 4:00 |
| 5 | Claude Code install + first run (Mac + Windows) | 4:00 |
| 6 | Anthropic API key + token economy reality check | 3:00 |
| 7 | Project structure + your trading-project CLAUDE.md | 5:00 |
| 8 | MCP servers — what they are + which ones traders need | 4:00 |
| 9 | PineScript v5 essentials (so Claude's output makes sense) | 4:00 |

## PART 2 — Prompting Masterclass (0:25 – 0:55)

> The chunk most AI-trading videos skip entirely. See `prompting-masterclass.md` for the full reference.

| # | Segment | Target time |
|---|---|---|
| 10 | Anatomy of a great Claude prompt for trading work | 5:00 |
| 11 | Designing your CLAUDE.md (system prompt at the project level) | 4:00 |
| 12 | Multi-turn conversation patterns + when to start fresh | 4:00 |
| 13 | Context management — keeping Claude on the rails | 3:00 |
| 14 | Sub-agents + parallel work (research / code / review) | 4:00 |
| 15 | Cost & token economy — Opus / Sonnet / Haiku routing | 3:00 |
| 16 | 10 prompt templates for trading (live walkthrough of each) | 7:00 |

## PART 3 — Path A: Quant Research → Strategy (0:55 – 1:15)

| # | Segment | Target time |
|---|---|---|
| 17 | Where to find papers (Scholar / SSRN / arXiv / patterns to search for) | 4:00 |
| 18 | How to read a paper critically with Claude (extraction prompt) | 6:00 |
| 19 | Live walk-through — paper to testable hypothesis | 6:00 |
| 20 | Three more example papers (compressed) showing the range | 4:00 |

## PART 4 — Path B: Build From Scratch With Claude (1:15 – 1:35)

| # | Segment | Target time |
|---|---|---|
| 21 | Conversational ideation framework + the framing prompt | 5:00 |
| 22 | Live walk-through — observation to formal strategy spec | 8:00 |
| 23 | Statistical thinking with Claude as partner (the Socratic pattern) | 4:00 |
| 24 | Iteration patterns — how many turns is "done"? | 3:00 |

## PART 5 — Path C: Implement Your Own Strategy (1:35 – 1:50)

| # | Segment | Target time |
|---|---|---|
| 25 | Discretizing your discretion — write rules in plain English first | 5:00 |
| 26 | The codification prompt + live walk-through | 6:00 |
| 27 | Common pitfalls when codifying a discretionary strategy | 4:00 |

## PART 6 — Implementation: PineScript + Iteration Loop (1:50 – 2:05)

| # | Segment | Target time |
|---|---|---|
| 28 | Asking Claude for PineScript v5 — what to specify, what to leave open | 4:00 |
| 29 | The 3-iteration debug loop (live, real errors) | 6:00 |
| 30 | When to fall back to manual coding vs trust Claude | 3:00 |
| 31 | Optimizing for readability + maintainability | 2:00 |

## PART 7 — Plotting + Visual Tuning (2:05 – 2:15)

| # | Segment | Target time |
|---|---|---|
| 32 | Marker design — readable at a glance on phone | 4:00 |
| 33 | Alert configuration — webhooks, mobile, desktop | 3:00 |
| 34 | Indicator design principles (3 rules for any indicator built through this workflow) | 1:30 |
| 35 | The glance-readability rule | 2:30 |

## PART 8 — Honest Backtesting (2:15 – 2:50) [DIFFERENTIATOR SEGMENT]

| # | Segment | Target time |
|---|---|---|
| 36 | Statistics primer — p-value, CI, power, sample size, in plain English | 6:00 |
| 37 | The multiple-testing problem — why "I tested 200 configs and one worked" is meaningless | 4:00 |
| 38 | Holdout split design (70/30, never look twice) — live walkthrough | 5:00 |
| 39 | Bonferroni correction — worked example | 4:00 |
| 40 | Bootstrap confidence interval — worked example with 10K resamples | 5:00 |
| 41 | Walk-forward analysis — non-overlapping windows + block bootstrap | 4:00 |
| 42 | Look-ahead bias / survivorship bias / phantom fill — what kills retail backtests | 4:00 |
| 43 | Cost modeling — commissions, slippage, spread, fees in your backtest | 3:00 |

## PART 9 — Execution & Risk Management (2:50 – 3:00)

| # | Segment | Target time |
|---|---|---|
| 44 | Position sizing — fixed fractional vs Kelly vs minimum-size forward test | 4:00 |
| 45 | Drawdown discipline + circuit breakers | 3:00 |
| 46 | The manual execution loop — alert → broker → trade → log | 3:00 |

## PART 10 — The Compounding Loop (3:00 – 3:10)

| # | Segment | Target time |
|---|---|---|
| 47 | Trade journaling — what to capture, what to skip | 3:00 |
| 48 | Daily review with Claude — review prompt + drift detection | 4:00 |
| 49 | Weekly review + when to retire a strategy | 3:00 |

## PART 11 — Automation Architecture (3:10 – 3:20)

| # | Segment | Target time |
|---|---|---|
| 50 | When manual → bot is the right move | 2:00 |
| 51 | Bot architecture (framework, order routing, account state, journaling) | 4:00 |
| 52 | Circuit breakers + kill switches + health monitors (Telegram alerts) | 4:00 |

## PART 12 — Case Study + Outro (3:20 – 3:30)

| # | Segment | Target time |
|---|---|---|
| 53 | End-to-end case study — one strategy from idea/paper to live indicator (condensed) | 6:00 |
| 54 | Where this all breaks (honest limits) | 3:00 |
| 55 | Free deliverables + Discord CTA + series tease | 2:00 |
| 56 | Sign-off | 0:30 |

---

## Notes on numbering

Segment numbers in this curriculum (1–56) supersede the previous v2 numbering. The script-outline.md uses these numbers. YouTube chapter markers use them in the description.

The 56-segment count includes brief beat-segments (part dividers, anchor-line callbacks, short connective beats). The 41-segment count in README.md refers to **substantive** segments, treating part dividers and short beats as glue rather than standalone. Both numbers are correct.

## Free deliverable potential

This curriculum doc itself, lightly formatted as a PDF, becomes one of the free deliverables in the YouTube description:

**"The Complete AI Trading Workflow — Course Map PDF"** — viewers can use it as a worksheet alongside the video.

## Time-budget guardrails

- Part 2 (Prompting Masterclass) is the most-requested section per pluto's framing. Currently 30 min. Acceptable to extend to 40 if shooting reveals more sauce to deliver.
- Part 8 (Honest Backtesting) is the differentiator. Currently 35 min. Do NOT compress below 30 min in the edit — the depth IS the differentiator.
- Cold open (Part 0) must stay tight (<6 min) regardless of script-writing temptations.
- Total target: 180 min. Hard ceiling: 210 min. Below 150 min → reconsider whether v3 scope is right.
