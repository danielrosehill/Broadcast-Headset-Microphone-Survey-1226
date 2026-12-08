# USB vs XLR, processing, adapters and power (2026-12-08)

Tags: **[C]** confirmed (source number below), **[I]** inferred. "Model data" is `data/all.json`.

## Headline answers

1. **Yes, if the OS path is told to leave it alone.** No DSP was found on the A-T USB sets. Android needs `UNPROCESSED`; Windows needs raw mode or enhancements off.
2. **USB is not worse in principle. The analogue front end decides quality, not bit depth.** XLR wins for low-output dynamics (HMD, 0.4 mV/Pa), which need about 60 dB of clean gain.
3. **Prefer an OEM or class-compliant adapter with 48 kHz mic capture.** Bias, pinout and ADC vary, and independent mic measurements are scarce.
4. **XLR condensers need 48 V, TRRS electrets need bias, dynamics need nothing.**
5. **A-T ATH-M50xSTS-USB for phone and laptop; an XLR headset into the interface for best quality.** No unit does both.

## 1. Flat and unprocessed over USB?

**On-device DSP**
- BEACN Headset has default-on DSP, bypass unverified [C: `docs/findings-usb-and-booms.md`]. M50xSTS-USB: A/D at the boom, 44.1-96 kHz, 16/24-bit [C: 3]. No DSP is mentioned [C: 3], but the manual was not read in full, so absence is not proof [I].
- M20xSTS: no native USB. Its adapters give 16/24-bit, 48/96 kHz input "when using a conversion adapter" [C: `docs/findings-audio-technica.md`]. The ADC being in the adapter is [I].

**USB Audio Class.** A class-compliant device streams PCM, and processing exists only if firmware adds it or a Feature Unit exposes it [I]. Android's USB-C analogue adapter spec requires one ADC input channel [C: 6].

