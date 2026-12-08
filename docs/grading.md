# Grading rubric

`scripts/build_data.py` computes these. Results go to `data/all.json` (`quality_points`, `quality_grade`, `parity`, `price_usd`, `price_grade`, `pareto`, plus `references`). The PDF overview page plots them. Change the rubric only in `build_data.py` and update this file in the same commit.

**Quality points (0–4)** come from published mic specs only:
- Top end: ≥18 kHz = 2, ≥15 kHz = 1.5, ≥12 kHz = 1, ≥10 kHz = 0.5, else 0
- Low end: ≤50 Hz = 1, ≤100 Hz = 0.5, else 0
- Output: ≥10 mV/Pa = 1, ≥4 = 0.75, ≥1 = 0.5, lower or unpublished = 0.25

**Quality grade** = 1 + whole points, capped at 5. A model with no published frequency response gets null ("not gradable") rather than a guess.

**Desk-mic parity:** the reference desk mics are scored with the same rubric. A headset has parity when its points are at least the reference's.
- Samson Q2U: 50 Hz–15 kHz, ≈2 mV/Pa, 3 points, grade 4.
- Audio-Technica AT2020: 20 Hz–20 kHz, 14.1 mV/Pa, 4 points, grade 5.
- Their prices (US$70 and US$99) are approximate street prices from 2026-12-08 and aren't part of the dataset.

**Price** uses the US list price, else one US street listing. **Price grade** (5 = most affordable): <$150 = 5, <$300 = 4, <$450 = 3, <$600 = 2, $600+ = 1.

**Pareto frontier:** an in-category model with both a price and a grade is on the frontier when no other such model has at least as many quality points for no more money, while being strictly better on one of the two.

**Known limits:**
- Spec sheets aren't measured the same way across manufacturers.
- Self-noise isn't scored because most headsets don't publish it.
- Two models with the same points can sound very different.
- The grade ranks what is published, not how the mic sounds.

**Awards.** *Best overall sound quality* ranks headsets by quality points, then lower low-end limit, then higher output, then lower price. Headsets from the same maker with an identical published mic are counted once. *Best value* ranks by quality points per US$100, among headsets at Samson Q2U level or better. Both are computed in `build_data.py` (`rank_quality`, `rank_value`).
*Best without XLR* uses the same ranking rule among 3.5 mm, USB-adapter and native-USB headsets (`rank_nonxlr`). *Best XLR without phantom power* does the same among XLR headsets whose mic needs no 48 V (`rank_xlr_nophantom`). Unpublished sensitivity scores the minimum, so native-USB StreamSets, whose sensitivity isn't published, rank below the M20xSTS even though their published mic spec is the same.
