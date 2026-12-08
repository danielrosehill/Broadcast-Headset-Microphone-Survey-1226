---
name: refresh-report
description: Periodic refresh of the whole survey: re-check prices, availability, discontinuations and spec revisions for every model, run a candidate sweep, bump the checked date and rebuild the PDF. Use on "refresh the report", "update the headset survey", "re-check prices", or on a schedule (quarterly is enough).
---

# Refresh the report

The survey is a point-in-time snapshot. A refresh moves the snapshot date, so every value shown as current has to be checked again.

## 1. Re-check every model

Split `data/headsets/*.json` by manufacturer across parallel subagents (cheap model; each owns its brand's files only). For each file:
- `rrp` and the first `price[]` entry: re-fetch, update `amount` and `accessed`/`date`. Keep old prices only if the history is useful (`rrp_historical`).
- `discontinued`: check the manufacturer page and the main retailers.
- New revision (MK II, "a" suffix, new part number): if the mic spec changed, make a new file via `add-headset`; otherwise add it to `variants`.
- Fill any `null` field a new source now answers. Don't touch values that are still right, except for their access date.

## 2. Sweep for new models

Run `find-candidates`.

## 3. Bump the snapshot date

Set `data/meta.json` → `checked` to today (YYYY-MM-DD). The PDF title box, footer and price headers read it from there. Also update the date in `README.md` and in the "Findings so far" heading if the findings changed.

## 4. Rebuild and verify

```
uv run scripts/build_data.py && uv run scripts/build_table.py
```
Commit and push; `.github/workflows/build-pdf.yml` builds the PDF (never compile locally). `gh run watch` the run, pull, render pages with `pdftoppm -r 80 -png report/*.pdf /tmp/bhs/p`, and look at them: new rows present, nothing overflowing, the date updated.

Report what changed: price moves, discontinued, added, rejected.
