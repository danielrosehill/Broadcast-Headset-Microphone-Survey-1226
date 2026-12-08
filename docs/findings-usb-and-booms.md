# Findings: Sony ID, native-USB sweep, extendable booms, dual termination

Researched 2026-12-08. Scope: jobs 1-3 of the agent brief. Audio-Technica, Sennheiser, Beyerdynamic, AKG and Shure were left to other agents. Search tooling was weak (generic web search returned many desk-mic pages), so "not found" below means "not found by this sweep", not "does not exist".

## Job 3 answer

### (i) Extendable / telescoping boom on a head-worn mic

**Yes, but only on live-sound/wireless head-worn mics and gaming headsets. None found on a broadcast headset (headphones + boom mic).**

Confirmed (manufacturer page):
- DPA 4488 (CORE+ directional, EUR 755 ex-VAT) and 6066 (CORE subminiature omni, EUR 775): "the boom can be extended / shortened", sliding lock, plus pivot; 6066 boom is 130 mm. Terminates in MicroLock for wireless bodypacks, not USB or XLR. https://www.dpamicrophones.com/microphones/headset-and-earset/4488/ and .../6066/
- SteelSeries Arctis ClearCast mic: spec table says "Microphone Location: Retractable" (slides out of the earcup). Gaming headset, narrowband (100-6500 Hz on Arctis 7, 100-10000 Hz on Arctis 3). https://steelseries.com/gaming-headsets/arctis-7

Retailer-sourced only (not checked against the maker):
- PULSE MIC-3000X4 headset condenser, "telescopic boom", omni, 20 Hz-20 kHz, 4-pin mini-XLR (bodypack), US$135.99. https://canary.camdentools.com/en-US/product/pulse-super-lightweight-headset-condenser-mic-with-telescopic-boom-C3-MP33910-EN_US
- Behringer BD440 cardioid condenser headset, "extendable mic boom", 80 Hz-16 kHz, TA3M mini-XLR, US$48.90. https://cswdepot.com/p/behringer-bd440-cardioid-condenser-microphone-headset-1815814

Not extendable (confirmed in the AT data/brief): AT BPHS2S boom per brief; BPHS1 is a fixed plastic stub plus gooseneck (svconline review). Rode NTH-Mic: 123 mm fixed, no extension described (inferred).
Inferred: a patent (US 8,948,418, Plantronics) covers telescoping booms on business headsets; irrelevant to this survey.

### (ii) Dual termination (USB and XLR on one head-worn unit)

**None found.** Searched "headset USB and XLR", "dual output headset", brand pages for Rode, Samson, Antlion, BEACN, Sony, Hollyland. Confirmed not-a-head-worn-mic examples that do have both: Shure MV7+ (USB-C + XLR, DSP on USB only), Samson Q9U, AT ATR2100x-USB, HyperX FlipCast, Rode PodMic USB. All are desk/handheld mics.
Closest head-worn: BEACN Headset (US$349) has USB-C (24-bit/96 kHz), 2.4 GHz wireless, Bluetooth and 3.5 mm TRRS analogue, but no XLR. AT ATH-M50xSTS and -USB are sold as two separate SKUs (XLR vs USB), not one unit.
Inferred workaround: a USB-C interface or a phone-capable XLR interface with an XLR broadcast headset, as the Mixlr guide suggests.

## Job 1: Rode and Sony

- **Rode NTH-100M**: qualifies. See data/headsets/rode-nth-100m.json. Analogue 3.5 mm TRRS only; no USB variant on Rode or B&H pages. Mic: omni, 20 Hz-20 kHz, max SPL 106 dB (datasheet). Price US$175.12 (B&H, Amazon.com).
- **Sony "izone H6"**: no product by that name exists in Sony's range. Inferred: INZONE H5 (wireless/3.5 mm gaming headset, launch US$149.99, about US$128 on Amazon per SoundGuys) matches the ~US$150 price. INZONE H9/H7/H3 are the other models; H6 is not listed in Sony's FAQ comparison. Excluded: gaming headset, boom mic described as bidirectional (H5), and Sony's help-guide spec page for the H5 gives no mic frequency response. For the sister models Sony publishes a narrowband figure (H9/H7: 100-8000 Hz electret, bi-directional). Sources: https://helpguide.sony.net/mdr/2976/v1/en/contents/TP1001123148.html , https://helpguide.sony.net/mdr/295960/v1/en/contents/TP1000670455.html , https://www.sony.co.uk/electronics/support/articles/00282678
- Sony ECM-322BMP is a bodypack head-worn mic, not a headset; ignore.

