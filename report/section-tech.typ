// Section: capsule technology, performance ceiling, desk-mic comparison. Detail and sources: docs/analysis-technology.md
#let tech-section(incat, short, np) = [
= Technology: what fits on a boom, and how good can it get?

Full detail and sources: `docs/analysis-technology.md`. *[SS]* = the figure was seen only in a search-result summary, not read from the datasheet; check it before relying on it. *[I]* = inferred.

== What capsules head-worn mics use

#let dyn = incat.filter(m => m.element == "Dynamic")
#let con = incat.filter(m => m.element != "Dynamic")
#let rng(ms, f) = {
  let v = ms.map(f).filter(x => x != none)
  if v.len() == 0 { np } else { [#calc.round(calc.min(..v), digits: 2)–#calc.round(calc.max(..v), digits: 2)] }
}
#table(
  columns: (5.5cm, 1fr, auto, auto, auto), stroke: none, inset: (x: 4pt, y: 3pt),
  fill: (x, y) => if y > 0 and calc.even(y) { luma(246) },
  table.hline(stroke: 0.6pt),
  table.header(..([Family], [Typical use, strengths and weaknesses], [Models here], [Sens. mV/Pa], [Top end (Hz)]).map(c => text(weight: "bold", size: 8pt, c))),
  table.hline(stroke: 0.4pt),
  [*Miniature dynamic*, often noise-compensating (Sennheiser BMD, AKG HSD, Shure BRH)], [Classic sports commentary. Needs no power, takes huge SPL, rejects crowd noise. *But* low output (needs about 55–60 dB of clean gain) and most roll off by 12–18 kHz.], [#dyn.len()], rng(dyn, m => m.sens_mv_pa), rng(dyn, m => m.fr_high),
  [*Small back-electret / pre-polarised condenser* (about 6 mm; A-T StreamSet and BPHS2C, Sennheiser BKE in HME, Beyerdynamic DT 297/797, AKG HSC)], [Studio and creator use. Extended top end (often 20 kHz), high output. *But* needs phantom power or bias, and catches more breath and room sound.], [#con.len()], rng(con, m => m.sens_mv_pa), rng(con, m => m.fr_high),
  table.hline(stroke: 0.6pt),
)

- *Pattern at 2–3 cm.* Directional capsules gain bass as they get closer (proximity effect, up to about 16 dB below 100 Hz), so headset capsules are tuned for that distance. DPA designs the 4088 for flat bass at 2–3 cm. Omni capsules (e.g. Rode NTH-100M) have no proximity effect but pick up more of the room. *[I]*
- *The physical limits of the form factor.* A capsule of about 6 mm has roughly one-sixth the diaphragm area of a 16 mm desk condenser, which means more self-noise. The boom also carries jaw, cable and headband movement to the capsule as low-frequency thumps. A shock mount, a snug fit and a clipped cable reduce them. *[I]*

== The ceiling: best published head-worn figures

#table(
  columns: (auto, auto, auto, auto, auto, auto), stroke: none, inset: (x: 4pt, y: 3pt),
  fill: (x, y) => if y > 0 and calc.even(y) { luma(246) },
  table.hline(stroke: 0.6pt),
  table.header(..([Mic], [Type], [Self-noise], [Sensitivity], [Max SPL], [Response]).map(c => text(weight: "bold", size: 8pt, c))),
  table.hline(stroke: 0.4pt),
  [AKG HSC 171/271 (broadcast headset)], [Condenser, cardioid], [22 dB(A)], [25 mV/Pa], [126 dB], [20 Hz–20 kHz],
  [Shure TH53 TwinPlex (headset mic only)], [Condenser, omni], [24.5 dB(A) \[SS\]], [5.6 mV/Pa \[SS\]], [142 dB \[SS\]], [20 Hz–20 kHz \[SS\]],
  [Countryman E6, standard gain (mic only)], [Condenser, directional], [24 dB(A) \[SS\]], [6.0 mV/Pa \[SS\]], [125 dB \[SS\]], [30 Hz–15 kHz \[SS\]],
  [DPA 4088 (mic only)], [Condenser, cardioid], [26 dB(A) \[SS\]], [6 mV/Pa \[SS\]], [144 dB \[SS\]], [n/p],
  [Sennheiser HME 27 (broadcast headset)], [Condenser, cardioid], [n/p], [16 mV/Pa], [150 dB], [40 Hz–20 kHz],
  [A-T BPHS2C (broadcast headset)], [Back-electret, cardioid], [≈34 dB(A) (SNR 60 dB) *[I]*], [5.6 mV/Pa], [140 dB], [60 Hz–15 kHz],
  table.hline(stroke: 0.6pt),
)
Most broadcast headsets publish no self-noise figure. AKG's HSD dynamics list 15 dB(A), lower than any condenser here, so the measurement method is unclear. The capsules at the top end are within a few dB of each other, so price differences in this category come mostly from the headphone side and build quality. *[I]*

== Can a headset match a desk mic (Samson Q2U, AT2020)?

#table(
  columns: (auto, auto, auto, auto, auto, auto), stroke: none, inset: (x: 4pt, y: 3pt),
  fill: (x, y) => if y > 0 and calc.even(y) { luma(246) },
  table.hline(stroke: 0.6pt),
  table.header(..([Mic], [Element], [Self-noise], [Sensitivity], [Max SPL], [Response]).map(c => text(weight: "bold", size: 8pt, c))),
  table.hline(stroke: 0.4pt),
  [*Samson Q2U* (desk)], [Dynamic, cardioid], [n/p], [≈2 mV/Pa (−54 dBV)], [148 dB], [50 Hz–15 kHz],
  [*Audio-Technica AT2020* (desk)], [Condenser, cardioid], [20 dB(A)], [14.1 mV/Pa (−37 dBV)], [144 dB \[SS\]], [20 Hz–20 kHz \[SS\]],
  [AKG HSC 171], [Condenser, cardioid], [22 dB(A)], [25 mV/Pa], [126 dB], [20 Hz–20 kHz],
  [Sennheiser HME 27], [Condenser, cardioid], [n/p], [16 mV/Pa], [150 dB], [40 Hz–20 kHz],
  [A-T ATH-M20xSTS / M50xSTS], [Back-electret, cardioid], [n/p], [≈6 mV/Pa (−44.5 dB)], [n/p], [50 Hz–20 kHz],
  table.hline(stroke: 0.6pt),
)

