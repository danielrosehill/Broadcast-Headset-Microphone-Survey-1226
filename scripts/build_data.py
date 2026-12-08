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

# ---------- grading (rubric documented in docs/grading.md and in the PDF) ----------
def quality_points(m):
    """0-4 paper score from published mic specs. Unpublished = lowest band, never guessed."""
    hi, lo, sens = m["fr_high"], m["fr_low"], m["sens_mv_pa"]
    p_hi = 0 if hi is None else 2 if hi >= 18000 else 1.5 if hi >= 15000 else 1 if hi >= 12000 else 0.5 if hi >= 10000 else 0
    p_lo = 0 if lo is None else 1 if lo <= 50 else 0.5 if lo <= 100 else 0
    p_out = 0.25 if sens is None else 1 if sens >= 10 else 0.75 if sens >= 4 else 0.5 if sens >= 1 else 0.25
    return p_hi + p_lo + p_out


def quality_grade(points):
    return min(5, 1 + int(points))


def gradable(m):
    return m["fr_high"] is not None and m["fr_low"] is not None


def usd_price(m):
    for p in (m["rrp"], m["street"]):
        if p and p.get("currency") == "USD":
            return p["amount"]
    return None


def price_grade(usd):
    """5 = most affordable."""
    if usd is None:
        return None
    return 5 if usd < 200 else 4 if usd < 300 else 3 if usd < 400 else 2 if usd < 500 else 1


BANDS = ["Under $200", "$200–299", "$300–399", "$400–499", "$500 and up"]


def band(usd):
    if usd is None:
        return None
    return BANDS[0] if usd < 200 else BANDS[1] if usd < 300 else BANDS[2] if usd < 400 else BANDS[3] if usd < 500 else BANDS[4]


# Reference desk mics: graded with the same rubric. Specs: docs/analysis-technology.md (Samson page; SoundGuys/A-T datasheet).
# Prices are approximate US street prices, checked 2026-12-08 against search results only (not part of the dataset).
REFERENCES = [
    {"model": "Samson Q2U (desk, dynamic)", "fr_low": 50, "fr_high": 15000, "sens_mv_pa": 2.0, "usd": 70},
    {"model": "Audio-Technica AT2020 (desk, condenser)", "fr_low": 20, "fr_high": 20000, "sens_mv_pa": 14.1, "usd": 99},
]
for r in REFERENCES:
    r["quality_points"] = quality_points(r)
    r["quality_grade"] = quality_grade(r["quality_points"])

for m in out:
    m["quality_points"] = quality_points(m) if gradable(m) else None
    m["quality_grade"] = quality_grade(m["quality_points"]) if gradable(m) else None
    m["price_usd"] = usd_price(m)
    m["price_grade"] = price_grade(m["price_usd"])
    m["parity"] = [] if m["quality_points"] is None else [r["model"].split(" (")[0] for r in REFERENCES if m["quality_points"] >= r["quality_points"]]

for m in out:
    m["price_band"] = band(m["price_usd"]) if m["in_category"] else None
    m["best_in_band"] = False
for b in BANDS:
    cands = [m for m in out if m["price_band"] == b and m["quality_points"] is not None]
    if cands:
        best = sorted(cands, key=lambda m: (-m["quality_points"], m["price_usd"]))[0]
        best["best_in_band"] = True

# Pareto frontier over in-category, priced models: no other model is at least as good for no more money.
priced = [m for m in out if m["in_category"] and m["price_usd"] is not None and m["quality_points"] is not None]
for m in out:
    m["pareto"] = m in priced and not any(
        o is not m and o["quality_points"] >= m["quality_points"] and o["price_usd"] <= m["price_usd"]
        and (o["quality_points"] > m["quality_points"] or o["price_usd"] < m["price_usd"]) for o in priced)

# Awards. Best sound quality: most quality points; ties go to the more extended low end, then higher output, then lower price.
# Best value: quality points per US$100, among headsets that at least match the Samson Q2U on paper.
ranked = [m for m in out if m["in_category"] and m["quality_points"] is not None]
for m in out:
    m["value_index"] = round(m["quality_points"] / m["price_usd"] * 100, 2) if m in ranked and m["price_usd"] else None
    m["rank_quality"] = m["rank_value"] = None
