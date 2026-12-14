# Arturia Spark — Reason Remote Codecs

Deprecated Reason Remote files for using the Arturia Spark drum controller with Reason. No longer in development; kept here as an archive.

The codecs and maps are my own work, written 2017–2023.

## How it works

Each section of the Spark has **its own codec and map**, so each one is a separate control surface in Reason. That means you can lock each section to a different device: for example, lock the Sequencer to Redrum's sequencer and the Drums to Kong to control the drum sounds.

| Folder | Surface(s) in Reason | What it controls |
|--------|----------------------|------------------|
| `Spark Drums/` | Arturia · Spark Drum 1 … Spark Drum 8 | The knobs for the 8 drum channels. There are 8 surfaces, one per channel, so each drum channel can be locked separately. Mapped for Redrum and Combinator. |
| `Spark Instrument/` | Arturia · Spark Instrument | The instrument knobs (Cutoff, Resonance, Aux 1–2, Panning, Volume). Mapped for Combinator, Thor, SubTractor, AudioRealism ABL2 / ABL3 and Robotic Bean Sequences. |
| `Spark Pads/` | Arturia · Spark Pads | The 8 pads. Mapped for Combinator, Redrum (drum mutes) and Peff Directre. |
| `Spark Sequencer/` | Arturia · Spark Sequencer | Transport and the 16 step buttons. Mapped for Redrum, Matrix, Thor and RPG-8. |

## Folder layout

- **`CURRENT` folders** (`Codecs/CURRENT…` and `Maps/CURRENT…`) hold the latest version of each codec and map: install these.
- **Dated folders** (`2017`, `2018`, `2021`) hold earlier versions, kept for reference.
- **`.png`** files are the surface pictures, one per codec.
- **`Remote - Spark ….numbers`** are the Numbers spreadsheets the maps were built from.
- `Spark Pads/` has only one version, so its files sit directly in the folder.

## Install

1. Copy the `.luacodec` and `.lua` files from each `Codecs/CURRENT…` folder, the `Spark Pads` `.luacodec` and `.lua`, and every `.png` (except `Spark Drums/Codecs/2017/Spark Drums.png`, which belongs to the old 2017 single Drums codec) to the `Remote/Codecs/Lua Codecs/Arturia/` folder.
2. Copy the `.remotemap` files from each `Maps/CURRENT…` folder and `Spark Pads.remotemap` to the `Remote/Maps/Arturia/` folder.
3. Restart Reason. In Preferences → Control Surfaces, add the surfaces you want manually (Manufacturer: Arturia) and set each one to the Spark's MIDI input and output.
4. Lock each surface to the device you want it to control: right-click the device, or use Options → Surface Locking.

On macOS the Remote folder is `~/Library/Application Support/Propellerhead Software/Remote/`; on Windows it's `%APPDATA%\Propellerhead Software\Remote\`.

## Licence

MIT — see `LICENSE`.
