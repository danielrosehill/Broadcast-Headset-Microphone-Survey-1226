# Broadcast Headset Microphone Survey (December 2026)

**[📄 Read the report (PDF)](report/Broadcast-Headset-Microphone-Survey-1226.pdf)**: quality grades (1–5), parity with the Samson Q2U and AT2020 desk mics, price grades, a price/quality frontier chart, and per-model spec tables. Every raw field for every model, with sources, is in the **[data appendix (PDF)](report/Broadcast-Headset-Microphone-Survey-1226-Raw-Data.pdf)**.

A point-in-time survey of **broadcast headsets**: head-worn headphone + boom-mic combos made for sports commentary and now sold for podcasting and streaming. Each one is judged **only on its microphone**. The goal is to find out which head-worn mics capture wideband, low-DSP audio that is clean enough for both ASR and TTS (voice cloning) training while the speaker moves around.

> **Date caveat.** Prices, availability and model lineups were checked in December 2026 and start going out of date the day they're published. Every price and spec carries an access date and a source.

## Layout

| Path | Contents |
|---|---|
| [`report/Broadcast-Headset-Microphone-Survey-1226.pdf`](report/Broadcast-Headset-Microphone-Survey-1226.pdf) | **The report**: mic comparison by element (response bars, sensitivity, SPL, power), form factor and price, dates by manufacturer. Built from `report/survey.typ` by GitHub Actions (`.github/workflows/build-pdf.yml`) on every data change |
| `scripts/build_data.py` | Normalises `data/headsets/*.json` into `data/all.json`, the input for the Typst report |
| `data/all.json` | **All models in one JSON file**, normalised (generated: edit `data/headsets/*.json`, never this) |
| `data/meta.json` | Snapshot date shown in the PDF, search terms and retailers covered |
| `data/rejected.json` | Candidates looked at and left out, with reasons |
| `.claude/skills/` | Agent skills: `add-headset`, `find-candidates`, `refresh-report` |
| `docs/analysis-*.md` | USB vs XLR vs 3.5 mm, capsule technology and the desk-mic comparison, market growth and naming. The PDF sections are condensed from these |
| `docs/sweep-*.json` | Raw results of each candidate sweep |
| `docs/brief.md` | The research brief: why, scope, comparison criteria, open questions, first browsing notes |
| `data/schema.json` | Fields recorded for each headset |
| `data/headsets/*.json` | One file per model, with a source for each spec |

## Criteria in brief

Mic element and polar pattern; frequency response (wideband vs narrowband); on-board DSP; termination (XLR, mini-XLR, 3.5 mm, native USB) and USB ADC resolution; phantom power; split vs single cable; detachable or extendable boom; mono vs stereo; dual USB + XLR. A rule of thumb for spotting the category: a broadcast headset publishes its mic specs, while business/call-centre headsets usually don't.

## Findings so far (2026-12-08)

- **Best overall sound quality (on paper): AKG HSC 271** (the HSC 171 has the same mic), about US$272. Runners-up: Sennheiser HME 27, DPA d:fine in-ear broadcast.
- **Best value for money: Audio-Technica ATH-M20xSTS**, US$99. Runners-up: Senal SMH-1020CH2, Rode NTH-100M.
- **Best without XLR (phone or laptop direct, no phantom power): ATH-M20xSTS** again. Runners-up: Rode NTH-100M, Senal SMH-1020CH2. The ATH-M50xSTS-USB publishes the same mic spec and adds a native 24/96 converter.
- **Best XLR without phantom power: Audio-Technica BPHS1** (dynamic, 40 Hz–20 kHz, US$239). Runners-up: Sennheiser HMD 300, Senal SMH-1010CH.

The full table is `docs/comparison.md`. Per-brand notes are in `docs/findings-*.md`.

- **The ATH-M20xSTS and ATH-M50xSTS have the same published mic specs.** Both: back-electret condenser, "unidirectional" (marketed as cardioid), −44.5 dB, 50–20,000 Hz at 3 cm. Checked on audio-technica.com. A-T doesn't say they share a capsule, so that part is inferred. The M20xSTS doesn't connect over USB natively: its 3.5 mm adapters do the conversion, at 16/24-bit and 48/96 kHz. The M50xSTS-USB has a built-in converter at up to 24-bit/96 kHz.
- **Native USB is almost nonexistent.** Outside the A-T StreamSets, no broadcast headset with a published mic spec and native USB was found. The pro broadcast lines (Sennheiser HMD/HME, Beyerdynamic DT 2x7/797, AKG HSC/HSD, Shure BRH, A-T BPHS) all use XLR or a detachable multi-pin cable.
- **No head-worn unit has both USB and XLR.** A-T sells separate analogue and USB StreamSets.
- **No broadcast headset has an extendable boom.** Telescoping booms exist only on bodypack head-worn mics (DPA 4488/6066) and gaming headsets. Few makers publish boom length (Beyerdynamic DT 297/797: 120 mm gooseneck).
- **Corrected names:** "BPHS1-CCA" is the A-T BPHS2C/BPHS2Ca. Sennheiser "506-902" is the HMD 27. Yamaha "HBH250M" is the HPH-250M. There's no "ATH-M20xSTS-USB".