by_q = sorted(ranked, key=lambda m: (-m["quality_points"], m["fr_low"], -(m["sens_mv_pa"] or 0), m["price_usd"] or 1e9))
seen_mics, rank = set(), 0
for m in by_q:  # same published mic (e.g. AKG HSC 171 vs 271) counts once; the cheaper sibling is listed
    key = (m["manufacturer"], m["element"], m["fr_low"], m["fr_high"], m["sens_mv_pa"])
    if key in seen_mics:
        continue
    seen_mics.add(key)
    rank += 1
    m["rank_quality"] = rank
    m["same_mic_as"] = [o["model"].split(" (")[0] for o in by_q if o is not m and (o["manufacturer"], o["element"], o["fr_low"], o["fr_high"], o["sens_mv_pa"]) == key]
    if rank == 3:
        break
def rank_into(field, pool, n=3):
    """Quality ranking within a pool; identical published mics from one maker count once."""
    for m in out:
        m.setdefault(field, None)
    seen, r = set(), 0
    for m in sorted(pool, key=lambda m: (-m["quality_points"], m["fr_low"], -(m["sens_mv_pa"] or 0), m["price_usd"] or 1e9)):
        key = (m["manufacturer"], m["element"], m["fr_low"], m["fr_high"], m["sens_mv_pa"])
        if key in seen:
            continue
        seen.add(key)
        r += 1
        m[field] = r
        if r == n:
            break


def needs_phantom(m):
    return m["power"].startswith("Phantom") or m["power"] == "Bias (P48 variant)"


# Best non-XLR: plugs into a phone or computer without an XLR interface (3.5 mm, USB adapter or native USB).
rank_into("rank_nonxlr", [m for m in ranked if m["connector"] not in ("XLR", "Proprietary")])
# Best XLR headset that needs no phantom power (dynamic, or phantom only for ANC).
rank_into("rank_xlr_nophantom", [m for m in ranked if m["connector"] == "XLR" and not needs_phantom(m)])

q2u_pts = REFERENCES[0]["quality_points"]
by_v = sorted([m for m in ranked if m["value_index"] is not None and m["quality_points"] >= q2u_pts], key=lambda m: -m["value_index"])
for i, m in enumerate(by_v[:3]):
    m["rank_value"] = i + 1

meta = json.loads((root / "data/meta.json").read_text())
(root / "data/all.json").write_text(json.dumps({"generated_from": "data/headsets/*.json", "checked": meta["checked"], "references": REFERENCES, "bands": BANDS,
                                                 "models": out}, indent=1, ensure_ascii=False))
print(f"{len(out)} models -> data/all.json")


# ---------- raw records, flattened for the PDF appendix ----------
def flatten(o, path=""):
    """[[dotted.key, value], ...]; lists of scalars are joined, lists of objects are numbered."""
    if isinstance(o, dict):
        rows = []
        for k, v in o.items():
            if k not in ("sources", "$comment"):
                rows += flatten(v, f"{path}.{k}" if path else k)
        return rows
    if isinstance(o, list) and any(isinstance(x, dict) for x in o):
        rows = []
        for i, x in enumerate(o):
            rows += flatten(x, f"{path}[{i + 1}]")
        return rows
    if o is None or o == "" or o == []:
        return []
    return [[path, ", ".join(map(str, o)) if isinstance(o, list) else str(o)]]


raw = []
for f in sorted((root / "data/headsets").glob("*.json")):
    d = json.loads(f.read_text())
    raw.append({"file": f.name, "model": d.get("model", f.stem), "manufacturer": d.get("manufacturer", ""),
                "in_category": d.get("in_category") is not False, "fields": flatten(d),
                "sources": [[x.get("what", ""), x.get("url", ""), x.get("accessed", "")] for x in d.get("sources") or [] if isinstance(x, dict)]})
(root / "data/raw-flat.json").write_text(json.dumps(raw, indent=1, ensure_ascii=False))
