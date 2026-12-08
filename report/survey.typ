// Broadcast Headset Microphone Survey: PDF report.
// Data: ../data/all.json, ../data/raw-flat.json (scripts/build_data.py), ../data/manufacturers.json,
// ../data/rejected.json. Built by .github/workflows/build-pdf.yml; never compiled on the author's laptop.
// Hand-written narrative lives in: the bottom line + band notes below, data/manufacturers.json,
// and the section-*.typ files. refresh-report must re-read them whenever the data changes.

#import "style.typ": *
#import "section-usb.typ": usb-section
#import "section-tech.typ": tech-section
#import "section-market.typ": market-section
#import "section-overview.typ": glance, rubric, scorecard, dots, mark, conn-group

#let data = json("../data/all.json")
#let models = data.models
#let checked = data.checked
#let refs = data.references
#let mfr = json("../data/manufacturers.json")
#let rejected = json("../data/rejected.json").rejected
#let raw = json("../data/raw-flat.json")
#let repo = "https://github.com/danielrosehill/Broadcast-Headset-Microphone-Survey-1226"

#show: house.with(series: "Broadcast Headset Microphone Survey", date: checked)

// ---------- helpers ----------
#let np = text(fill: mute)[n/p]
#let show-val(x) = if x == none { np } else { [#x] }
#let num(x, digits: 2) = if x == none { np } else {
  let r = calc.round(x, digits: digits)
  if r == calc.round(r) { str(int(r)) } else { str(r) }
}
#let money(p) = if p == none { np } else { [#str(p.amount) #p.currency#if p.at("launch_price", default: false) [†]] }
#let usd(x) = if x == none { np } else { "$" + str(calc.round(x)) }
#let khz(hz) = if hz >= 1000 { str(calc.round(hz / 1000, digits: 1)) + "k" } else { str(hz) }
#let fr-text(m) = if m.fr_low == none { np } else { [#khz(m.fr_low)–#khz(m.fr_high)] }
#let short(m) = m.model.split(" (").at(0)
#let incat = models.filter(m => m.in_category)
#let outcat = models.filter(m => not m.in_category)
#let by-hi(ms) = ms.sorted(key: m => if m.fr_high == none { 0 } else { -m.fr_high })
#let find(name) = models.find(m => m.model.starts-with(name))

// Frequency-response bar, log scale 20 Hz – 20 kHz.
#let bar-w = 2.6cm
#let lpos(f) = {
  let f = calc.max(20, calc.min(20000, f))
  (calc.log(f, base: 10) - calc.log(20, base: 10)) / 3 * bar-w
}
#let fr-bar(m) = if m.fr_low == none { np } else {
  box(width: bar-w, height: 6pt, fill: hair)[
    #place(dx: lpos(m.fr_low), box(width: lpos(m.fr_high) - lpos(m.fr_low), height: 6pt,
      fill: if m.fr_high >= 18000 { accent } else if m.fr_high >= 15000 { rgb("#7fb8b5") } else { rgb("#c9a227") }))
    #place(dx: lpos(7000), box(width: 0.7pt, height: 6pt, fill: ink))
  ]
}

// ======================= PAGE 1: BRIEF =======================
#text(font: monos, size: 21pt, weight: "bold", fill: main)[Broadcast Headset \ Microphone Survey]
#v(-6pt)
#grid(columns: (1fr, 38mm), line(length: 100%, stroke: 3pt + main), line(length: 100%, stroke: 3pt + accent))
#v(2pt)
#text(size: 13.5pt, weight: "semibold")[Which head-worn mic gets closest to a desk microphone, and what does it cost?]
#v(2pt)
#text(size: 9pt, fill: mute)[#models.len() headsets surveyed, #incat.len() in category · data checked #checked · every spec cited in #link(repo)[the repository]]

#callout(label: "Bottom line", hot: false)[
  #set text(size: 10.5pt)
  #bullet[*Best value overall: the Audio-Technica ATH-M20xSTS (US\$99).* It matches a Samson Q2U on paper (condenser, 50 Hz–20 kHz) and plugs into a phone or laptop via its bundled USB adapters.]
  #bullet[*Cheapest at AT2020 level: AKG HSC 271 / 171 (about US\$270–280).* 20 Hz–20 kHz, 25 mV/Pa, 22 dB(A) self-noise. XLR only, needs 48 V phantom power, and the cable is often sold separately.]
  #bullet[*Above about US\$300 you pay for build, isolation and broadcast connectors, not a better mic spec.* Only the Sennheiser HME 27 (US\$599) adds a third AT2020-level option.]
  #bullet[*Flat, unprocessed audio over USB is possible*, but the operating system usually decides it. On Android record with `UNPROCESSED`; on Windows turn enhancements off. Native USB exists only in Audio-Technica's StreamSets.]
  #bullet[*New launches come from the creator side.* Audio-Technica is the only maker with 2026 models. The classic XLR commentary lines (Sennheiser, Shure, AKG) date from 2005–2018.]
]

