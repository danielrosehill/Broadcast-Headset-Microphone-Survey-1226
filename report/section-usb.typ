// Section: USB vs XLR vs 3.5 mm. Detail and sources: docs/analysis-usb-vs-xlr.md
#let usb-section(incat, short, np) = [
= USB, XLR or 3.5 mm: can you get flat audio without an interface?

Full detail and sources: `docs/analysis-usb-vs-xlr.md`. *[I]* marks a claim that is inferred, not confirmed by a source.

#block(fill: rgb("#e8f1fb"), inset: 8pt, radius: 3pt, width: 100%)[
  - *Unprocessed USB is possible, but the operating system is usually the problem, not the headset.* No on-board DSP is documented for Audio-Technica's USB StreamSets (absence inferred: the manual wasn't read in full). On Android, record with the `UNPROCESSED` audio source (no AGC, high-pass or echo cancellation; if a phone doesn't support it, it quietly falls back to `DEFAULT`) or `VOICE_RECOGNITION` (noise suppression off). Never use `VOICE_COMMUNICATION`, the call path with AGC and echo cancellation. On Windows, request raw mode or turn off "audio enhancements" for the device. Vendor layers (MaxxAudio and the like) can switch processing back on.
  - *Bit depth isn't the bottleneck; the analogue front end is.* 16-bit already gives about 96 dB of dynamic range, beyond what a headset capsule delivers. A hot electret (A-T StreamSets, about 6 mV/Pa) suits a built-in USB converter. A low-output dynamic (Sennheiser HMD, 0.4 mV/Pa) needs about 55–60 dB of clean gain. That favours XLR into a good interface, or an inline booster such as the Cloudlifter CL-1 (about +25 dB, runs on phantom power, dynamic mics only).
  - *No head-worn unit offers both USB and XLR.* Audio-Technica sells the analogue (XLR) and USB StreamSets as separate products.
]

== 3.5 mm headsets on USB adapters (OEM vs generic)

A 3.5 mm TRRS headset depends on whatever converter it's plugged into. The pinout must be CTIA (Android's standard; the older OMTP swaps mic and ground). The host supplies the electret's bias, 1.8–2.9 V under Android's jack spec. Typical USB-C dongles quote 48 kHz/16-bit mic input. *No independent measurements of the mic input of the Apple, Google or no-brand dongles were found*, and reports that cheap dongles cap mic bandwidth at 8–16 kHz couldn't be confirmed for any named model. In practice: use the adapter that comes with the headset (A-T publishes 16/24-bit and 48/96 kHz input for the ATH-M20xSTS's adapters) or a class-compliant USB interface. Check any dongle with a frequency sweep before trusting it for dataset recording. *[I]*

== Who needs phantom power?

Generated from the data. "Bias" means plug-in power from a TRRS jack or adapter; a plain XLR interface doesn't supply it. Phones don't supply 48 V, so an XLR condenser headset on a phone needs a battery phantom box or a bus-powered USB-C interface.

#let groups = (
  ("Phantom", "48 V phantom (interface, mixer or battery box)"),
  ("Phantom (via XLR adapter)", "Phantom via the MicroDot-to-XLR adapter [I]"),
  ("Bias (P48 variant)", "Bias; 48 V only on the P48 variant"),
  ("Bias", "Bias / plug-in power (TRRS jack or adapter)"),
  ("No", "Nothing (dynamic capsule, or USB bus power)"),
  ("No (P48 powers ANC)", "Nothing for the mic (P48 powers the noise-cancelling)"),
  ("n/p", "Not published"),
)
#table(
  columns: (auto, 1fr), stroke: none, inset: (x: 4pt, y: 4pt),
  fill: (x, y) => if y > 0 and calc.even(y) { luma(246) },
  table.hline(stroke: 0.6pt),
  table.header(text(weight: "bold", size: 8pt)[Needs], text(weight: "bold", size: 8pt)[Models]),
  table.hline(stroke: 0.4pt),
  ..groups.map(g => {
    let ms = incat.filter(m => m.power == g.at(0))
    if ms.len() == 0 { () } else { (text(9pt, g.at(1)), text(9pt, ms.map(m => short(m)).join(", "))) }
  }).flatten(),
  table.hline(stroke: 0.6pt),
)

== Verdict for phone-and-laptop recording

- *Simplest:* the ATH-M50xSTS-USB, the only native-USB model here with a published mic spec. Record 48 kHz WAV using `UNPROCESSED`, with Windows enhancements off. *[I]*
- *Best quality:* an XLR headset into the interface you already own. Condensers: Sennheiser HME 27, Beyerdynamic DT 297/797 PV, A-T BPHS2C. Or a dynamic such as the Sennheiser HMD, with a booster. *[I]*
- Whatever the route, check the chain with a test tone at two levels before recording hours of data.
]
