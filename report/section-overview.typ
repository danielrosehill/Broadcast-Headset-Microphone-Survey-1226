// Overview: grades, desk-mic parity and the price/quality Pareto chart.
// All numbers come from data/all.json (scripts/build_data.py computes grades and the frontier).
// Palette: validated categorical slots 1-3 (#257de0, #f47230, #00b894; all-pairs CVD dE >= 10.8).
// Slots 2-3 sit below 3:1 contrast on white, so every series also has its own shape and a scorecard table backs the chart.

#let c-xlr = rgb("#257de0")
#let c-usb = rgb("#f47230")
#let c-35 = rgb("#00b894")
#let ink = rgb("#191919")
#let ink2 = rgb("#666666")
#let grid-c = luma(225)

#let conn-group(m) = if m.connector == "USB" { "usb" } else if m.connector.starts-with("3.5") { "35" } else { "xlr" }
#let mark(g, size: 7pt) = {
  let s = size
  if g == "usb" { box(width: s, height: s, fill: c-usb, stroke: 1pt + white, radius: 1pt) }
  else if g == "35" { polygon(fill: c-35, stroke: 1pt + white, (0pt, s), (s / 2, 0pt), (s, s)) }
  else { circle(radius: s / 2, fill: c-xlr, stroke: 1pt + white) }
}
#let ref-mark(size: 8pt) = rotate(45deg, box(width: size * 0.75, height: size * 0.75, stroke: 1.4pt + ink, fill: white))

#let dots(n, of: 5) = if n == none { text(fill: ink2)[not gradable] } else {
  box(for i in range(of) {
    box(circle(radius: 3pt, fill: if i < n { ink } else { none }, stroke: 0.7pt + ink))
    h(1.5pt)
  })
}