#v(2pt)
#mono("IN THIS REPORT", size: 8pt, fill: accent, weight: "bold")
#v(-4pt)
#table(columns: (34mm, 1fr), align: horizon, inset: (x: 0pt, y: 5pt),
  stroke: (x, y) => (bottom: 0.5pt + hair),
  tag("1 · Overview"), [Grades, desk-mic parity and the price/quality chart],
  tag("2 · By price"), [The best headset in each price band, and what the alternatives trade off],
  tag("3 · Makers"), [What each manufacturer sells and how active it is],
  tag("4 · Scorecard"), [Every graded headset on one page, and how the grades work],
  tag("5 · Connect"), [USB, XLR or 3.5 mm; phantom power; avoiding processing],
  tag("6 · Technology"), [What fits on a boom, and whether it can match a desk mic],
  tag("7 · Market"), [Growth, naming, who is still launching],
  tag("Appendix", fill: accent), [Spec tables, dates, raw data for every model, rejected candidates, sources],
)
#v(1fr)
#text(size: 8pt, fill: mute)[*Point-in-time caveat.* Prices, availability and lineups are a snapshot from #checked and date quickly. Prices are the manufacturer's US list price or one dated US street listing. `n/p` = not published: nothing is guessed. Grades rank *published specifications*, which manufacturers measure differently; they are not listening tests.]

// ======================= 1. OVERVIEW =======================
= Overview: quality, price and value

The survey graded every headset that publishes a frequency response, using only its spec sheet. The same rubric scores two reference desk microphones, so "parity" means a headset scores at least as well on paper. The chart then asks the buyer's question: *how much mic do you get for the money?*

#glance(models, refs, short, np)

// ======================= 2. PRICE BANDS =======================
= The best headset at each price point

Within each band, the pick is the headset with the most quality points, with ties going to the cheaper one. Only headsets with a US price and a published response are ranked, so intercom makers that sell only through dealers don't appear here (see Makers).

#let band-notes = (
  "Under $200": [The M20xSTS wins on spec and price, and is the only one here with USB adapters in the box. Senal's SMH-1010CH (XLR) and SMH-1020CH2 (3.5 mm) are dynamic alternatives that also match the Q2U on paper. Rode's NTH-100M is the only omni. Shure's BRH31M is a rugged single-ear dynamic that stops at 15 kHz.],
  "$200–299": [The strongest band. AKG's HSC 271 and HSC 171 reach AT2020 level, but need an XLR interface with phantom power. If you need native USB, the ATH-M50xSTS-USB (\$229) has the same mic spec as the M20xSTS plus a built-in 24-bit/96 kHz converter.],
  "$300–399": [Nothing here beats the cheaper bands on mic spec. Sennheiser's HMD 300 is a solid dynamic. Audio-Technica's BPHS2 and BPHS2S are hypercardioid dynamics that stop at 14 kHz: excellent rejection, less air.],
  "$400–499": [Sennheiser's HME 26-II condenser is end-of-life, so buy it only at a discount. Audio-Technica's BPHS2C condenser stops at 15 kHz. Pliant's PHS-SB210 is an intercom headset with a 20 kHz dynamic mic.],
  "$500 and up": [The Sennheiser HME 27 is the third AT2020-level headset. Beyerdynamic's DT 297/797 PV condensers come close. Here the extra money buys isolation, comfort, serviceable parts and broadcast-standard cables.],
)
#for b in data.bands {
  let ms = incat.filter(m => m.price_band == b and m.quality_points != none).sorted(key: m => (-m.quality_points, m.price_usd))
  if ms.len() > 0 {
    let best = ms.first()
    block(breakable: false, above: 1.3em)[
      #grid(columns: (auto, 1fr), column-gutter: 8pt, tag(b), align(horizon, line(length: 100%, stroke: 0.5pt + hair)))
      #v(2pt)
      #grid(columns: (1fr, auto), column-gutter: 10pt,
        [#text(size: 13pt, weight: "semibold", fill: main, short(best)) #h(4pt) #text(size: 11pt, weight: "semibold", fill: accent, usd(best.price_usd)) \
         #text(size: 9pt, fill: mute)[#best.element · #lower(best.pattern) · #fr-text(best) Hz · #best.connector#if best.parity.len() > 0 [ · parity: #best.parity.join(", ")]]],
        align(right + horizon, dots(best.quality_grade)))
      #v(-2pt)
      #band-notes.at(b, default: [])
      #v(-2pt)
      #table(columns: (1fr, auto, auto, auto, auto), inset: (x: 3pt, y: 2.4pt), fill: zebra,
        th[Also in this band][Quality][Price][Connector][Response (Hz)],
        ..ms.slice(1).map(m => (short(m), dots(m.quality_grade), usd(m.price_usd), m.connector, fr-text(m))).flatten())
    ]
  }
}

// ======================= 3. MANUFACTURERS =======================
= Manufacturers at a glance

Narrative written #mfr.written from the data. Model lists are generated, so new models show up here automatically.

#for g in mfr.groups {
  let ms = incat.filter(m => g.match.contains(m.manufacturer)).sorted(key: m => if m.quality_points == none { 0 } else { -m.quality_points })
  block(breakable: false, above: 1.2em, width: 100%, stroke: (left: 3pt + main), inset: (left: 11pt, y: 4pt))[
    #grid(columns: (1fr, auto), text(size: 12.5pt, weight: "semibold", fill: main, g.name), tag(g.status, fill: accent))
    #v(-2pt)
    #md(g.summary)
    #if ms.len() > 0 {
      v(-2pt)
      text(size: 8.5pt, fill: mute)[#ms.map(m => short(m) + " (" + (if m.quality_grade == none { "–" } else { str(m.quality_grade) + "/5" }) + (if m.price_usd == none { "" } else { ", " + usd(m.price_usd) }) + (if m.intro_year == none { "" } else { ", " + str(m.intro_year) }) + ")").join(" · ")]
    }
  ]
}

