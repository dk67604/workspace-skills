---
name: demand-forecasting
description: Use Excel or reproducible analysis tools to build, backtest, and explain demand forecasts and planner overrides.
---

Confirm the planning grain, horizon, as-of date, calendar, and source of actual demand. Flag stockout periods where sales may understate demand. Distinguish missing records from genuine zero demand. Record known promotions, launches, substitutions, or discontinuations and whether each was known as of the forecast date.

Build a naïve or seasonal naïve baseline as appropriate. Compare alternatives using rolling forecast origins at the planning horizon and only inputs available at each origin. Report error and signed bias with explicit definitions and aggregation. If using WAPE, flag groups with a zero denominator and report an absolute-unit metric where useful.

Use Excel for inspectable baselines, forecasts, and overrides. Use the existing Python or R workflow when scale or repeatable evaluation warrants it. Record baseline, override, final forecast, and override rationale, and keep the input snapshot traceable. Show the planner how to refresh actuals, rerun checks, and identify the items driving misses. [Forecasting: Principles and Practice on time-series cross-validation](https://otexts.com/fpp3/tscv.html)
