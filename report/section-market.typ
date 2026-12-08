// Section: market, naming, who is still launching. Detail and sources: docs/analysis-market.md
#import "style.typ": *
#let market-section(models, short, np) = [
= Market: growth, naming and who is still launching

Full detail and sources: `docs/analysis-market.md`. Every growth figure is a market-research vendor's estimate, and most of those reports are paywalled, so only their published summaries were seen. Treat the figures as direction, not size.

== Growth by segment

#table(
  columns: (auto, auto, auto, 1fr), stroke: none, inset: (x: 4pt, y: 3pt),
  fill: (x, y) => if y > 0 and calc.even(y) { luma(246) },
  table.hline(stroke: 0.6pt),
  table.header(..([Segment], [Size], [CAGR], [Publisher / note]).map(c => text(weight: "bold", size: 8pt, c))),
  table.hline(stroke: 0.4pt),
  [Live streaming], [+US\$25.9 bn to 2030], [17.9%], [Technavio, 2025–2030],
  [Remote production (REMI)], [US\$13.0 bn (2025)], [≈21.9%], [Mordor Intelligence, to 2031. Its comms hardware is mostly intercom headsets],
  [Gaming headsets], [US\$2.8 bn (2025)], [9.5%], [Mordor Intelligence, to 2031 (wireless 12.6%)],
  [Podcast production tech], [US\$2.8 bn (2025)], [7.0%], [Grand View Research, 2026–2033. Headphone sub-segment 3.9%],
  [Podcast microphones], [US\$0.5–2.8 bn (2025)], [7–15%], [Three vendors, widely varying bases],
  [Broadcast headsets], [US\$0.13–1.2 bn (2025)], [5.8–7.5%], [Marketintelo, SkyQuest, MRI. Scope likely includes intercom headsets],
  [Professional headsets], [US\$1.9 bn (2025)], [5.7%], [Mordor Intelligence, 2026–2031],
  table.hline(stroke: 0.6pt),
)
Live streaming and creators are growing fastest. Sports commentary is mature, and its growth is in remote production, which buys intercom headsets rather than mic-grade ones. No figures exist for esports casting or for head-worn broadcast mics on their own.

== What the category is called (search guide)

#table(
  columns: (auto, 1fr), stroke: none, inset: (x: 4pt, y: 3pt),
  fill: (x, y) => if y > 0 and calc.even(y) { luma(246) },
  table.hline(stroke: 0.6pt),
  table.header(text(weight: "bold", size: 8pt)[Term], text(weight: "bold", size: 8pt)[Who uses it]),
  table.hline(stroke: 0.4pt),
  [Broadcast headset], [Pro AV: Sennheiser HMD/HME, A-T BPHS, Shure BRH50M, AKG, Beyerdynamic DT 2x7/797],
  [Commentary / commentator headset], [Sennheiser HMDC 27, retailers' category name],
  [Streaming headset / "StreamSet"], [Audio-Technica ATH-M20xSTS / M50xSTS family (creator market)],
  [Over-ear headset with broadcast mic], [Rode NTH-100M],
  [Pro gaming headset], [Beyerdynamic MMX 300 PRO, Sony INZONE. Only a few publish mic specs],
  [Intercom headset], [Clear-Com, RTS/Telex, Riedel, Pliant. *Usually narrowband* (e.g. Telex PH-88R 150 Hz–4 kHz): a different product],
  [Podcast / creator / OB headset], [Search terms only; no manufacturer names a product this way],
  table.hline(stroke: 0.6pt),
)

== Introductions by year (from the data)

#let yrs = models.filter(m => m.intro_year != none).map(m => m.intro_year).dedup().sorted()
#let maxn = calc.max(..yrs.map(y => models.filter(m => m.intro_year == y).len()))
#grid(columns: (auto, 1fr), row-gutter: 3pt, column-gutter: 6pt,
  ..yrs.map(y => {
    let ms = models.filter(m => m.intro_year == y)
    (text(8.5pt, str(y)),
     [#box(width: ms.len() / maxn * 3.5cm, height: 7pt, fill: rgb("#1a5fb4"), radius: 1pt) #h(4pt) #text(7.5pt, ms.map(m => short(m)).join(", "))])
  }).flatten()
)
#text(8pt)[#models.filter(m => m.intro_year == none).len() models have no known introduction year. Several years are inferred; see the by-manufacturer tables.]

== Who is still launching

- *Active:* Audio-Technica, the only maker with launches in 2026 (ATH-M20xSTS in August, ATH-M50xSTS-WL in October). Its StreamSet range now covers US\$99–299 across wired, USB and wireless. Rode launched the NTH-100M (2023) and Beyerdynamic the MMX 300 PRO (2024, gaming-marketed).
- *Static or ending:* Sennheiser's 26-II series is end-of-life and its 27 series dates from 2016. Shure's BRH line dates from 2012–2015, and the BRH50M is no longer available at B&H. AKG's HSC/HSD date from 2005.
- *Not mic-grade:* the 2025–2026 launches from RTS (HRF), Pliant and Riedel (OnAir) are intercom headsets.
- *Outlook [I]:* new models come from the creator and streaming side, priced for consumers and increasingly USB or wireless. The classic XLR commentary lines are a shrinking base, so long-term parts and support are the risk.
]
