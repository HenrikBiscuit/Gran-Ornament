# Gran Ornament

<p align="center">
  <img src="docs/images/rev1-lit.jpg" alt="The finished Rev 1 ornament: a green 3D-printed Christmas tree with a glowing photo panel" width="560">
</p>

A small, rechargeable, two-sided LED Christmas ornament. Twenty warm-white LEDs in seven channels (three rows per side and a shared star) play slow and calm light: steady high or low, a slow breath, or a flickering candle. One button turns it on, it fades in and out, switches itself off after four hours, and sleeps quietly between Christmases.

It lives in a 3D-printed tree with a photo on each side. The photos are lithophanes: thin printed panels where the picture appears when light shines through them.

Designed and built in Denmark. This repository is the open build log: hardware, firmware, and the notes behind the decisions.

> **Status:** ✅ Rev 1 works. The boards were made and assembled by JLCPCB, and they do what they were designed to do.

<p align="center">
  <img src="docs/images/rev1-demo.webp" alt="Pressing the button switches the ornament on, then it is turned to show both sides" width="480">
</p>
<p align="center"><em>One press on the button and it lights up, with a different photo on each side.</em></p>

## What went into it

- **Electronics:** a two-sided KiCad board with USB-C charging, LiPo protection and a regulator that draws about 25 nA, assembled by JLCPCB.
- **Firmware:** C++17 on an STM32G030. Seven 12-bit PWM channels, a candle flicker made from Perlin-style noise, battery measurement, and Standby between uses.
- **Testing:** the logic is kept separate from the hardware, so it runs in GoogleTest on a PC. CI builds, lints and tests every push.
- **Enclosure:** a [3D-printed tree](mechanical/) with a lithophane on each side.
- **Decisions:** the reasoning, measurements and mistakes are written down in the [design decisions](docs/design-decisions.md) and the [bring-up log](docs/bring-up/README.md).

## The board

| | Off | On |
|---|---|---|
| **Component side** | <img src="docs/images/rev1-pcb-components.jpg" alt="Component side of the Rev 1 board with the battery connected, LEDs off" width="360"> | <img src="docs/images/rev1-pcb-components-lit.jpg" alt="Component side with its ten LEDs lit" width="360"> |
| **LED side** | <img src="docs/images/rev1-pcb-leds.jpg" alt="LED side of the Rev 1 board, LEDs off" width="360"> | <img src="docs/images/rev1-pcb-leds-lit.jpg" alt="LED side with its ten LEDs lit" width="360"> |

The Rev 1 board as it came from assembly, still in its frame. The tree snaps out of it. Almost all the electronics sit in the trunk, and each side has ten LEDs. The pin header on the left is for programming.

## Using it

| Do this | What happens |
|---|---|
| Press the button | It fades in, in the mode it had last time (high if the battery has been disconnected) |
| Short press | Next mode: high → low → breathe → candle |
| Hold for 1.5 s | It fades out and switches off |
| Leave it on | It fades out and switches off by itself after 4 hours |
| Battery runs low | It fades out, pulses softly three times ("charge me") and switches off |
| Charge | USB-C |

The firmware evens out the brightness as the battery drains, down to the 3.6 V cutoff.

## What's in here

| Folder | Contents |
|---|---|
| [`hardware/`](hardware/) | KiCad project, datasheet links, fabrication outputs (Gerbers, BOM, CPL). Each ordered revision is a [Release](../../releases), e.g. [`hw-v1`](../../releases/tag/hw-v1) |
| [`firmware/`](firmware/) | STM32G030 firmware. How to build, test and lint: [`firmware/README.md`](firmware/README.md) |
| [`firmware/tests/`](firmware/tests/) | Host-side GoogleTest tests for the firmware logic, run in CI and by the pre-push gate |
| [`mechanical/`](mechanical/) | The 3D-printed tree: print files, CAD sources and how to make the photo panels |
| [`docs/`](docs/) | Design decisions, power budget, pinout, bring-up notes, images |
| [`CHANGELOG.md`](CHANGELOG.md) | What changed, per hardware and firmware version |

## Key parts (Rev 1)

| Function | Part | Notes |
|---|---|---|
| MCU | STM32G030F6P6 | Cortex-M0+, 64 MHz, 32 KB flash, 8 KB RAM, TSSOP-20 |
| LEDs | 20 × XL-1608WWC-06 | Warm white, 1608 metric (0603 imperial) |
| Charger | MCP73831 (SOT-23-5) | Linear single-cell Li-ion/LiPo charger, 4.20 V variant, 100 mA, USB-C input |
| Protection | DW01A + FS8205A | Over-discharge, over-charge and over-current protection on the board |
| Regulator | TPS7A0233 | 3.3 V LDO, ~25 nA quiescent current |
| Button | Alps SKRTLAE010 | Side-push SMD tact switch |
| Battery | Single-cell LiPo, 250 mAh | 502030 cell, on a 2-pin connector |

Full design rationale: [`docs/design-decisions.md`](docs/design-decisions.md)

## Design goals

1. **Works next Christmas.** Every choice favours longevity: deep sleep, over-discharge protection, a battery that survives 11 months in a box.
2. **Calm light.** High-resolution, flicker-free PWM. Nothing jumpy, nothing "disco".
3. **Safe to hang where children and pets are.** LiPo safety and robustness are requirements.
4. **Buildable by one or two people** in batches of about 150.

## Roadmap

- [x] Initial KiCad schematic
- [x] Dev board bring-up: PWM on all 7 channels, button, Standby and wake
- [x] Light modes: high, low, breathe, candle
- [x] Battery measurement, brightness compensation and low-battery cutoff (DD-011)
- [x] Fade in and out when switching on and off
- [x] PCB layout and fabrication files (Rev 1)
- [x] Rev 1 boards built, assembled and working
- [ ] Measure Standby current on the dev board
- [ ] Gamma-corrected brightness (smooth fades at the dim end)
- [ ] Stay off when a battery is first connected (saves ~100 mAh, see the power budget)
- [ ] VDD via VREFINT (battery reading stays accurate below ~3.4 V)
- [ ] Power budget measured against calculated

Rev 1 did its job, so a Rev 2 isn't planned. If the ornament were ever to be sold, it would also need a production test jig and compliance work (CE, GPSR, Battery Regulation).

Open tasks are tracked in [Issues](../../issues).

## Licence

Gran Ornament is **source-available for non-commercial use**. You're welcome to build one for yourself, as a gift, or with a school or makerspace, and to share improvements.

**Selling it requires permission.** That covers selling assembled ornaments, kits, or boards made from these files. Get in touch at *henrik@smitt.dk* and we'll work something out.

| What | Licence |
|---|---|
| Hardware (`hardware/`), 3D files (`mechanical/`), documentation and images (`docs/`) | [CC BY-NC-SA 4.0](LICENSE-CC-BY-NC-SA) |
| Firmware (`firmware/`) | [PolyForm Noncommercial 1.0.0](LICENSE) |

The people shown on the lithophane panels are from stock photos, which are not covered by these licences.

The name "Gran Ornament" and any logo are not covered by these licences. Please don't use them for your own builds.
