# Sim2Shoe simulation viewer

Screens for the Sim2Shoe project: simulated episodes of a shoe-worn IMU and microphone (Field Rec v2
clip), the same layout for real recordings with the clip, and a loop that explains the pipeline.
Technische Hochschule Lübeck.

## Open

Clone or download the repository. For the exhibit, double-click `start_screens.bat`: it opens the
simulation full screen on the main monitor and the recorded data on the second monitor (Microsoft Edge
in kiosk mode; close each screen with Alt+F4). `start_screens.bat pipeline` puts the pipeline loop on
the second monitor instead. If the second screen is not 1920 px wide to the right of the main one,
change `SECOND_X` at the top of the script.

Each page also opens on its own by double-click. The pages need no internet connection: data, photo
and fonts are inside the files. They start in the dark theme, keep the screen awake while visible and
hide the mouse pointer after three seconds without movement.

| Page | Content | Suggested screen |
|---|---|---|
| `index.html` | 12 simulated episodes: whole body from motion capture, instrumented shoe, simulated IMU and microphone, model output | screen 1 |
| `recorded.html` | 7 real recordings with the clip in the same layout: clip path reconstructed from the IMU, micro-vibration at rest, model output | screen 2 |
| `pipeline.html` | loop through the six pipeline steps, 16 s each, with the figures in `figures/` | screen 2, alternative |

| Key | Action |
|---|---|
| Space | play / pause |
| ← → | previous / next scenario, recording or step |
| A | auto-advance on / off (viewer pages) |
| T | light / dark (viewer pages) |
| F | full screen |

For a still frame in a viewer page, open the browser console and run `sim2shoe.show(index, seconds)`
with a zero-based index, for example `sim2shoe.show(2, 4.0)` (running on grass).

## What is shown

`index.html`: all signals are simulated. Body and foot motion come from motion-capture trials; the
sensor clip, contact shocks, IMU chain (104 Hz, ±8 g, ±1000 °/s) and microphone path (16 kHz, 4-bit
IMA ADPCM) come from the Sim2Shoe simulator. The model output is the two-stage activity recogniser
trained on simulated data only. The twelve scenes are selected examples in which the model recognises
the activity in at least 90 % of the windows; on 1,000 simulated validation episodes its balanced
accuracy is 94 %.

`recorded.html`: recordings of 22 Nov 2026 with one wearer, a high-top safety shoe and the clip on the
right lateral collar, firmware range ±2 g / ±500 °/s. The clip path comes from zero-velocity inertial
navigation between steps; because hard impacts saturate ±2 g, the stair heights are biased (stairs up
too steep, stairs down too flat). Raw audio is not included, only the 8-bit mel spectrogram frames. The
model was trained on simulated data only, but these recordings were used during development to check
the simulator, so they are not an independent test and the page shows no accuracy figure.

`pipeline.html`: motion capture, virtual shoe and clip, signal synthesis, domain randomisation,
training and recognition. Every figure is drawn from the pipeline's own data; the training curve and
the histograms are on simulated data.

## Contents

| Path | Content |
|---|---|
| `index.html`, `recorded.html` | the viewer pages, data, photo and fonts inlined |
| `pipeline.html`, `figures/*.png` | the pipeline loop and its six figures (1600 × 1000 px) |
| `start_screens.bat` | opens two pages full screen, one per monitor |
| `LICENSE-fonts.txt` | licence of the embedded IBM Plex fonts (SIL Open Font License 1.1) |
| `data/episodes.json` | the 12 simulated episodes |
| `data/recordings.json` | the 7 recordings, derived data only |

Numbers in the JSON files are stored as scaled integers: accelerometer in mg (`acc`), gyroscope in
0.1 °/s (`gyr`), positions in mm (`x`, `z`, `cx`, `cz`, `body`, `px`, `pz`), angles in 0.1° (`pitch`,
`shank`). `activity` indexes Sitting, Standing, Walking, Stairs up, Stairs down, Running. `mel` is a
base64 string of 8-bit log-mel frames (40 bands, hop 256 at 16 kHz). `pred` lists the model output as
(time in s, class, probability), `swings` the step estimates from the IMU as (time in s, height change
in m, length in m). In `recordings.json`, `stances` lists (start s, end s, path position m, height m)
and `micro` the acceleration energy above the clip's measured noise floor in dB for six bands from
0.4 to 52 Hz.

## Acknowledgement

The data used in this project was obtained from mocap.cs.cmu.edu.
The database was created with funding from NSF EIA-0196217.

The TH Lübeck logo and house colour (#e4003a) are those of Technische Hochschule Lübeck, taken from
th-luebeck.de.
