# Voice Box

**A touch-controlled instrument for live vocals**  
Nadezhda Khalid, IDMT 2026  
Sample bank tuned to A4 = 432 Hz

**[Download Voice Box for Max 9 on macOS](https://github.com/nadyaviaproxy/voice-box/releases/download/v1.0.0/Voice-Box-1.0.0.zip)**<br>
Includes the patch, samples and the GTSinger model by [Shuoyang Jasper Zheng](https://huggingface.co/shuoyang-zheng/jaspers-rave-models)

Voice Box is a digital musical instrument that records live vocals and lets the performer play back fragments of each phrase by touch. Finger position on the touch panel determines which fragments play, and pressure controls how quickly they repeat.

![Voice Box with its clear acrylic enclosure, resistive touch panel, two SoftPot strips and key switches](docs/finished-box-overview.jpg)

## How it works

Max alternates between two recording buffers so that one phrase remains playable while the next is analysed. FluCoMa splits each phrase into fragments and measures their spectral centroid (brightness) and spectral flatness (how tonal or noise-like they sound). The patch uses these measurements to group fragments by timbre on a two-dimensional map.

A slider blends the recorded fragments with versions reconstructed by the GTSinger model. The patch also plays seven samples made from earlier vocal recordings. The A4 = 432 Hz tuning reference applies only to these samples and leaves the pitch of the microphone signal and neural output unchanged.

## Set up the patch

This version uses Max 9 on macOS and the Core ML build of the neural model. The [neural_tilde installation notes](https://github.com/jasper-zheng/neural_tilde) specify macOS 15 or later for Core ML.

1. Extract [Voice-Box-1.0.0.zip](https://github.com/nadyaviaproxy/voice-box/releases/download/v1.0.0/Voice-Box-1.0.0.zip). Keep the three Max patches, `vbs432-analysis.js`, `Samples` and both GTSinger files together.
2. Install [Max 9](https://cycling74.com/products/max-9) with [Ableton DSP for Max](https://docs.cycling74.com/userguide/abl/), [FluCoMa](https://learn.flucoma.org/), [Data Knot](https://github.com/rconstanzo/data-knot) and [neural_tilde](https://github.com/jasper-zheng/neural_tilde/releases). Restart Max after installing the packages.
3. Open `Voice Box MAIN PATCH.maxpat` in Max. The patch opens in Presentation Mode. Use headphones and start with the output volume low.

The standard **Code → Download ZIP** and a Git clone contain the source files only. For either of those, copy both files below from the complete download into the folder containing the main patch before opening Max.

- `gtsinger_b2048_r44100_z16_noncausal.pte`
- `gtsinger_b2048_r44100_z16_noncausal.json`

### Audio setup

![Max Presentation Mode with the timbre map on the left and recording, playback and timing controls on the right](docs/presentation.png)

Select your microphone on input 1 and headphones on outputs 1 and 2 in Max. In the patch, choose **Microphone 1**, turn on **Audio** and set **Mic Threshold** just above the room noise.

Click **Start live** and sing a short phrase. Playback starts when the first map is ready. You can use the mouse to select fragments on the map and the on-screen sliders to adjust the radius, repetition rate and neural blend.

## Sync with Strudel

In Max, enable `to Max 1` in MIDI Setup. In the patch, choose **Strudel MIDI clock** under **Repeat Timing**, then select `to Max 1` under **MIDI Clock Input**. If the port is missing, click **Refresh MIDI ports**.

For a pattern with four beats per cycle, add this line to your Strudel code and run it alongside your music.

```js
$: midicmd("clock*96").midi("to Max 1")
```

Allow MIDI access in your browser when prompted. The **Incoming clock** indicator in Max should flash. If playback is paused, click **Play** in Max. The clock sends timing pulses only.

Strudel sends 96 pulses per cycle, which Max counts as four beats of 24 pulses each. The **Fragment Trigger Rate** slider selects 1, 2, 4, 8 or 16 fragment starts per beat. To use the patch without Strudel, select **Free** or **Typed BPM**.

[Strudel MIDI documentation](https://strudel.cc/learn/input-output/)

## Troubleshooting

- **The map stays blank.** Check the input meter, microphone routing and threshold. Try **Test noise** at low output volume to check capture independently of the microphone.
- **The map has points but the fragments are silent.** Check **Play**, move the circle over a point, select **Free** and move the blend fully left.
- **The neural layer is silent.** Check the Max Console for errors from `neural.live~`. Confirm that both Core ML files are beside the main patch, then reopen it.
- **The samples are silent.** Check **Sample Volume**, enable the sample layer and stay over fragments for five seconds. Keep all seven WAV files directly inside `Samples/`.

## Project files

| File | Purpose |
| --- | --- |
| [`Voice Box MAIN PATCH.maxpat`](Voice%20Box%20MAIN%20PATCH.maxpat) | Open this patch in Max. It handles recording, mapping, timing and the audio mix. |
| [`Fragments [subpatch].maxpat`](Fragments%20%5Bsubpatch%5D.maxpat) | Plays fragments of the live recording. |
| [`Samples [subpatch].maxpat`](Samples%20%5Bsubpatch%5D.maxpat) | Plays the prepared vocal samples using Data Knot. |
| [`vbs432-analysis.js`](vbs432-analysis.js) | Coordinates capture, FluCoMa analysis and map updates. |
| [Samples](Samples/) | Seven vocal samples tuned to A4 = 432 Hz. |

The seven files in sample slot order are `drone-1.wav`, `drone-2.wav`, `drone-sweep.wav`, `blip.wav`, `low-blip.wav`, `clicky.wav` and `choir.wav`.

## Credits

- [Max 9](https://cycling74.com/products/max-9) by Cycling ’74 and [Ableton DSP for Max](https://docs.cycling74.com/userguide/abl/) (`abl.device.reverb~`)
- [FluCoMa](https://www.flucoma.org/) by the Fluid Corpus Manipulation team
- [Data Knot](https://github.com/rconstanzo/data-knot) by Rodrigo Constanzo (`dk.concatplayer~`)
- [neural_tilde](https://github.com/jasper-zheng/neural_tilde) by Shuoyang Zheng (`neural.live~`)
- [RAVE](https://doi.org/10.48550/arXiv.2111.05011) by Antoine Caillon and Philippe Esling (2021)
- [GTSinger RAVE model](https://huggingface.co/shuoyang-zheng/jaspers-rave-models) by Shuoyang Jasper Zheng, [CC BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/)
- [GTSinger singing corpus](https://arxiv.org/abs/2409.13832) by Zhang et al. (2024)
- [Strudel](https://strudel.cc/) for live coding and optional MIDI clock synchronisation

## Copyright and reuse

© 2026 Nadezhda Khalid. All rights reserved in the original Voice Box code, recordings, photographs and documentation. Please contact the author for permission to reuse this material.

Third-party software, models, datasets and designs remain subject to their respective licences. The [GTSinger RAVE model](https://huggingface.co/shuoyang-zheng/jaspers-rave-models) and its matching Core ML metadata are included unchanged in the complete download. © 2025 Shuoyang Jasper Zheng, [CC BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/). The model is for non-commercial use. Obtain consent before generating anyone’s singing voice.
