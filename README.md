# Apollo R PRO-1 with an HLK-LD6004

Swap the LD2450 on an [Apollo R PRO-1](https://apolloautomation.com/products/r-pro-1) for a Hi-Link HLK-LD6004 60 GHz radar, and mount the result above a drywall ceiling. This repo has:

- **`hardware/`**: an OpenSCAD box that sits on top of the drywall, plus a cradle that holds the R PRO-1, the LD6004 and a 3.3 V regulator board, and ready-made STLs.
- **`esphome/`**: an LD6004 package and an example device config that removes the LD2450 from Apollo's firmware.

![cradle](images/cradle-preview.png)

## How it goes together

1. **Remove the LD2450.** Unplug it from its 2 × 4 2 mm header. The LD2412 stays.
2. **Wire up the LD6004.** It runs on 3.3 V, but the header's own 3.3 V pin didn't power it in testing. Instead, an AMS1117-3.3 regulator module (25.6 × 11.3 mm, wires soldered to its top pads) makes 3.3 V from the header's 5 V pin. Put a 100–220 µF capacitor across the LD6004's 3V3 and GND pins.

   | From | To |
   |---|---|
   | Header 5V | AMS1117 IN |
   | Header GND | AMS1117 GND |
   | AMS1117 OUT | LD6004 3V3 |
   | AMS1117 GND | LD6004 GND |
   | Header GPIO17 (ESP TX) | LD6004 RX |
   | Header GPIO18 (ESP RX) | LD6004 TX |

   If the "Radar firmware" sensor stays empty after flashing, swap RX and TX.

   **Power the R PRO-1 from a strong USB supply and a short cable.** The header's 5 V is whatever the USB feed delivers. On a weak supply it sags when the LD6004's radio starts, and the radar resets every 0.7 s or so. It does this with any regulator. The tell-tale is a radar that answers once at boot and then times out on every command. A 2 A charger or a bench supply fixed it in testing.
3. **Load the cradle on the bench.** Roll the R PRO-1 into the cradle LD2412 end first, the same way it would go into a box with built-in tabs. Then put the LD6004 antenna-down into its frame (the antenna end faces the LD2412 end) and the regulator board into the other frame. A dot of double-sided tape keeps each one in place.
4. **Drop the cradle into the box and press on the lid.** The lid skirt rests on the cradle's end walls, and four posts press the board onto its tabs.

![cutaway](images/cradle-in-box-cutaway.png)

The finished stack in the box, from above with the lid off (USB-C end at the top):

![assembled, lid off](images/assembled-top.jpg)

The LD6004 and regulator in their frames, wired before the board goes in (this photo shows the earlier Mini-360):

![cradle wiring](images/cradle-wiring.jpg)

The R PRO-1's LD2450 header is a 2×4 socket, so there's nothing to solder to. Push a 2×4 2 mm pin header into it to get pins for the wires:

![pin header in the LD2450 socket](images/header-pins.jpg)

The four wires soldered to the LD2450 header on the R PRO-1:

![header wiring](images/header-wiring.jpg)

The loaded cradle from below (the LD6004 shows through its window) and from the side:

![cradle from below](images/assembled-underside.jpg)

![cradle from the side](images/assembled-side.jpg)

## Hardware

All parts are printed in PLA or PETG with no supports. The cradle and box print floor-down; the lids print plate-down.

| STL | What it is |
|---|---|
| `r-pro-1-ld6004-cradle.stl` | Cradle: PCB tabs, LD6004 frame, regulator frame |
| `xiao-ld6004-ld2412-cradle.stl` | Cradle without an R PRO-1: a XIAO ESP32-C5/C6, the LD6004, an HLK-LD2412 and the AMS1117, for the same box and lid |
| `xiao-ld6004-ld2410c-cradle.stl` | The same with an HLK-LD2410C in place of the LD2412 |
| `r-pro-1-above-drywall-cradle-box.stl` | Box, with a closed transformer bay on the USB-C end |
| `r-pro-1-above-drywall-cradle-combo-lid.stl` | Lid for the box and the transformer bay, in one piece |
| `r-pro-1-above-drywall-cradle-lid.stl`, `...-xfmr-lid.stl` | The same two lids as separate parts |
| `r-pro-1-brace-foot.stl` | L-shaped foot with the box's bolt wall, for the far end of the plate where it can't be screwed into a joist. Print foot-down, no supports |

![lid](images/cradle-lid-preview.png)

Design notes:

- **Radar cover thickness:** the plastic under the LD6004 is 1.5 mm. That's half a wavelength at 60 GHz in PLA/PETG, which reflects the least. Thinner is not better.
- **Mounting:** the box bolts with two M4 bolts (10–12 mm long) into captive nuts, onto a 300 × 18 mm flat mending plate stood on edge against a joist.
- **Transformer bay:** the bay on the USB-C end is sized for an HLK-10M05 mains-to-5 V module, with its own floor and lid so mains wiring stays out of the radar box. Mains wiring is at your own risk; follow your local electrical code. Set `xfmr_box = false` if you power the board another way.

Measurements to check on your own board before printing, all set at the top of `hardware/above-drywall.scad`:

| Parameter | Value | Where it came from |
|---|---|---|
| Board width | 45.0 mm | Measured |
| `push_depth` | 16.2 mm | Measured: box top down to the board's back, with the cradle in |
| `ld2412_fp` | — | **Estimated.** The area the cradle floor keeps clear for the LD2412 |
| Corner posts | 4 × 4 mm on one corner | One USB-end corner has a part about 4 mm in from the edge; see `push_posts` |

`rpro1-parts.scad` holds bounding boxes of the R PRO-1's components, taken from Apollo's 3D model of the board. Turning on `check_fit = true` intersects the cradle, box and lid with them. The 2D tab outlines in `tab-foot-*.dxf` come from earlier R PRO-1 ceiling-mount brackets.

The regulator pocket is set by `reg_board` and `reg_pos`. The comment there gives the old values for a Mini-360 buck converter.

The XIAO cradle (`part = "xiao_carrier"`) fits the same box, lid and transformer bay. The XIAO stands on end under the lid's USB-C hole, with its components toward the end wall and jumper plugs on its header pins. The LD6004 keeps its place over the box's antenna pad. The AMS1117 stands on its long edge in a slot between the LD6004 and the stiffening rail, pads facing the LD6004. The second radar lies face-down in a closed window, on 0.6 mm ledges just above the box cover, so the loaded cradle holds it on the bench. Set `radar2` to `"ld2412"` or `"ld2410c"`. The LD2412 size (28 × 11 mm) comes from listings and the LD2410C size (22 × 16 mm) from Hi-Link's drawing, so measure yours. `part = "xiao_check"` must come out empty.

| LD2412 | LD2410C |
|---|---|
| ![XIAO cradle, LD2412](images/xiao-ld2412-cradle-preview.png) | ![XIAO cradle, LD2410C](images/xiao-ld2410c-cradle-preview.png) |

The file also builds the older designs. With `carrier = false`, the LD6004 and regulator frames sit on the box floor instead of in a cradle. With `ld6004 = false`, you get the stock two-radar box.

## ESPHome

`ld6004-radar.yaml` uses the `ld6004` component built into ESPHome 2026.11 and adds these entities:

- presence
- target count
- X/Y/Z for up to three targets
- sensitivity, work mode and presence hold
- firmware version
- an interference-learning button

It also sets the module to ceiling ("top") mode with a 0.5–3 m height band. Change `radar_z_min` and `radar_z_max` to match your ceiling height.

To set up a device:

```sh
cd esphome
./vendor/fetch.sh        # downloads Apollo's package at a pinned commit and strips the LD2450
cp r-pro-1-w-ld6004.yaml my-device.yaml   # set name, friendly_name and your secrets
esphome run my-device.yaml
```

Apollo's LD2450 entities sit in platform entries that have no `id`, so ESPHome's `!remove` can't reach them. Instead, `vendor/strip_ld2450.py` removes them from a downloaded copy of Apollo's Core.yaml.

The example also removes Apollo's OTA updater. One click on it would install stock firmware, and stock firmware expects the LD2450.

For the Ethernet R PRO-1, fetch `R_PRO-1_ETH.yaml` instead and include it in place of `R_PRO-1_W.yaml`.

## Licence

The code and design files in this repo are MIT-licensed. Apollo's ESPHome files are CC BY-NC-SA 4.0 and are **not** in this repo; `fetch.sh` downloads them from [ApolloAutomation/R_PRO-1](https://github.com/ApolloAutomation/R_PRO-1). This project is not affiliated with Apollo Automation or Hi-Link.
