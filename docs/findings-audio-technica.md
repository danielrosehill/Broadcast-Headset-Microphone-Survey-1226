# Audio-Technica findings (accessed 2026-12-08)

Sources: A-T US product pages https://www.audio-technica.com/en-us/<slug> (ath-m20xsts, ath-m50xsts, ath-m50xsts-wl, bphs1, bphs2, bphs2c, bphs2s); B&H listings (see data files). Per-model JSON is in `data/headsets/audio-technica-*.json`.

## Name corrections (confirmed)
- No "BPHS1-CCA". The ~US$439 back-electret model is the **BPHS2C** (current revision **BPHS2Ca**, no limiter switch). US$419 at audio-technica.com, US$439 at B&H.
- No "ATH-M20xSTS-USB" on audio-technica.com (page 404) or at B&H. The M20xSTS ships a 3.5 mm cable plus USB-A and USB-C adapters; "USB" is that adapter mode.
- "BPHS2S-UT" is the BPHS2S with an unterminated cable, a selectable model on the BPHS2Sa page.
- The BPHS2C headset-end connector is a 6-pin (TB6M/TA6F), not described as "mini-XLR". The cable ends in 3-pin XLRM plus a headphone plug. A-T pages disagree on whether it is 3.5 mm or 6.3 mm.

## (a) M20xSTS mic vs M50xSTS mic
Confirmed: the published numbers are identical. Both list back electret condenser, "Unidirectional" (marketing: cardioid), -44.5 dB (0 dB=1 V/Pa, 1 kHz) and 50-20,000 Hz at 3 cm. Both are described as derived from the 20 Series mics. M20xSTS sensitivity is listed for the headset. For the M50xSTS it is listed against the analog model only.
Inferred: the same capsule. A-T never says so, and max SPL, SNR and impedance are unpublished for both. The sound difference between the analog and USB variants is not published.

## (b) USB ADC
- M50xSTS-USB: confirmed 16/24-bit, 44.1/48/88.2/96 kHz (spec sheet). The press release and B&H say "24-bit/96 kHz" A/D converter, and the press release adds sidetone.
- M20xSTS (via adapter): confirmed input 16/24-bit at 48/96 kHz (output up to 32-bit at 384 kHz), stated "when using a conversion adapter". That the ADC sits in the adapter is inferred.
- M50xSTS-WL: 24-bit input at 48 kHz.

## (c) Phantom power
- Required: M50xSTS analog, 11-52 V DC, 2 mA (confirmed). BPHS2C/BPHS2Ca, 11-52 V DC, 2 mA (confirmed).
- Not needed: M50xSTS-USB and -WL (USB or battery power).
- Dynamic mics (BPHS1, BPHS2, BPHS2S): no power figure published, so none is needed (inferred). The M20xSTS analog TRRS requirement is not published (null).

## (d) Boom
- Length: unpublished by A-T for every model (null). No retailer figure was found.
- Extends: none is described for any model (the brief also found none). STS models have a flexible boom arm that flips up to mute. BPHS2 family has a rigid boom with a flexible gooseneck section that swivels for left or right wear. BPHS1 has a gooseneck, left or right.
- Detachable: not stated for any boom (null). Cable: M20xSTS and BPHS cables detach, but the M50xSTS cable is permanently attached.

## Other confirmed mic specs
- BPHS2C: cardioid, 60-15,000 Hz at 2 cm, -45 dB, max 140 dB SPL, 100 ohm.
- BPHS1: dynamic cardioid, 40-20,000 Hz, -57 dB, 560 ohm.
- BPHS2/BPHS2S: dynamic hypercardioid, 50-14,000 Hz at 2 cm, -57 dB, 550 ohm.
- The BPHS2C price premium over the STS line is not explained by a published mic spec. Its response is narrower (15 kHz) than the STS mics (20 kHz). Build and drivers are not isolated here.

## Gaps
Boom length, on-board DSP details, M20xSTS phantom behaviour and the M50xSTS-USB mic sensitivity are unpublished. Amazon and Adorama prices came from search snippets (B&H and A-T pages were read directly). The A-T pages were fetched with curl, as WebFetch got 403.
