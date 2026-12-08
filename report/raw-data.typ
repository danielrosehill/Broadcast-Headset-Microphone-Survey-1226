// Data appendix: every raw field of every model (data/raw-flat.json, from scripts/build_data.py).
#import "style.typ": *
#let checked = json("../data/all.json").checked
#let raw = json("../data/raw-flat.json")
#show: house.with(series: "Broadcast Headset Microphone Survey · Data appendix", date: checked)
#set page(flipped: true)
#set heading(numbering: none)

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

