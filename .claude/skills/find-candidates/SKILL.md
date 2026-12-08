---
name: find-candidates
description: Sweep the market for broadcast/podcast headsets the survey doesn't cover yet: new releases, brands never searched, adjacent product names. Compares against data/headsets and data/rejected.json, then adds keepers (via add-headset) and logs rejects. Use on "find new candidates", "what are we missing", "any new broadcast headsets", or as part of a periodic refresh.
---

# Find new candidates

Goal: don't depend on the author's original browse list. Look for what isn't covered yet.

## 1. Load what's known

- Covered: `jq -r '.models[].model' data/all.json`
- Already rejected: `data/rejected.json`
- Previous sweep: `data/meta.json` (`search_terms_used`, `retailers_checked`, `last_candidate_sweep`)

## 2. Sweep wide and shallow

Run searches in parallel (or split by route across subagents on a cheap model). Cover all four routes:

1. **Product-name synonyms:** broadcast headset, commentary headset, commentator headset, podcast headset, streaming headset, OB/outside-broadcast headset, intercom headset (broadcast), aviation-style broadcast headset, ham-radio headset with broadcast element, "headset microphone XLR", "USB-C broadcast headset". Add any new term to `meta.search_terms_used`.
2. **Manufacturer lineups:** walk every broadcast/intercom brand's current headset page, not just the ones already in the data: Sennheiser, Beyerdynamic, Audio-Technica, AKG, Shure, Rode, Sony, Neumann, DPA, Glensound, Riedel, Clear-Com, RTS/Telex (Bosch), Senal, Superlux, Heil Sound, Audio-Technica Japan-only models, Austrian Audio, Lewitt, EPOS pro line, Yamaha, Samson, MXL, Behringer, Mackie, Fifine, Maono, Logitech G (pro only), HyperX, Audeze, Antlion, BEACN, plus any brand surfacing in step 1.
3. **Retailer category pages:** B&H "Broadcast Headsets", Adorama, Thomann "Broadcast/Commentary headsets", Sweetwater, Full Compass, a European broadcast distributor. Note result counts in `meta.retailers_checked`.
4. **News since `last_candidate_sweep`:** NAB, IBC, NAMM and CES announcements; manufacturer newsrooms; "announces headset" with the year.

## 3. Triage

For each hit not covered and not rejected, apply the inclusion rule in `add-headset` step 2 from a quick look at the spec. Keepers go to `add-headset` (one subagent per brand is fine; each writes only its own files). Clear rejects go to `data/rejected.json` with a one-line reason and today's date.

## 4. Record and ship

Set `meta.last_candidate_sweep` to today. Rebuild (`uv run scripts/build_data.py && uv run scripts/build_table.py`), commit, push, watch CI. Report: added (with one-line reason each), rejected, and searches that came back thin.
