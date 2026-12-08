---
name: add-headset
description: Add one broadcast/podcast headset (or head-worn mic) to the survey. Researches the mic spec sheet and writes data/headsets/<manufacturer>-<slug>.json with a source for every value, then commits so CI rebuilds the PDF. Use on "add the <model>", "include <model> in the survey", or for each candidate find-candidates accepts.
---

# Add a headset

Repo root: the folder holding `data/schema.json`. The survey judges **only the microphone**. Read `docs/brief.md` (scope, criteria) once per session.

## 1. Check it isn't already covered

- `ls data/headsets/` and `grep -il "<model>" data/headsets/*.json`. A revision (e.g. "MK II", "a" suffix) goes into the existing file's `variants` unless its mic spec differs.
- `grep -i "<model>" data/rejected.json`. If it's there, only proceed when a new revision or spec sheet changes the recorded reason, and remove that entry.

## 2. Decide whether it belongs

In category when **all** hold:
- Head-worn boom mic, sold as broadcast, commentary, podcast, streaming or pro intercom headset.
- The manufacturer publishes the mic's element and frequency response (business/gaming headsets usually don't: that is the main rule of thumb).
- Not narrowband (upper limit at or above about 10 kHz) and no always-on DSP that can't be bypassed.

Borderline (mic-only, add-on boom, dongle USB) → write the file with `"in_category": false` and a clear `category_note`. Clearly out → add an entry to `data/rejected.json` (`name`, `reason`, `checked`) instead of a headset file, and stop.

## 3. Research

Order of sources: manufacturer spec sheet / datasheet PDF → manufacturer press release → B&H, Adorama, Thomann, Full Compass → trade press (Radio World, TV Technology) for dates. If a site blocks you (403, bot wall), change route (another fetch tool, the Wayback Machine, a real browser) before giving up.

## 4. Write the file

`data/headsets/<manufacturer>-<model-slug>.json`, lowercase, hyphenated (e.g. `sennheiser-hmd-27.json`). Follow `data/schema.json` exactly, including `introduced`, `discontinued`, `rrp`, `ears`, `fit`.

- `null` for anything unpublished. **Never guess**; inferred values carry `"confidence": "inferred"` and say what they were inferred from.
- Every non-null spec has an entry in `sources[]` with `url`, `accessed` (today, YYYY-MM-DD) and `what`.
- `rrp` = manufacturer list/MAP price only; street prices go in `price[]` with seller and date. Mark launch-year prices with the word "launch" in `rrp.basis`.
- Sensitivity verbatim with units (the build script converts dB re 1 V/Pa to mV/Pa).
- Validate: `jq -e . data/headsets/<file>.json`.

## 5. Rebuild and ship

```
uv run scripts/build_data.py     # data/all.json (input to the PDF)
uv run scripts/build_table.py    # docs/comparison.md
```
Check the new row in `data/all.json` (element, pattern, power, connector normalised as expected; fix `scripts/build_data.py` if a new wording isn't recognised). Commit and push. **Don't compile the PDF locally**: `.github/workflows/build-pdf.yml` builds it and commits it back. Watch the run (`gh run watch`), pull, and look at the rendered row.
