# Research brief

Source: two voice notes the author recorded on 2026-12-08 (10:14Z and 10:21Z). The author recorded them on an Audio-Technica ATH-M20xSTS-USB through a voice-note app that used a compressed codec at a low sample rate, so the notes don't show what the headset microphone really sounds like. This file is an edited summary of those notes. The raw transcripts are not in the repo.

## Why

- The author records ASR fine-tuning data (about 125 hours so far) while moving around a room. Being tied to a desk mic or stand doesn't work for that.
- Their business headsets (Jabra, Yealink) turned out to sound like a call centre: narrowband and heavily processed by DSP. That audio is useless for TTS voice cloning. The goal is to record clips that work for **both** ASR and TTS training.
- Question 1: does anyone make a head-worn microphone that sounds as good as a head-worn mic can? The other route is a chest-harness mount for a normal dynamic mic. The author has ordered one, and it's out of scope here.
- The category that answers this is the **broadcast headset**. These were traditionally made for sports commentators. They're now also sold for podcasting, streaming and high-end gaming. "Broadcast", "podcasting", "streaming", "commentary" and "intercom" are mostly marketing labels for the same kind of product, so search on all of them.
- The author bought the ATH-M20xSTS-USB, about US$100 on Amazon.com, as a way into the category. The ATH-M50xSTS sold in Israel cost about US$250. If TTS cloning works on the ATH-M20xSTS-USB, the plan is to save for a top-end model about a year later.

## Scope

- **Only the microphone matters.** These products are a headset and a head-worn mic in one. Headphone/driver specs are recorded only where they explain a price difference.
- Prefer a deeper look at fewer real candidates over a long list. Leave out borderline gaming or business headsets unless a spec sheet puts them in the category. A good sign: broadcast headsets **publish their mic specs** (element, pattern, frequency response). Business headsets usually say nothing about the mic beyond "noise cancelling".
- Point in time: prices and availability are as of December 2026 and will go out of date.

## What to record per headset (see `data/schema.json`)

1. Mic element: dynamic, condenser or back-electret condenser
2. Polar pattern: cardioid, hypercardioid or omni
3. Mic frequency response, sensitivity, max SPL where published
4. Wideband vs narrowband capture, and any on-board DSP/noise reduction (default and whether it can be turned off)
5. Termination: XLR (3-pin mic + 1/4" or separate headphone plug), mini-XLR, 3.5 mm TRRS, USB-A/USB-C. Native USB vs analogue + adapter
6. USB models: ADC bit depth / sample rate
7. Phantom power required? (48 V, or bias voltage for electrets)
8. Single cable vs split mic/headphone cables
9. Detachable cable / detachable or swappable boom
10. **Boom length, and whether the boom extends.** The ATH-M20xSTS boom is too short for the author. No extendable boom found so far.
11. Stereo vs mono (single-ear) version
12. Dual termination (USB **and** XLR on one unit). In hindsight this is the ideal setup: USB straight to phone/laptop, XLR into an interface.
13. Price and source, dated

## Open questions

- Is the ATH-M50xSTS mic the same as the ATH-M20xSTS's? Both are described as the "20 Series" cardioid condenser and their specs match. Is there a sound difference between the USB variant (built-in ADC, USB-A with a USB-C adapter) and the analogue variant (3.5 mm with USB-A/USB-C adapters in the box, or XLR)?
- USB vs XLR in this category: what is the maximum bit depth/sample rate of the native-USB models, and does XLR into a decent interface clearly beat them?
- Where does the extra price of the BPHS1-CCA (~US$439) and similar models come from: the mic, the drivers, or build quality?
- What is a "3-pin XLRM" connector? Answer: it's a standard male 3-pin XLR, the normal mic-cable plug.
- Many high-end models end in 3.5 mm. Is that a sign of less serious engineering, or just convenience?
- Native USB is the narrowest part of the market. List every model there is.

## Seen while browsing (2026-12-08)

Sources: Amazon.com, Adorama (22 results), B&H, broadcastdesign.co.il (Israeli trade distributor), a European broadcast distributor (43 products). Searching "podcasting headset" gave mostly the same results as "broadcast headset".

Manufacturers that matter in this category so far: **Audio-Technica, Sennheiser, Beyerdynamic, AKG, Shure**, plus Rode, Sony, Yamaha.

| Model | Seen at | Notes from the browse |
|---|---|---|
| Audio-Technica ATH-M20xSTS (no -USB model: 3.5 mm + USB adapters) | Amazon.com ~US$100 | Author's current headset. 3.5 mm, with USB-A and USB-C adapters in the box |
| Audio-Technica ATH-M50xSTS(-USB) | ~US$250 | Premium sibling. Same mic? Analogue (XLR) and digital (USB) variants |
| Audio-Technica BPHS1 | Amazon ~US$240, Adorama ~US$379 | Dynamic, cardioid, 40–20,000 Hz. Mic on 3-pin XLRM, headphones on 1/4". Split cable |
| Audio-Technica BPHS2C / BPHS2Ca (heard as "BPHS1-CCA") | ~US$439 | Back-electret condenser, cardioid, 60–15,000 Hz, 45 mm drivers, mini-XLR to XLR |
| Audio-Technica BPHS2S-UT | Amazon | First **mono** broadcast headset seen. Good mic, boom doesn't extend |
| Sony (heard as "izone H6", probably INZONE H5) | Amazon ~US$150 | Gaming headset, no published mic response: excluded. Identification inferred |
| Rode NTH-100M | Amazon ~US$175 | Rode's headset mic |
| Sennheiser HMD 27 (article no. 506902), HMD 26-II / HME 26-II | Amazon, Adorama | Dynamic, hypercardioid (HMD 26). HME 26-II is the cardioid condenser variant |
| Beyerdynamic MMX 300 | Amazon | Gaming-marketed. Check if it qualifies |
| Beyerdynamic DT 290, DT 797 | broadcastdesign.co.il | Broadcast line |
| AKG HSD 271, HSD 171 | broadcastdesign.co.il, EU distributor €363 | Sold as broadcast/video-production gear |
| Shure BRH440M / BRH441M / BRH50M | broadcastdesign.co.il | Dynamic; BRH44xM cardioid 50–15,000 Hz |
| Yamaha HPH-250M (heard as "HBH250M") | ~US$180 | 3.5 mm. Yamaha publishes no mic pattern/response: out of category |
| Hollyland | — | Sold mainly as intercom. Probably out of scope |
| A Philips model | Amazon | Borderline, probably out |
| EPOS, Logitech, budget brands | — | Not in this category, per the author |
