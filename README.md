# Sim2Shoe simulation viewer

Viewer for simulated episodes of a shoe-worn IMU and microphone (Field Rec v2 clip),
Technische Hochschule Lübeck.

## Open

Clone or download the repository and open `index.html` in a browser by double-click. The page and its
data are in that one file. Only the IBM Plex web fonts load from Google Fonts; without a connection
the page uses system fonts.

| Key | Action |
|---|---|
| Space | play / pause |
| ← → | previous / next scenario |
| A | auto-advance on / off |
| T | light / dark |
| F | full screen |

For a still frame, open the browser console and run `sim2shoe.show(scenario, seconds)` with a
zero-based scenario index, for example `sim2shoe.show(2, 4.0)` (running on grass).

## What is shown

All signals are simulated. Body and foot motion come from motion-capture trials; the sensor clip,
contact shocks, IMU chain (104 Hz, ±8 g, ±1000 °/s) and microphone path (16 kHz, 4-bit IMA ADPCM)
come from the Sim2Shoe simulator. The model output is the two-stage activity recogniser trained on
simulated data only. In scenarios 2, 5 and 10 (stairs) the model is wrong; they are shown unchanged.

## Contents

| Path | Content |
|---|---|
| `index.html` | the viewer, with the episode data inlined |
| `data/episodes.json` | the same 12 episodes as JSON, one object per episode |

Numbers in `episodes.json` are stored as scaled integers: accelerometer in mg (`acc`), gyroscope in
0.1 °/s (`gyr`), positions in mm (`x`, `z`, `cx`, `cz`, `body`), angles in 0.1° (`pitch`, `shank`).
`activity` indexes Sitting, Standing, Walking, Stairs up, Stairs down, Running. `mel` is a base64
string of 8-bit log-mel frames (40 bands, hop 256 at 16 kHz). `pred` lists the model output as
(time in s, class, probability), `swings` the step estimates from the simulated IMU as
(time in s, height change in m, length in m).

## Acknowledgement

The data used in this project was obtained from mocap.cs.cmu.edu.
The database was created with funding from NSF EIA-0196217.

The TH Lübeck logo and house colour (#e4003a) are those of Technische Hochschule Lübeck, taken from
th-luebeck.de.