**Android**
- `VOICE_COMMUNICATION` takes "advantage of echo cancellation or automatic gain control" [C: 4]. Avoid.
- `VOICE_RECOGNITION`: noise suppression must not be on [C: 5]; the CDD adds 44.1/48 kHz and NR off by default (AGC off in 12.1) [C: 1]. Good, but not guaranteed flat [I].
- `UNPROCESSED`: no AGC, high-pass or echo cancellation, +/-10 dB over 100 Hz-7 kHz, SNR of at least 60 dB [C: 2]. If unsupported it "behaves like DEFAULT" [C: 4]. Check `AudioManager.PROPERTY_SUPPORT_AUDIO_SOURCE_UNPROCESSED` [C: 1].
- These rules cover the **built-in mic**. Whether a USB headset gets the same path depends on the phone's HAL [I]. Test with a tone at two levels.
- A recorder app should call `setAudioSource(UNPROCESSED)`, record 48 kHz PCM/WAV and avoid lossy codecs (the brief's voice-note app used one) [I].

**Windows.** Raw mode permits no AGC, NS or echo control, only linear EQ [C: 7]. Apps must request it. Otherwise untick enhancements per device ("Disable all enhancements") [C: 8]. Vendor layers (MaxxAudio, Dell Optimizer) can re-add processing and settings can reset [C: 9, user reports].

## 2. USB vs XLR

- **Bit depth is not the bottleneck.** 16-bit is about 96 dB of dynamic range and 24-bit about 144 dB in theory, while real analogue stages manage about 100-115 dB [I]. 96 kHz only adds ultrasonics; ASR and TTS use up to about 24 kHz [I].
- **The front end is.** The A-T electret is hot (5.96 mV/Pa, -44.5 dB [C: model data]), so a built-in ADC with its own preamp matches it well [I].
- **Low-output dynamics.** HMD 26-II and 300 PRO are 0.4 mV/Pa, BRH440M 0.45 [C: model data]. Speech at about 2 Pa gives about 0.8 mV, so roughly 55-60 dB of gain [I, arithmetic]. A cheap preamp at 60 dB can hiss; a good one (EIN near -128 dBu) is fine [I].
- **Cloudlifter CL-1:** about +25 dB before the preamp, powered by 48 V from the interface, not passed to the mic [C: 10]. Dynamics only; with a condenser headset it is pointless [C: 10].

## 3. TRRS headsets on USB adapters

- **Pinout:** CTIA is Android's mandatory standard; OMTP swaps Mic and Ground [C: 11].
- **Bias:** the Android jack spec has hosts supply 1.8-2.9 V [C: 11]. A TRRS mic is almost always an electret [I].
- **Dongle ADCs:** typical USB-C dongles list 48 kHz/16-bit mic input (StarTech: 94 dB SNR, manufacturer claim) [C: 12].
- **8-16 kHz limits:** not confirmed for any named dongle; the cheap-dongle reports are [I]. Run a sweep.
- **Measurements:** no Audio Science Review or RTINGS mic-input data found. Apple and Google dongle mic specs not found; treat as unknown.

## 4. Power, mapped to the model data

| Field | Models | Buyer needs |
|---|---|---|
| Phantom | AKG HSC 171/271, A-T BPHS2C/Ca, A-T M50xSTS (XLR), Beyerdynamic DT 297/797 PV, Sennheiser HME 27 | Interface with +48 V, or a battery phantom box |
| Bias | Beyerdynamic MMX 300 PRO, Rode NTH-100M, Samson DEU1, Yamaha HPH-250M, Sennheiser HME 26-II (P48 variant) | A TRRS jack or USB adapter; a plain XLR interface does not supply it [I] |
| No | AKG HSD, A-T BPHS1/2/2S, A-T M50xSTS-USB/WL, Antlion USB 2, DT 290, Sennheiser HMD/HMDC, Shure BRH | Nothing; USB units use bus power |
| n/p | A-T M20xSTS | Unpublished; bias via adapter [I] |

Phones give no 48 V, so an XLR condenser on a phone needs a battery phantom box or a bus-powered USB-C interface [I].

## 5. Verdict

- **Phone and laptop:** M50xSTS-USB, the only native-USB model here with a published mic spec. Use `UNPROCESSED`, 48 kHz WAV and Windows enhancements off [I].
- **Best quality:** an XLR headset into the existing interface: HME 27 or BPHS2C for condensers; a dynamic HMD plus a Cloudlifter if you prefer one [I].

## Sources

1. https://android.googlesource.com/platform/compatibility/cdd/+/refs/tags/android-mainline-12.0.0_r98/5_multimedia/5_4_audio-recording.md
2. https://android.googlesource.com/platform/compatibility/cdd/+/refs/tags/android-9.0.0_r9/5_multimedia/5_11_unprocessed-audio.md
3. https://www.audio-technica.com/en-us/ath-m50xsts ; https://docs.audio-technica.com/all/ATH-M50xSTS-USB-UM-EN.pdf (not read in full)
4. https://developer.android.com/reference/android/media/MediaRecorder.AudioSource
5. https://source.android.com/docs/core/audio/implement-pre-processing
6. https://source.android.com/docs/core/interaction/accessories/headset/usb-adapter
7. https://learn.microsoft.com/windows-hardware/drivers/audio/audio-signal-processing-modes
8. https://support.microsoft.com/topic/disable-audio-enhancements-0ec686c4-8d79-4588-b7e7-9287dd296f72
9. https://forum.audacityteam.org/t/windows-11-disable-audio-enhancements/116274
10. https://www.sweetwater.com/insync/mic-booster-shootout/ ; https://www.bhphotovideo.com/c/product/1177578-REG/cloud_microphones_cl_1_cloudlifter_mic_activator.html
11. https://source.android.com/devices/accessories/headset/jack-headset-spec ; https://source.android.com/docs/core/interaction/accessories/headset/plug-headset-spec
12. https://www.mouser.com/datasheet/3/6177/1/usbcaudio2_datasheet.pdf ; https://www.newegg.com/cubilux-c235zhs/p/231-01JR-003K2
