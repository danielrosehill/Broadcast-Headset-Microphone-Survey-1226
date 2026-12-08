"""Normalise data/headsets/*.json into data/all.json, the input for report/survey.typ.

Run: uv run scripts/build_data.py   (CI runs it before compiling the PDF)
Raw per-model files stay the source of truth; this only derives short, comparable fields.
"""
import json, math, pathlib, re

root = pathlib.Path(__file__).resolve().parent.parent


def txt(x):
    return "" if x is None else (json.dumps(x) if not isinstance(x, str) else x)


def sens_mv(s):
    """Sensitivity in mV/Pa from strings like '25 mV/Pa', '-44.5 dB (0 dB=1 V/Pa)', '-67.0 dBV/Pa'."""
    s = txt(s)
    m = re.search(r"([\d.]+)\s*mV/Pa", s)
    if m:
        return float(m.group(1))
    m = re.search(r"(-\d+(?:\.\d+)?)\s*dB", s)
    if m and ("V/Pa" in s or "1 V" in s or "dBV" in s):
        return round(10 ** (float(m.group(1)) / 20) * 1000, 2)
    return None


def first_num(s):
    m = re.search(r"\d+(?:\.\d+)?", txt(s))
    return float(m.group()) if m else None


def element(s):
    s = txt(s).lower()
    if "dynamic" in s:
        return "Dynamic"
    if "electret" in s:
        return "Condenser (electret)"
    if "condenser" in s:
        return "Condenser"
    return "n/p"


def pattern(s):
    s = txt(s).lower().replace("-", "").replace(" ", "")
    for key, label in (("hypercardioid", "Hypercardioid"), ("supercardioid", "Supercardioid")):
        if key in s:
            return label
    if "cardioid" in s and "omni" in s:
        return "Cardioid or omni"
    if "cardioid" in s or "unidirectional" in s:
        return "Cardioid"
    if "omni" in s:
        return "Omni"
    return "n/p"


def phantom(s):
    s = txt(s).lower()
    if not s or s == "null":
        return "n/p"
    if "not the dynamic mic" in s or "not the mic" in s:
        return "No (P48 powers ANC)"
    if "adapter-supplied" in s:
        return "Phantom (via XLR adapter)"
    if "no phantom" in s:
        return "Bias"
    if re.match(r"[\d.\s-]+v dc bias", s) and "48" in s:
        return "Bias (P48 variant)"
    if s.startswith("none") or s.startswith("no "):
        return "No" if "bias" not in s and "plug-in" not in s else "Bias"
    if "phantom" in s or "48" in s or "52" in s:
        return "Phantom"
    if "bias" in s or "plug-in" in s or "ab power" in s:
        return "Bias"
    return "See notes"


def connector(con):
    if con.get("native_usb"):
        return "USB"
    t = txt(con.get("termination")).lower()
    if "usb" in t and "adapter" in t:
        return "3.5 mm (+USB adapter)"
    if "xlr" in t:
        return "XLR"
    if "3.5" in t or "trrs" in t:
        return "3.5 mm"
    if "cable-b" in t or "control unit" in t:
        return "Proprietary"
    return "n/p"


def price(p):
    if not isinstance(p, dict) or p.get("amount") in (None, 0):
        return None
    basis = (txt(p.get("basis")) + " " + txt(p.get("note"))).lower()
    return {"amount": p["amount"], "currency": p.get("currency", ""), "source": p.get("source") or p.get("seller"),
            "launch_price": "launch" in basis and "list/map" not in basis,
            "date": p.get("accessed") or p.get("date")}


def ears(d):
    e = txt(d.get("ears")).lower()
    label = {"stereo": "Stereo", "mono": "Mono", "none": "Mic only"}.get(e, "n/p")
    return label + (" (mono: " + d["mono_variant"] + ")" if d.get("mono_variant") else "")


def fit(s):
    s = txt(s).lower()
    return "Over-ear" if s.startswith("over") else "On-ear" if s.startswith("on") else "—" if s == "none" else "n/p"


out = []
for f in sorted((root / "data/headsets").glob("*.json")):
    d = json.loads(f.read_text())
    mic, con = d.get("mic") or {}, d.get("connectivity") or {}
    fr = mic.get("frequency_response_hz")
    intro = d.get("introduced") or {}
    street = [p for p in d.get("price") or [] if isinstance(p, dict) and p.get("amount")]
    street_usd = [p for p in street if p.get("currency") == "USD"] or street
    usb = con.get("usb_adc") or {}
    out.append({
        "file": f.name,
        "manufacturer": d.get("manufacturer") or f.stem.split("-")[0].title(),
        "model": d.get("model", f.stem),
        "in_category": d.get("in_category") is not False,
        "element": element(mic.get("element")),
        "pattern": pattern(mic.get("polar_pattern")),
        "fr_low": fr[0] if isinstance(fr, list) and len(fr) == 2 else None,
        "fr_high": fr[1] if isinstance(fr, list) and len(fr) == 2 else None,
        "sens_mv_pa": sens_mv(mic.get("sensitivity")),
        "max_spl_db": first_num(mic.get("max_spl_db")),
        "power": phantom(mic.get("phantom_power")),
        "connector": connector(con),
        "usb_adc": " / ".join(x for x in (txt(usb.get("bit_depth")), txt(usb.get("sample_rate_khz"))) if x) if con.get("native_usb") else "",
        "ears": ears(d),
        "fit": fit(d.get("fit")),
        "boom_mm": (d.get("boom") or {}).get("length_mm"),
        "boom_extends": (d.get("boom") or {}).get("extendable"),
        "intro_year": intro.get("year"),
        "intro_basis": intro.get("date_basis"),
        "intro_confidence": intro.get("confidence"),
        "discontinued": d.get("discontinued"),
        "rrp": price(d.get("rrp")),
        "street": price(street_usd[0]) if street_usd else None,
        "confidence": txt(d.get("confidence")).split(";")[0].split(" for ")[0],
        "category_note": d.get("category_note") or "",
        "source": ((d.get("sources") or [{}])[0] or {}).get("url", ""),
    })

meta = json.loads((root / "data/meta.json").read_text())
(root / "data/all.json").write_text(json.dumps({"generated_from": "data/headsets/*.json", "checked": meta["checked"],
                                                 "models": out}, indent=1, ensure_ascii=False))
print(f"{len(out)} models -> data/all.json")
