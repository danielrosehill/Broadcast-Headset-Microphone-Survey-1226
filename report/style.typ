// House style, adapted from report-writing:refine-layout's brief template:
// two typefaces (IBM Plex Sans + Plex Mono), two accent colours, page x of y, boxed bottom line.
// CI installs fonts-ibm-plex; the fallbacks keep a local preview readable.
#let main = rgb("#12355b")
#let accent = rgb("#0b7a75")
#let ink = rgb("#1a1f26")
#let mute = rgb("#66717d")
#let hair = rgb("#cfd5db")
#let wash = rgb("#f2f5f8")
#let sans = ("IBM Plex Sans", "Inter", "Noto Sans", "Liberation Sans", "DejaVu Sans")
#let monos = ("IBM Plex Mono", "DejaVu Sans Mono")

#let mono(s, size: 7.5pt, fill: mute, weight: "medium") = text(font: monos, size: size, fill: fill, weight: weight, tracking: 0.06em, s)
#let md(s) = s.split("**").enumerate().map(((i, x)) => if calc.odd(i) { strong(x) } else { x }).join()
#let tag(s, fill: main) = box(fill: fill, inset: (x: 5pt, y: 3pt), mono(upper(s), fill: white, weight: "bold"))
#let bullet(s, gap: 0.7em) = block(above: gap, below: gap, breakable: false,
  grid(columns: (5mm, 1fr), box(baseline: -2pt, square(size: 3.2pt, fill: accent)), s))
#let callout(label: none, hot: false, body) = block(width: 100%, fill: wash, breakable: false,
  stroke: (left: 3pt + if hot { accent } else { main }), inset: (x: 12pt, y: 9pt), above: 1em, below: 1em)[
  #if label != none [#mono(upper(label), size: 7.5pt, fill: accent, weight: "bold") #v(-2pt)]
  #body
]
#let zebra = (x, y) => if y > 0 and calc.even(y) { wash }
#let th(..cells) = table.header(..cells.pos().map(c => text(weight: "semibold", size: 8pt, fill: main, c)))

#let house(series: "", date: "", body) = {
  set document(title: series)
  set page(paper: "a4", margin: (x: 18mm, top: 22mm, bottom: 19mm),
    header: [#grid(columns: (1fr, auto), mono(upper(series), fill: main, weight: "bold"), mono(upper(date)))
      #v(-4pt) #line(length: 100%, stroke: 0.5pt + hair)],
    footer: context [#line(length: 100%, stroke: 0.5pt + hair) #v(-4pt)
      #grid(columns: (1fr, auto), mono("POINT-IN-TIME SNAPSHOT · DATA CHECKED " + date),
        mono("PAGE " + str(counter(page).get().first()) + " OF " + str(counter(page).final().first())))])
  set text(font: sans, size: 9.8pt, fill: ink, hyphenate: false)
  set par(leading: 0.66em, spacing: 0.95em, justify: false)
  set heading(numbering: "1.")
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(below: 1.1em, width: 100%, sticky: true, stroke: (bottom: 1.2pt + ink), inset: (bottom: 5pt))[
      #if it.numbering != none [#text(font: monos, size: 12pt, weight: "bold", fill: accent, counter(heading).display("1")) #h(6pt)]
      #text(font: monos, size: 12pt, weight: "bold", tracking: 0.06em, upper(it.body))]
  }
  show heading.where(level: 2): it => block(above: 1.4em, below: 0.7em, sticky: true,
    text(size: 12pt, weight: "semibold", fill: main, it.body))
  show heading.where(level: 3): it => block(above: 1.1em, below: 0.5em, sticky: true,
    text(size: 10.5pt, weight: "semibold", fill: ink, it.body))
  show link: set text(fill: accent)
  set table(stroke: none)
  show table: set text(size: 8.5pt)
  body
}
