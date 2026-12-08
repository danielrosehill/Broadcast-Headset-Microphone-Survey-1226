# Broadcast Headset Microphone Survey (December 2026)

A point-in-time survey of **broadcast headsets**: head-worn headphone + boom-mic combos made for sports commentary and now sold for podcasting and streaming. Each one is judged **only on its microphone**. The goal is to find out which head-worn mics capture wideband, low-DSP audio that is clean enough for both ASR and TTS (voice cloning) training while the speaker moves around.

> **Date caveat.** Prices, availability and model lineups were checked in December 2026 and start going out of date the day they're published. Every price and spec carries an access date and a source.

## Layout

| Path | Contents |
|---|---|
| `docs/brief.md` | The research brief: why, scope, comparison criteria, open questions, first browsing notes |
| `data/schema.json` | Fields recorded for each headset |
| `data/headsets/*.json` | One file per model, with a source for each spec |

## Criteria in brief

Mic element and polar pattern; frequency response (wideband vs narrowband); on-board DSP; termination (XLR, mini-XLR, 3.5 mm, native USB) and USB ADC resolution; phantom power; split vs single cable; detachable or extendable boom; mono vs stereo; dual USB + XLR. A rule of thumb for spotting the category: a broadcast headset publishes its mic specs, while business/call-centre headsets usually don't.
