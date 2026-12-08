"""Build docs/comparison.md from data/headsets/*.json. Run: uv run scripts/build_table.py"""
import json, pathlib

root = pathlib.Path(__file__).resolve().parent.parent
rows = []
for f in sorted((root / "data/headsets").glob("*.json")):
    d = json.loads(f.read_text())
    mic, con, boom = d.get("mic") or {}, d.get("connectivity") or {}, d.get("boom") or {}
    fr = mic.get("frequency_response_hz")
    fr = f"{fr[0]}–{fr[1]}" if isinstance(fr, list) and len(fr) == 2 else "n/p"
    term = con.get("termination") or []
    term = ", ".join(term) if isinstance(term, list) else str(term)
    usb = con.get("usb_adc") or {}
    usb_s = "yes" if con.get("native_usb") else "no"
    if con.get("native_usb") and (usb.get("bit_depth") or usb.get("sample_rate_khz")):
        usb_s += f" ({usb.get('bit_depth')}-bit/{usb.get('sample_rate_khz')} kHz)"
    prices = [p for p in d.get("price") or [] if isinstance(p, dict) and p.get("amount")]
    usd = [p for p in prices if p.get("currency") == "USD"]
    p = (usd or prices or [None])[0]
    price = f"{p['amount']:g} {p['currency']} ({p.get('seller','')})" if p else "n/p"
    def v(x):
        return "n/p" if x is None else ("yes" if x is True else "no" if x is False else str(x))
    rows.append((d.get("in_category") is not False, d.get("model", f.stem), v(mic.get("element")),
                 v(mic.get("polar_pattern")), fr, v(mic.get("phantom_power")), term, usb_s,
                 v(boom.get("length_mm")), v(boom.get("extendable")), price, v(d.get("confidence")), f.name))

hdr = "| Model | Element | Pattern | Mic Hz | Phantom | Termination | Native USB | Boom mm | Boom extends | Price (first USD listing) | Confidence |\n|" + "---|" * 11
out = ["# Comparison table", "",
       "Generated from `data/headsets/*.json` by `scripts/build_table.py`. Don't edit by hand. `n/p` = not published. Prices checked 2026-12-08.", ""]
for title, flag in (("In category", True), ("Out of category / borderline", False)):
    out += [f"## {title}", "", hdr]
    for r in rows:
        if r[0] == flag:
            out.append("| [" + r[1] + "](../data/headsets/" + r[12] + ") | " + " | ".join(x.replace("|", "/") for x in r[2:12]) + " |")
    out.append("")
(root / "docs/comparison.md").write_text("\n".join(out))
print(f"{len(rows)} models")