## Job 2: native-USB sweep

Written to data/headsets/: antlion-audio-modmic-usb-2, samson-deu1 (USB via dongle, not native), rode-nth-100m (job 1).

Observation: apart from the Audio-Technica STS-USB models (24-bit/96 kHz, covered elsewhere), no native-USB broadcast headset (headphones + published-spec mic) from any other brand was found. Native USB with a published spec is almost entirely add-on mics (ModMic) and gaming/streaming headsets.

## Rejected candidates

| Candidate | Why rejected | Confirmed or inferred |
|---|---|---|
| Sony INZONE H5 / H9 / H7 / H3 | Gaming headsets; H5 has no published mic response; H9/H7 mic 100-8000 Hz | Confirmed (Sony help guide); "H6 = H5" inferred |
| Hollyland Solidcom C1/C1 Pro/SE/SE Pro | Wireless full-duplex intercom headsets (DECT / 1.9 / 2.4 GHz), mic noise cancelling, no mic spec; USB-C is for charging | Confirmed from B&H/Thomann/CineD listings |
| BEACN Headset (US$349) | Native USB-C 24-bit/96 kHz, omni condenser, detachable boom, but heavy always-on-by-default Broadcast Voice DSP (compressor, gate, noise suppression) and no published mic frequency response/sensitivity; gaming/streaming positioning. Closest native-USB head-worn product otherwise. Whether the DSP can be fully bypassed was not found | Confirmed (BEACN page); DSP bypass unverified |
| Samson DE5/DEU1 | Kept as a borderline file; no headphones, dongle not native USB, stock unavailable at Samson | Confirmed |
| Antlion ModMic USB (original) | Superseded by USB 2; only refurbished stock; spec published (omni 50 Hz-20 kHz, uni 100 Hz-10 kHz, 16-bit/48 kHz) | Confirmed |
| Antlion ModMic Wireless / Uni 2+ | Wireless, and analogue respectively | Confirmed |
| SteelSeries Arctis family | Gaming, narrowband (100-6500 Hz to 100-10000 Hz), noise-cancelling bidirectional; only notable for the retractable mic | Confirmed (SteelSeries pages) |
| ECS WordCommander USB / USB-C | Speech-recognition headset, 50 Hz-5 kHz mic, DSP in built-in sound card | Confirmed (listing) |
| Daichi O2, Jedel SH-712, A4Tech FH320U, Aluratek USB headsets | Budget USB headsets, 50-1600 Hz to 100 Hz-10 kHz mics | Confirmed (listings) |
| Sennheiser PC 7/8 USB, Logitech H390/H540/H340/H570e, Jabra Evolve | Business/office or skipped brand | Per brief |
| GaiRen USB-C referee headsets | Sports-referee intercom earpieces | Confirmed |
| Samson Q9U, Q2U, Satellite, Shure MV7+, HyperX FlipCast/SoloCast, Rode PodMic USB, AT ATR2100x-USB | Desk or handheld mics, not head-worn (but relevant to the USB+XLR question) | Confirmed |
| DPA 4488/6066, Samson DE50x/DE10x/SE10x/SE60x, Point Source CO-8WD, W Audio, Behringer BD440, PULSE MIC-3000X4 | Wireless-bodypack head-worn mics (MicroLock, TA3F/TA4F, Hirose, 3.5 mm locking); no USB, no headphones, no podcast-headset positioning. DPA/PULSE/Behringer matter only for the extendable-boom answer | Confirmed |
| Yamaha YH-G01 | Gaming headset | Confirmed (Yamaha page title/description) |
| Yamaha HPH-250M (brief's "HBH250M"?) | Not assessed: not in this agent's assignment. Search shows electret boom mic, 20 Hz-20 kHz, ~US$150-309, analogue, detachable boom. Worth a follow-up by whichever agent owns Yamaha | Retailer-sourced, unverified |
| Heil Sound Pro Set | Analogue amateur-radio/PC headsets; no USB or XLR found | Retailer-sourced |

## Open items for a later pass

- Verify BEACN Headset DSP bypass and request a mic frequency response from BEACN.
- Verify Behringer BD440 and PULSE MIC-3000X4 "extendable/telescopic" claims on maker sites.
- Antlion ModMic USB 2 price conflict (US$99.95 vs US$79.96 maker price per gamingmics.com).
- Confirm "izone H6" identity with the author (Amazon listing/ASIN).