// ======================= 4. SCORECARD =======================
= Scorecard and grading method

Every in-category headset, sorted by quality points and then price. The marker shows the connection type, using the same shapes as the chart.

#scorecard(models, short, np)

== How the grades are computed
#rubric(refs)

// ======================= 5–7. ANALYSIS =======================
#usb-section(incat, short, np)
#tech-section(incat, short, np)
#market-section(models, short, np)

// ======================= APPENDIX (landscape) =======================
#set page(flipped: true)
#counter(heading).update(0)
#set heading(numbering: "A.")

= Microphone specification tables

Sorted by upper frequency limit. Sensitivity is converted to mV/Pa. The bar shows the response on a log scale from 20 Hz to 20 kHz: teal reaches at least 18 kHz, light teal at least 15 kHz, ochre below that. The tick marks 7 kHz, the limit of HD-voice telephony.

#let mic-table(ms) = table(
  columns: (auto, auto, auto, auto, bar-w + 8pt, auto, auto, auto, auto),
  fill: zebra, inset: (x: 4pt, y: 3pt), align: (left, left, left, left, left, right, right, left, left),
  table.hline(stroke: 0.6pt + ink),
  th[Model][Element][Pattern][Response (Hz)][#box(width: bar-w)[20 Hz #h(1fr) 20 kHz]][Sens. mV/Pa][Max SPL dB][Power][Connector],
  table.hline(stroke: 0.4pt + hair),
  ..ms.map(m => (
    [*#short(m)*], m.element, m.pattern, fr-text(m), fr-bar(m),
    num(m.sens_mv_pa), num(m.max_spl_db, digits: 0), m.power, m.connector,
  )).flatten(),
  table.hline(stroke: 0.6pt + ink),
)

== Dynamic elements
#mic-table(by-hi(incat.filter(m => m.element == "Dynamic")))

== Condenser elements
#mic-table(by-hi(incat.filter(m => m.element != "Dynamic")))

= Form factor, connectivity and price

Sorted by price. RRP is the manufacturer's list price; "street" is one dated listing.

#let price-key(m) = if m.price_usd != none { m.price_usd } else { 99999 }
#table(
  columns: (auto, auto, auto, auto, auto, auto, auto, auto, auto, auto),
  fill: zebra, inset: (x: 4pt, y: 3pt),
  table.hline(stroke: 0.6pt + ink),
  th[Model][Introduced][Ears][Fit][Connector][USB ADC][Boom (mm)][Boom extends][RRP][Street (date)],
  table.hline(stroke: 0.4pt + hair),
  ..incat.sorted(key: price-key).map(m => (
    [*#short(m)*],
    if m.intro_year == none { np } else { [#m.intro_year#if m.intro_confidence == "inferred" [\*]] },
    m.ears, m.fit, m.connector,
    if m.usb_adc == "" { [—] } else { text(7.5pt, m.usb_adc) },
    show-val(m.boom_mm),
    if m.boom_extends == none { np } else if m.boom_extends { [yes] } else { [no] },
    money(m.rrp),
    if m.street == none { np } else { [#money(m.street) #text(7pt, fill: mute)[#m.street.date]] },
  )).flatten(),
  table.hline(stroke: 0.6pt + ink),
)
#text(8pt, fill: mute)[\* Introduction year inferred (e.g. first retailer listing). † Launch-year list price; no current list price is published.]

= Introduction dates by manufacturer

#for mf in incat.map(m => m.manufacturer).dedup().sorted() [
  == #mf
  #table(
    columns: (1.4fr, auto, 2fr, auto, auto, auto, auto),
    fill: zebra, inset: (x: 4pt, y: 3pt),
    table.hline(stroke: 0.6pt + ink),
    th[Model][Introduced][Date basis][Discontinued][Element / pattern][Response][RRP],
    table.hline(stroke: 0.4pt + hair),
    ..incat.filter(m => m.manufacturer == mf)
      .sorted(key: m => if m.intro_year == none { 9999 } else { m.intro_year })
      .map(m => (
        [*#short(m)*], show-val(m.intro_year),
        text(7.5pt, if m.intro_basis == none { np } else { m.intro_basis + if m.intro_confidence != none { " (" + m.intro_confidence + ")" } else { "" } }),
        if m.discontinued == none { np } else if m.discontinued { [yes] } else { [no] },
        [#m.element, #lower(m.pattern)], fr-text(m), money(m.rrp),
      )).flatten(),
    table.hline(stroke: 0.6pt + ink),
  )
]

= Raw data: every field collected

Every field of every model file, exactly as the research recorded it (`data/headsets/*.json`), before any normalising. Sources follow each record.

#set text(size: 7.2pt)
#columns(3, gutter: 10pt)[
  #for r in raw {
    block(breakable: true, above: 9pt, below: 3pt, width: 100%)[
      #block(sticky: true, below: 3pt, width: 100%, fill: if r.in_category { main } else { mute }, inset: (x: 4pt, y: 3pt),
        text(fill: white, weight: "semibold", size: 8pt, r.model))
      #table(columns: (auto, 1fr), inset: (x: 2pt, y: 1.6pt), fill: zebra,
        ..r.fields.filter(f => f.at(0) != "model").map(f => (text(font: monos, size: 6.3pt, fill: mute, f.at(0)), f.at(1))).flatten())
      #for s in r.sources [
        #text(size: 6.3pt, fill: mute)[↳ #s.at(0) #if s.at(1) != "" { link(s.at(1), s.at(1).replace("/", "/\u{200b}")) } #s.at(2)] \
      ]
    ]
  }
]
#set text(size: 9.8pt)

