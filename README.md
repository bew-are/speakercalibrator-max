# Speaker Calibrator for Max

**Level-match, time-align and voice-match a multichannel speaker system in one minute, with Max 9 and a microphone placed at the listening position.**

Place a microphone at the listening position and press **CALIBRATE**. The microphone can be a measurement mic, any USB or interface mic, or even an iPhone used as a Mac microphone through Continuity. The patch plays pink noise through each speaker in turn, listens through the microphone, and tells you, for every speaker:

- **Gain**: how much to turn it down so that all speakers arrive at the same level,
- **Delay**: how much to delay it so that all speakers arrive at the same time,
- **EQ**: up to four parametric filters (frequency, gain, Q) that make it sound like the others.

The correction is applied inside Max straight away, so you can hear it. A **VERIFY** pass measures again with the correction on and fine-tunes the gains until every speaker is within ±0.5 dB. **EXPORT** saves the values as a text file that you can copy into your DSP, amplifier or mixer.

No third-party software: one Max patch and one JavaScript file.

---

## Why it works with almost any microphone

You do not need a calibrated measurement microphone. The method is designed so that the microphone's own characteristics drop out:

- **Gains are relative.** Every speaker is measured by the same microphone in the same spot, so the microphone's own colouration is identical in every measurement and cancels out when the speakers are compared.
- **Delays come from geometry, not from the measurement.** Without a loopback reference the input latency is unknown, and with wireless microphones it is not even stable. You enter each speaker's distance from the listening position and the delay is computed as `(max distance − distance) / 343 m/s`.
- **EQ matches the speakers to each other, not to a "flat" target.** Each speaker's response is compared with the **median** response of all the speakers. Correcting the difference makes the speakers sound alike without imposing the microphone's own response on them. Using the median means that one speaker with a strong room resonance does not skew the reference for the others.
- **Conservative filters.** At most 4 filters per speaker, between 63 Hz and 8 kHz. Cuts go down to −9 dB and boosts are limited to +3 dB, because deep dips are usually room cancellations that EQ cannot fix. Bands with a poor signal-to-noise ratio are ignored.

The one thing the microphone must **not** do is change its own gain while measuring (automatic gain control, compression, noise suppression). See [Choosing a microphone](#choosing-a-microphone).

## Requirements

- **Max 9** (uses the `[v8]` JavaScript object; `[js]` also works, see Troubleshooting)
- A **multichannel audio interface / DAC** connected to your amplifiers or active speakers (up to 8 outputs)
- A **microphone** at the listening position (see below)

## Choosing a microphone

| Microphone | Notes |
|---|---|
| **Measurement microphone** (USB, or XLR into an audio interface) | Best choice: omnidirectional, flat and free of any processing. |
| **Any other USB or interface microphone** | Works, as long as it has no automatic gain or noise reduction. An omnidirectional mic is preferable. |
| **iPhone via Continuity** (macOS 14 or later, same Apple ID, Wi-Fi and Bluetooth on) | Works as a quick option. Set **Mic Mode** to **Wide Spectrum** (Control Center → Mic Mode). The other modes apply voice processing that can alter levels or filter out the test noise. Apple does not document exactly what processing each mode applies, so always run **VERIFY** to confirm the result. |

## Files

| File | What it is |
|---|---|
| `SpeakerCalibrator.maxpat` | The user interface and the audio engine (sub-patch `[p engine]`) |
| `calib.js` | Analysis and calculations (`[v8 calib.js]`) |

Keep both files **in the same folder**.

## Quick start

1. **Open** `SpeakerCalibrator.maxpat` and click the audio settings button (`; dsp open`):
   - **Input Device**: your microphone (input 1)
   - **Output Device**: your multichannel DAC

   If the microphone and the DAC are different devices and Max will not accept both, open **Audio MIDI Setup**, create an **Aggregate Device** containing both, tick **Drift Correction** for the microphone, and select the aggregate device as both input and output.
2. **Describe your speakers.** For each one, tick **Active**, enter its **DAC output** number and its **distance in metres** from the listening position to the speaker (roughly to the tweeter). Measure the distances with a tape measure: the delays are computed from them.
3. **Place the microphone** at the listening position, at ear height, pointing up, and keep it still. Keep the room quiet.
4. **Set the level.** Start with *Test level* at −20 dBFS and your amplifier turned down, then raise the volume until the pink noise is clearly audible (around 75 dB SPL at the listening position). The *Mic input* meter should move.
5. **Press CALIBRATE.** You will hear 2 s of silence, used to measure the background noise, then 3 s of pink noise per speaker. The proposal appears next to each speaker, for example:

   ```
   Gain:-3.5dB  Delay:3.21ms  EQ: 157Hz/-4.1dB/Q4.32
   ```
6. **Press VERIFY.** The system is measured again with the correction applied, and the gains are refined. Repeat until the status bar says **"Verify OK"**.
7. **Press EXPORT** to save a text report with gain, delay and PEQ filters (Hz, dB, Q) for each speaker.
8. **Save the patch** (Cmd+S) so that it remembers your speaker setup.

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
microphone ──► adc~ ──► record~ ──► calib.js analysis ◄───────────────────────────────┘
```

For each speaker, `calib.js`:

1. discards the first 0.8 s of the recording, to allow for the input latency, and analyses the rest with an 8192-point FFT (Welch average, Hann window);
2. sums the spectrum into 1/3-octave bands from 50 Hz to 16 kHz;
3. computes the **level** in the 500 Hz – 2 kHz range and the **signal-to-noise ratio** against the background-noise recording;
4. normalises each speaker's curve, takes the **median** across speakers as the reference, and designs the **peaking filters** (RBJ biquads) with a greedy algorithm. Each step picks the largest deviation, estimates its width to set the Q, applies the filter and recomputes what remains;
5. sets the **gains** so that every speaker matches the quietest one after EQ. Speakers are only ever turned down, never up.

Warnings shown in the results:

- `low_SNR`: raise the level or reduce the background noise.
- `input_clipping`: lower the level.
- `missing_distance`: enter the speaker's distance.

## Limitations

- The EQ makes the speakers **match each other**. It does not make them flat in absolute terms; that would need a calibrated microphone and its calibration file.
- It measures a **single position**. Results are best for one listening spot.
- Microphones with automatic gain control or noise suppression can distort the level measurement. Use VERIFY to check.
- The filter coefficients depend on the sample rate. **If you change the sample rate, calibrate again.**
- Up to **8 speakers** in the current patch.
- No subwoofer crossover or phase alignment (yet).

## Troubleshooting

- **The `[v8]` object reports an error**: open `[p engine]` and replace `v8 calib.js` with `js calib.js`. The script is written so that it runs in both.
- **The microphone does not show up as an input**: check that it is connected and selected in the audio settings. For an iPhone via Continuity, the iPhone must be unlocked and nearby, use the same Apple ID as the Mac, and have Wi-Fi and Bluetooth on.
- **`low_SNR` warnings**: raise the amplifier volume (not only the test level), and switch off fans and air conditioning while measuring. With an iPhone, check that Mic Mode is set to Wide Spectrum.
- **The report**: double-click the `[text]` object inside `[p engine]` to see the last report. It is also printed in the Max Console.

## Roadmap

- Automatic microphone check (detects automatic gain control before calibrating)
- Multiple measurement positions averaged together
- Microphone calibration file support, for an absolute target curve
- Subwoofer crossover and phase alignment
- Export presets for common DSPs (Equalizer APO, CamillaDSP, miniDSP)

Contributions and test reports are welcome. Please open an issue or a pull request.

## License

[MIT](LICENSE)