#let overview(models, refs, short, np) = {
  set heading(numbering: none)
  let incat = models.filter(m => m.in_category)
  let graded = incat.filter(m => m.quality_points != none)
  let plotted = graded.filter(m => m.price_usd != none)
  let frontier = plotted.filter(m => m.pareto).sorted(key: m => m.price_usd)
  let at2020 = refs.at(1).quality_points
  let q2u = refs.at(0).quality_points

  [= At a glance: quality, price and value]

  // ---- stat tiles ----
  let tile(big, label) = box(width: 100%, inset: 9pt, radius: 4pt, fill: luma(246))[
    #text(22pt, weight: "bold", fill: ink, big) \
    #text(8.5pt, fill: ink2, label)
  ]
  grid(columns: (1fr, 1fr, 1fr, 1fr), column-gutter: 8pt,
    tile(str(incat.len()), [in-category headsets graded from published mic specs]),
    tile(str(graded.filter(m => m.quality_points >= at2020).len()), [reach *AT2020 parity* on paper (grade 5)]),
    tile(str(graded.filter(m => m.quality_points >= q2u).len()), [reach *Samson Q2U parity* on paper (grade 4+)]),
    tile(str(frontier.len()), [on the *price/quality frontier*: #frontier.map(m => short(m)).join(" and ")]),
  )
  v(6pt)

  // ---- Pareto chart ----
  let W = 24cm
  let H = 6.6cm
  let xmax = 700
  let ymax = 4.2
  let px(usd) = usd / xmax * W
  let py(q) = H - q / ymax * H

  [== Mic quality vs price: which headsets give the most for the money?]
  text(8.5pt, fill: ink2)[Quality points (0–4) from the published spec sheet (see the rubric below); price is the US list price, or one dated US street listing when no list price exists. A headset is *on the frontier* when no other headset scores at least as high for less money. Diamonds are the desk-mic references. #(incat.len() - plotted.len()) in-category models have no US price or no published response and are left off the chart (see the scorecard).]
  v(4pt)
  let chart = box(width: W, height: H)[
    // grid + y labels
    #for q in (0, 1, 2, 3, 4) {
      place(dx: 0pt, dy: py(q), line(length: W, stroke: 0.5pt + grid-c))
      place(dx: -14pt, dy: py(q) - 4pt, text(7.5pt, fill: ink2, str(q)))
    }
    #for usd in (0, 100, 200, 300, 400, 500, 600, 700) {
      place(dx: px(usd) - 8pt, dy: H + 3pt, text(7.5pt, fill: ink2, "$" + str(usd)))
    }
    // parity lines
    #for r in refs {
      place(dx: 0pt, dy: py(r.quality_points), line(length: W, stroke: (paint: ink2, thickness: 0.6pt, dash: "dashed")))
      place(dx: W - 3.4cm, dy: py(r.quality_points) + 3pt, text(7pt, fill: ink2)[#r.model.split(" (").at(0) parity level])
    }
    // frontier: step line (best quality reachable at each price)
    #for (i, m) in frontier.enumerate() {
      let x0 = px(m.price_usd)
      let x1 = if i + 1 < frontier.len() { px(frontier.at(i + 1).price_usd) } else { W }
      place(dx: x0, dy: py(m.quality_points), line(length: x1 - x0, stroke: 1.6pt + ink))
      if i + 1 < frontier.len() {
        let n = frontier.at(i + 1)
        place(dx: x1, dy: py(n.quality_points), line(angle: 90deg, length: py(m.quality_points) - py(n.quality_points), stroke: 1.6pt + ink))
      }
    }
    // points
    #for m in plotted {
      place(dx: px(m.price_usd) - 3.5pt, dy: py(m.quality_points) - 3.5pt, mark(conn-group(m)))
    }
    // references
    #for r in refs {
      place(dx: px(r.usd) - 4pt, dy: py(r.quality_points) - 4pt, ref-mark())
      place(dx: px(r.usd) - 4pt, dy: py(r.quality_points) - 15pt, text(7pt, fill: ink)[#r.model.split(" (").at(0) (desk)])
    }
    // direct labels for frontier points
    #for m in frontier {
      place(dx: px(m.price_usd) + 6pt, dy: py(m.quality_points) + 5pt, text(7.5pt, weight: "bold", fill: ink, short(m) + " · $" + str(calc.round(m.price_usd))))
    }
    // axis titles
    #place(dx: W / 2 - 1.5cm, dy: H + 14pt, text(8pt, fill: ink2)[Price (USD, list or street)])
    #place(dx: -30pt, dy: H / 2 + 1.2cm, rotate(-90deg, reflow: true, text(8pt, fill: ink2)[Quality points (0–4)]))
  ]
  // legend
  text(8pt, fill: ink)[
    #box(mark("xlr")) XLR #h(10pt) #box(mark("usb")) Native USB #h(10pt) #box(mark("35")) 3.5 mm (incl. USB adapter) #h(10pt)
    #box(ref-mark()) Desk reference #h(10pt) #box(line(length: 14pt, stroke: 1.6pt + ink)) Frontier #h(10pt) #box(line(length: 14pt, stroke: (paint: ink2, dash: "dashed"))) Parity level
  ]

  v(4pt)
  pad(left: 34pt, bottom: 26pt, chart)
  block(fill: rgb("#e8f1fb"), inset: 8pt, radius: 3pt, width: 100%, text(9pt)[
    *Reading it.* On published specs, value tops out early. The *Audio-Technica ATH-M20xSTS* (US\$99) already matches the Samson Q2U on paper. The *AKG HSC 271* (about US\$270) is the cheapest headset at AT2020 level. Everything above US\$300 buys durability, isolation, headphone quality or broadcast-standard connectors, not a better mic spec. *[I]* The grades come from spec sheets, which manufacturers measure differently. They rank what is published, not how each mic sounds.
  ])

  // ---- rubric ----
  [== How the grades are computed]
  grid(columns: (1fr, 1fr), column-gutter: 14pt, text(8.5pt)[
    *Quality points (0–4)* come only from published mic specs:
    - *Top end (0–2):* ≥18 kHz = 2 · ≥15 kHz = 1.5 · ≥12 kHz = 1 · ≥10 kHz = 0.5
    - *Low end (0–1):* ≤50 Hz = 1 · ≤100 Hz = 0.5
    - *Output (0.25–1):* ≥10 mV/Pa = 1 · ≥4 = 0.75 · ≥1 = 0.5 · lower or unpublished = 0.25 (low output needs more clean gain)
    *Quality grade* = 1 + whole points (max 5). A model with no published frequency response is *not gradable* rather than guessed.
  ], text(8.5pt)[
    *Desk-mic parity:* the references are graded with the same rubric. Samson Q2U (dynamic, 50 Hz–15 kHz, ≈2 mV/Pa) = #refs.at(0).quality_points points, grade #refs.at(0).quality_grade. AT2020 (condenser, 20 Hz–20 kHz, 14.1 mV/Pa) = #refs.at(1).quality_points points, grade #refs.at(1).quality_grade. A headset "should achieve parity" when it scores at least as many points. Self-noise isn't scored because most headsets don't publish it; see section 7 for how that changes the picture.

    *Price grade (5 = most affordable):* <\$150 = 5 · <\$300 = 4 · <\$450 = 3 · <\$600 = 2 · \$600+ = 1. Reference prices are approximate US street prices (2026-12-08).
  ])

  // ---- scorecard ----
  [== Scorecard]
  let rows = incat.sorted(key: m => (if m.quality_points == none { 99 } else { -m.quality_points }, if m.price_usd == none { 99999 } else { m.price_usd }))
  table(
    columns: (auto, auto, auto, auto, auto, auto, auto, auto),
    stroke: none, inset: (x: 4pt, y: 2.6pt),
    fill: (x, y) => if y > 0 and calc.even(y) { luma(246) },
    align: (left, left, left, left, right, left, left, center),
    table.hline(stroke: 0.6pt),
    table.header(..([Model], [Conn.], [Quality], [Desk parity], [Price], [Price grade], [Element / response], [Frontier]).map(c => text(weight: "bold", size: 8pt, c))),
    table.hline(stroke: 0.4pt),
    ..rows.map(m => (
      text(8.5pt, weight: "bold", short(m)),
      box(mark(conn-group(m), size: 6pt)),
      dots(m.quality_grade),
      text(8pt, if m.parity.len() == 0 { [—] } else { m.parity.join(", ") }),
      text(8.5pt, if m.price_usd == none { np } else { "$" + str(calc.round(m.price_usd)) }),
      if m.price_grade == none { np } else { dots(m.price_grade) },
      text(8pt)[#m.element, #if m.fr_low == none { "n/p" } else { str(m.fr_low) + "–" + str(m.fr_high) + " Hz" }],
      if m.pareto { text(weight: "bold")[✓] } else { [] },
    )).flatten(),
    table.hline(stroke: 0.6pt),
  )
}