= Excluded and rejected candidates

== Borderline (in the data, outside the comparison)
#table(columns: (auto, 1fr), fill: zebra, inset: (x: 4pt, y: 3pt),
  table.hline(stroke: 0.6pt + ink), th[Model][Why], table.hline(stroke: 0.4pt + hair),
  ..outcat.map(m => ([*#short(m)*], text(8pt, m.category_note))).flatten(),
  table.hline(stroke: 0.6pt + ink))

== Looked at and rejected
#table(columns: (auto, 1fr, auto), fill: zebra, inset: (x: 4pt, y: 3pt),
  table.hline(stroke: 0.6pt + ink), th[Candidate][Reason][Checked], table.hline(stroke: 0.4pt + hair),
  ..rejected.map(r => ([*#r.name*], text(8pt, r.reason), text(8pt, r.at("checked", default: "")))).flatten(),
  table.hline(stroke: 0.6pt + ink))

= Primary sources

The first-listed source for each model; the raw-data appendix and the repository hold every citation. Analysis sources: `docs/analysis-usb-vs-xlr.md`, `docs/analysis-technology.md`, `docs/analysis-market.md`.

#set text(7.5pt)
#columns(2)[
  #for m in models [
    - *#short(m)*: #if m.source != "" { link(m.source, m.source.replace("/", "/\u{200b}")) } else { np }
  ]
]