#block(fill: rgb("#e8f1fb"), inset: 8pt, radius: 3pt, width: 100%)[
  *Verdict [I]:* on paper, yes, at least for the Q2U. The best condenser broadcast headsets match the AT2020's bandwidth and come within about 2–6 dB of its self-noise. The capsule's position decides it: at 2.5 cm instead of 30 cm, the voice arrives about *21 dB louder* (20·log₁₀ 12) while the room stays the same. That outweighs the noise gap and gives *less* room sound than a desk mic in an untreated room. A headset also keeps the mic-to-mouth distance constant while you move, which a desk mic can't.

  *Where it falls short:* breath and plosives (the capsule sits in the airflow), boom and cable thumps, tone shifts if the boom moves between sessions, and bass tilt on directional capsules. Mainstream audiobook guidance still recommends a cardioid desk mic, and *no documented use of headset mics for TTS datasets was found*.

  *For TTS and ASR datasets,* consistent tone across hours and low room sound matter most, and a fixed boom delivers both. Breath can be reduced or bad clips excluded later. Inconsistent tone can't be fixed afterwards.
]

== Getting the best from a boom

- Put the capsule at the corner of the mouth, about 6 mm (¼ in) off the face, not straight in front of the lips. Mark the boom position with tape or a photo so sessions match.
- Always fit the foam windscreen.
- Set peaks around −12 dBFS. The capsules handle 126–150 dB SPL, so the preamp clips first.
- High-pass at 60–80 Hz to remove boom thumps and proximity bass. Don't filter harder for TTS data.
- Clip the cable to clothing so it doesn't pull the boom.
]
