# Speaker Calibrator for Max

**Level-match, time-align and voice-match a multichannel speaker system in one minute, using nothing but Max 9 and your iPhone.**

Put your iPhone at the listening position and press **CALIBRATE**. The patch plays pink noise through each speaker in turn, listens through the iPhone's microphone (via Apple's Continuity), and tells you, for every speaker:

- **Gain**: how much to turn it down so that all speakers arrive at the same level,
- **Delay**: how much to delay it so that all speakers arrive at the same time,
- **EQ**: up to four parametric filters (frequency, gain, Q) that make it sound like the others.

The correction is applied inside Max straight away, so you can hear it. A **VERIFY** pass measures again with the correction on and fine-tunes the gains until every speaker is within ±0.5 dB. **EXPORT** saves the values as a text file that you can copy into your DSP, amplifier or mixer.

No measurement microphone, no extra hardware, no third-party software: one Max patch and one JavaScript file.

---

## Why an iPhone is good enough

An iPhone microphone is not a calibrated measurement microphone, and its frequency response is not flat. This tool is designed around that:

- **Gains are relative.** Every speaker is measured by the same microphone in the same spot, so the microphone's own colouration is identical in every measurement and cancels out when the speakers are compared.
- **Delays come from geometry, not from the measurement.** Continuity adds a wireless latency that is not stable enough to time-align speakers. You enter each speaker's distance from the listening position and the delay is computed as `(max distance − distance) / 343 m/s`, which is more accurate than measuring it with a wireless microphone.
- **EQ matches the speakers to each other, not to a "flat" target.** Each speaker's response is compared with the **median** response of all the speakers. Correcting the difference makes the speakers sound alike without imposing the iPhone's own response on them. Using the median means that one speaker with a strong room resonance does not skew the reference for the others.
- **Conservative filters.** At most 4 filters per speaker, between 63 Hz and 8 kHz. Cuts go down to −9 dB and boosts are limited to +3 dB, because deep dips are usually room cancellations that EQ cannot fix. Bands with a poor signal-to-noise ratio are ignored.

## Requirements

- **Max 9** (uses the `[v8]` JavaScript object; `[js]` also works, see Troubleshooting)
- A Mac running **macOS 14 Sonoma or later**
- An **iPhone** signed in with the same Apple ID, with Wi-Fi and Bluetooth turned on
- A **multichannel audio interface / DAC** connected to your amplifiers or active speakers (up to 8 outputs)

## Files

| File | What it is |
|---|---|
| `SpeakerCalibrator.maxpat` | The user interface and the audio engine (sub-patch `[p engine]`) |
| `calib.js` | Analysis and calculations (`[v8 calib.js]`) |

Keep both files **in the same folder**.

## Quick start

1. **Open** `SpeakerCalibrator.maxpat` and click the audio settings button (`; dsp open`):
   - **Input Device**: *iPhone Microphone*
   - **Output Device**: your multichannel DAC

   If Max will not accept two different devices, open **Audio MIDI Setup**, create an **Aggregate Device** containing your DAC and the iPhone, tick **Drift Correction** for the iPhone, and select the aggregate device as both input and output.
2. **Set the iPhone's Mic Mode to *Standard***: Control Center → Mic Mode. *Voice Isolation* would filter out the test noise.
3. **Describe your speakers.** For each one, tick **Active**, enter its **DAC output** number and its **distance in metres** from the listening position. Measure the distances with a tape measure: the delays are computed from them.
4. **Place the iPhone** at the listening position, at ear height. Hold it still with the bottom edge (where the microphone is) pointing up. Keep the room quiet.
5. **Set the level.** Start with *Test level* at −20 dBFS and your amplifier turned down, then raise the volume until the pink noise is clearly audible (around 75 dB SPL at the centre). The *iPhone input* meter should move.
6. **Press CALIBRATE.** You will hear 2 s of silence, used to measure the background noise, then 3 s of pink noise per speaker. The proposal appears next to each speaker, for example:

   ```
   Gain:-3.5dB  Delay:3.21ms  EQ: 157Hz/-4.1dB/Q4.32
   ```
7. **Press VERIFY.** The system is measured again with the correction applied, and the gains are refined. Repeat until the status bar says **"Verify OK"**.
8. **Press EXPORT** to save a text report with gain, delay and PEQ filters (Hz, dB, Q) for each speaker.
9. **Save the patch** (Cmd+S) so that it remembers your speaker setup.

## Controls

| Button | What it does |
|---|---|
| **calibrate** | Measures all active speakers and computes gain, delay and EQ |
| **verify** | Measures again with the correction on, then refines the gains |
| **bypass** | Turns the correction off, so you can compare |
| **apply** | Turns the correction back on |
| **export** | Saves the report as a text file |
| **stop** | Stops a measurement in progress |

## How it works

```
pink noise ──► gate (one speaker at a time) ──► gain ──► delay ──► cascade~ (PEQ) ──► dac~
                                                                                      │
iPhone mic (Continuity) ──► adc~ ──► record~ ──► calib.js analysis ◄──────────────────┘
```

For each speaker, `calib.js`:

1. discards the first 0.8 s of the recording, to allow for the Continuity latency, and analyses the rest with an 8192-point FFT (Welch average, Hann window);
2. sums the spectrum into 1/3-octave bands from 50 Hz to 16 kHz;
3. computes the **level** in the 500 Hz – 2 kHz range and the **signal-to-noise ratio** against the background-noise recording;
4. normalises each speaker's curve, takes the **median** across speakers as the reference, and designs the **peaking filters** (RBJ biquads) with a greedy algorithm. Each step picks the largest deviation, estimates its width to set the Q, applies the filter and recomputes what remains;
5. sets the **gains** so that every speaker matches the quietest one after EQ. Speakers are only ever turned down, never up.

Warnings shown in the results:

- `low_SNR`: raise the level or reduce the background noise.
- `input_clipping`: lower the level.
- `missing_distance`: enter the speaker's distance.

## Limitations

- The EQ makes the speakers **match each other**. It does not make them flat in absolute terms; that would need a calibrated measurement microphone.
- It measures a **single position**. Results are best for one listening spot.
- The filter coefficients depend on the sample rate. **If you change the sample rate, calibrate again.**
- Up to **8 speakers** in the current patch.
- No subwoofer crossover or phase alignment (yet).

## Troubleshooting

- **The `[v8]` object reports an error**: open `[p engine]` and replace `v8 calib.js` with `js calib.js`. The script is written so that it runs in both.
- **The iPhone does not show up as an input**: check that the iPhone is unlocked and nearby, that both devices use the same Apple ID, and that Wi-Fi and Bluetooth are on. Then reopen the audio settings.
- **`low_SNR` warnings**: raise the amplifier volume (not only the test level), and switch off fans and air conditioning while measuring.
- **The report**: double-click the `[text]` object inside `[p engine]` to see the last report. It is also printed in the Max Console.

## Roadmap

- Multiple measurement positions averaged together
- Microphone calibration file support, for an absolute target curve
- Subwoofer crossover and phase alignment
- Export presets for common DSPs (Equalizer APO, CamillaDSP, miniDSP)

Contributions and test reports are welcome. Please open an issue or a pull request.

## License

[MIT](LICENSE)
