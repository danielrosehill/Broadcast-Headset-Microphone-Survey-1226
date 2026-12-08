# Technology analysis: head-worn mic capsules vs desk mics

Written 2026-12-08. Marks: **confirmed (source n)** or **inferred**. [SS] = figure seen only in a search-result summary, not read from the page or datasheet; recheck before publishing. [R] = read directly.

## Headline answers

1. **Capsules.** Small back-electret or pre-polarized condensers (about 6 mm) give the best response and sensitivity. Miniature dynamics (Sennheiser BMD, AKG HSD) are tougher but top out at 12-18 kHz and are less sensitive (0.4-1.4 mV/Pa in this repo's data). Omni capsules have no proximity effect. Capsule size trades against self-noise.
2. **Best head-worn mics.** DPA 4088 (26 dB(A) [SS]), Shure TH53 (24.5 dB(A) [SS]) and Countryman E6 (24 dB(A) standard gain [SS]) publish the best verifiable figures. Of the broadcast headsets, only AKG HSC 171/271 publish noise (22 dB(A), repo data). Others publish only SNR.
3. **Versus desk mics.** A good headset is within about 2-6 dB of the AT2020's 20 dB(A) at the capsule (inferred), while the capsule sits about 21 dB closer to the voice (inferred arithmetic). It matches or beats a desk mic on room sound and distance consistency. It loses on breath, plosives, boom thumps and bass tilt (inferred). For TTS data, consistency and low room sound matter most. No sourced evidence of headset use in TTS datasets was found.
4. **Tips.** Capsule at the mouth corner, about 1/4 in off the face, foam windscreen, fixed marked boom position, peaks near -12 dBFS, 60-80 Hz high-pass.

## 1. Technology

| Family | Examples | Published detail |
|---|---|---|
| Back-electret / pre-polarized condenser | DPA 4088 (capsule 6.4 mm, 14 g [R, 1]); Sennheiser ME 3 (pre-polarized, cardioid, 1.6 mV/Pa, 150 dB SPL, 50-18,000 Hz [R, 2]); Sennheiser HME 26-II/27 (BKE 4-2 omni / 4-4 cardioid, repo data) | Condensers in `data/all.json`: 4-25 mV/Pa, max SPL 126-150 dB, top end 15-20 kHz |
| Miniature dynamic, some noise-compensating | Sennheiser HMD 26-II (BMD 424, hypercardioid, 40-16,000 Hz [SS, 3]); AKG HSD 171/271; AT BPHS1 | Dynamics in `data/all.json`: 0.4-1.4 mV/Pa, 12-20 kHz top end |

- **Capsule size.** Confirmed: DPA 4088 capsule is 6.4 mm [1]. AT2020 16 mm is not confirmed here (A-T page 403; no fetched source gave the diameter). Inferred: a diaphragm with roughly one sixth the area collects less signal, so self-noise is higher.
- **Pattern at 2-3 cm.** Confirmed [1]: DPA designs the 4088 for linear bass at 2-3 cm; roll-off grows with distance. Confirmed [SS, 4][SS, 5]: omni mics have no proximity effect, and unidirectional mics gain bass as the source nears (up to about 16 dB below 100 Hz, design dependent). Inferred: a directional headset capsule has bass boost at 2-3 cm and is tuned to compensate.
- **Plosives and breath.** Confirmed [SS, 6]: Countryman puts the element at the corner of the mouth, about 1/4 in from the face. Too far forward gives breath pops, too far back loses bass and isolation. Inferred: directional capsules are more exposed to air bursts.
- **Self-noise and low frequencies.** Inferred: a small capsule trades extended bass against sensitivity. Headset condensers publish 24-26 dB(A) [SS], against 20 dB(A) for the AT2020 [R, 14][SS, 9].
- **Boom mechanics.** Confirmed (repo data, AKG HSC 171): shock-mounted transducer on a flexible gooseneck. Inferred: the boom couples jaw, cable and headband movement into the capsule as low-frequency thumps. A shock mount and a snug fit reduce it.

## 2. Best head-worn performance

| Mic | Type, pattern | Self-noise | Max SPL | Sensitivity | Response | Source |
|---|---|---|---|---|---|---|
| DPA 4088 | Condenser, cardioid | 26 dB(A) typ, 28 max [SS] | 144 dB peak (classic); 137 dB peak at 1% THD, CORE+ [SS] | 6 mV/Pa [SS] | not found | 10 |
| DPA 4066 | Condenser, omni | not found | 144 dB [R] | 6 mV/Pa [R] | not found | 11 |
| DPA 4288 | Condenser, directional | not found | "very high" [R] | not found | not found | 12 |
| Countryman E6 (standard gain) | Condenser, directional | 24 dB(A) [SS] | 125 dB [SS] | 6.0 mV/Pa [SS] | 30 Hz-15 kHz [SS] | 7 |
| Shure TH53 TwinPlex | Condenser, omni | 24.5 dB(A) [SS] | 142 dB [SS] | 5.62 mV/Pa (-45 dBV) [SS] | 20 Hz-20 kHz [SS] | 8 |
| Sennheiser ME 3 | Pre-polarized, cardioid | not published [R] | 150 dB [R] | 1.6 mV/Pa [R] | 50-18,000 Hz [R] | 2 |
| AKG HSC 171 | Condenser, cardioid | 22 dB(A) [R, repo] | 126 dB | 25 mV/Pa | 20-20,000 Hz | data/all.json |
| Sennheiser HME 27 | Condenser, cardioid | not published | 150 dB | 16 mV/Pa | 40-20,000 Hz | data/all.json |
| AT BPHS2C | Back-electret, cardioid | SNR 60 dB at 1 Pa (so about 34 dB(A) ENL, inferred as 94 minus SNR) | 140 dB | 5.62 mV/Pa | 60-15,000 Hz | data/all.json |

- Countryman E6 noise varies by gain variant. The low-gain version is 39 dB(A) [SS, 7].
- Not covered: Sennheiser HSP headsets. DPA 4066/4288 noise and response figures did not load. DPA 4088 max SPL differs between the classic and CORE+ generations [SS].
- Inferred: price gaps in this category come mostly from the headphone side and build. The capsule noise figures are within a few dB of each other.
- AKG HSD dynamics list 15 dB(A) in the repo data. That is lower than any condenser, so treat it as a spec-sheet value of uncertain method.

## 3. Spec comparison and verdict

| Mic | Element | Self-noise | Sensitivity | Max SPL | Response |
|---|---|---|---|---|---|
| Samson Q2U | Dynamic, cardioid | not published [R] | -54 dBV/Pa, about 2 mV/Pa [R] | 148 dB [R] | 50 Hz-15 kHz [R] |
| AT2020 | Condenser (16 mm unverified) | 20 dB(A) [R, 14] | -37 dBV/Pa, 14.1 mV/Pa [R, 14] | 144 dB [SS, 9] | 20 Hz-20 kHz [SS] |
| AKG HSC 171 | Condenser, cardioid | 22 dB(A) | 25 mV/Pa | 126 dB | 20 Hz-20 kHz |
| Sennheiser HME 27 | Condenser, cardioid | not published | 16 mV/Pa | 150 dB | 40 Hz-20 kHz |
| AT BPHS2C | Back-electret, cardioid | SNR 60 dB | 5.62 mV/Pa | 140 dB | 60 Hz-15 kHz |
| DPA 4088 | Condenser, cardioid | 26 dB(A) [SS] | 6 mV/Pa [SS] | 144 dB [SS] | not found |

(The three headsets were chosen because they publish the most complete figures in `data/all.json`; I did not rank them by sound.)

**Where a headset matches (inferred).** Bandwidth (20 Hz-20 kHz on several), self-noise within 2-6 dB of the AT2020, and room-to-voice ratio. Moving the capsule from 30 cm to 2.5 cm adds about 21 dB (20 log 12) of voice level at the capsule. That outweighs the noise gap and cuts room sound by a similar amount.

**Where it falls short (inferred).** Breath and plosive exposure, boom and cable thumps, tone shifts when the boom moves, bass tilt on directional capsules.

**What matters for TTS (inferred).** Consistent distance and tone across hours, low noise, and no room. A fixed boom delivers these. Breath and plosives can be reduced or clips excluded in post. Inconsistent tone cannot be fixed.

**Practice evidence.** I found no source documenting headset mics for TTS datasets or audiobooks. Search summaries [SS, 15][SS, 16] show mainstream audiobook guidance recommends a cardioid desk mic, and one narrator says headset mics pick up lots of breath. That is opinion, not measurement. I did not read those pages in full.

## 4. Practical tips

- **Placement.** Confirmed [SS, 6]: element at the mouth corner, about 1/4 in from the face, not aimed at the lips. Inferred: 2-3 cm for directional capsules. Mark the boom (tape or a photo) so sessions match.
- **Windscreen.** Inferred: always fit foam; it matters most on cardioids at 2-3 cm. Confirmed [SS, 6]: directional mics are more prone to wind and handling noise.
- **Gain.** Inferred: peaks about -12 dBFS. Capsule overload is unlikely (126-150 dB SPL max), so the preamp clips first. Prefer XLR into an interface over a low-gain 3.5 mm input.
- **High-pass filter.** Inferred: 60-80 Hz, 12 dB/oct, for boom thumps and proximity bass. Don't filter harder for TTS data.
- **Cable.** Inferred: clip it to clothing so it doesn't pull the boom.

## Sources

[R] = read directly. [SS] = search summary only.

1. DPA 4088 page [R]: https://www.dpamicrophones.com/microphones/headset-and-earset/4088/
2. Sennheiser ME 3 product specification [R, via PDF]: https://link.sennheiser.com/dam-migration/41606
3. Sennheiser HMDC 26 manual, BMD 424 [SS]: https://manualshive.com/en/manual/sennheiser/hmdc-26/1240656?page=2
4. Shure, microphone basics [SS]: https://www.shure.com/en-US/insights/microphone-basics-transducers-polar-patterns-frequency-response
5. Sweetwater, proximity effect [SS]: https://www.sweetwater.com/insync/proximity-effect/
6. Countryman E6 placement [SS]: https://countryman.com/faq/ and https://www.fullcompass.com/common/files/15593-QuickFitGuide.pdf
7. Countryman E6 data [SS]: https://www.fullcompass.com/common/files/2626-E6DataSheet.pdf and https://www.bhphotovideo.com/c/product/510842-REG/Countryman_E6DW5L2SE_E6_Unidirectional_EarSet_Microphone.html
8. Shure TH53 operations guide [SS; fetch returned 403]: https://fullcompass.com/common/files/38833-TH53OperationsGuide.pdf
9. AT2020 datasheet [SS; fetch returned 403]: https://c3.zzounds.com/media/0342_2400_00_at2020-8115e571152f69647ec58bc5b63d6978.pdf
10. DPA 4088 datasheet via Thomann [SS]: https://images.static-thomann.de/pics/atg/atgdata/document/specs/232185.pdf
11. DPA 4066 page [R]: https://www.dpamicrophones.com/microphones/headset-and-earset/4066/
12. DPA 4288 page [R]: https://www.dpamicrophones.com/microphones/headset-and-earset/4288/
13. Samson Q2U page [R]: https://www.samsontech.com/samson/products/microphones/usb-microphones/q2u/
14. SoundGuys AT2020 review [R]: https://www.soundguys.com/audio-technica-at2020-review-75904/
15. ACX, gearing up for audiobook production [SS]: https://www.acx.com/mp/blog/gearing-up-for-audiobook-production-part-2
16. Sound On Sound, recording an audiobook [SS]: https://www.soundonsound.com/techniques/session-notes-recording-audiobook
