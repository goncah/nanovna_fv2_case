<h1 align="center">NanoVNA-F V2 Field Case</h1>

<p align="center">
  A sturdy 3D-printed case with <b>two handles</b> for the NanoVNA-F V2 antenna analyzer.<br>
  Covers everything except the display and the SMA ports.
</p>

<p align="center"><img src="docs/images/hero.png" width="720" alt="Orange and dark grey case with a handle on each side, holding a NanoVNA-F V2 with its display visible"></p>

<p align="center">
  <a href="print/nanovna_fv2_case_A1_PLA.3mf"><b>Bambu Studio project</b></a> ·
  <a href="print/stl"><b>STL files</b></a> ·
  <a href="nanovna_fv2_case.scad"><b>OpenSCAD source</b></a>
</p>

## Highlights

- **Two full-size handles**, with a 25 mm gap for your fingers. Hold it in either hand and use the touch screen with the other.
- **Protects the display.** The bezel stands 2.8 mm above the front of the VNA.
- **Every control stays reachable:** USB-C, power switch, USB-A, power light and the three buttons. The buttons are recessed, so they are hard to press by accident.
- **Really closed.** Four M3 screws run into captive steel nuts, and the two halves interlock along the sides.
- **Two printed parts, no supports**, about 137 g of PLA.
- **Fit gauges** that take 18 minutes, so you can check the fit before printing the case.
- **One parametric OpenSCAD file.** Put your callsign on the front, or leave out a handle.

| | |
|---|---|
| Fits | NanoVNA-F V2, 130 × 75 × 22 mm |
| Outside size | 164 × 138 × 29 mm, including the handles |
| Walls | 3.2 mm sides, 3.6 mm bottom edge, 3 mm back |
| Printer | Bambu Lab A1, 0.4 mm nozzle, or any printer with a 165 × 140 mm bed |

> [!IMPORTANT]
> **Project status:** the model has passed its collision checks and slices without errors or supports, but it has **not been printed yet**. The outside dimensions come from the manufacturer. The display and control positions were measured from photos, so expect them to be up to about 1 mm off. **Print the gauges first.**

## What you need

| Qty | Part | Notes |
|---|---|---|
| ~145 g | PLA | Includes the gauges. A second colour for the bezel looks good. |
| 4 | M3 × 20 mm screws | Socket cap or button head, up to 6 mm wide. Not countersunk. |
| 4 | M3 hex nuts | Standard, 5.5 mm across flats |
| 1 | Hex key | 2.5 mm for cap head, 2 mm for button head |

## Printing

Open [`print/nanovna_fv2_case_A1_PLA.3mf`](print/nanovna_fv2_case_A1_PLA.3mf) in Bambu Studio. It is set up for a Bambu Lab A1 with a 0.4 mm nozzle, PLA Basic and the textured PEI plate.

| Plate | Contents | Time | Filament |
|---|---|---|---|
| **1. Fit gauges** | Two thin test pieces | 18 min | 8 g |
| **2. Bezel** | Front frame, printed face down | 1 h 05 min | 32 g |
| **3. Tray** | Back, sides and handles | 2 h 54 min | 105 g |

Times and weights are estimates from Bambu Studio.

### 1. Print the gauges and check the fit

| Gauge | How to use it | It should |
|---|---|---|
| `gauge_front` | Lay it on the front of the VNA | Match the outline, and leave the whole display visible |
| `gauge_end` | Push it over the bottom edge of the VNA, with the small round hole towards the display | Slide on with slight play, with every control inside an opening |

If something is off, change the matching [parameter](#make-it-yours) and [rebuild](#build-it-yourself) before you print the rest.

### 2. Print the bezel and the tray

<details>
<summary><b>Using another printer or slicer</b></summary>

The [STL files](print/stl) are already in print orientation. Print one of each:

| Setting | Value |
|---|---|
| Layer height | 0.20 mm |
| Walls | 4 |
| Top and bottom layers | 5 and 5 |
| Infill | 20 % gyroid |
| Outer wall speed | 120 mm/s |
| Supports and brim | None |

</details>

## Assembly

<p align="center"><img src="docs/images/exploded.png" width="560" alt="Exploded view: screws, bezel, VNA, tray with handles, and nuts"></p>

1. **Press the four nuts** into the hexagonal pockets on the back of the tray, all the way in. If one is tight, pull it in from the front with a screw.
2. **Lower the VNA** straight into the tray with the display facing you and the SMA ports at the open end. Small ribs hold it snugly.
3. **Put the bezel on.** The lips on the long sides guide it into place.
4. **Fit the four screws.** Start all of them by hand, then tighten them in a cross pattern. Stop when they are snug.

To take the VNA out, undo the four screws and lift off the bezel.

## Using it

<p align="center"><img src="docs/images/controls.png" width="640" alt="Bottom edge of the case with openings for USB-C, switch, USB-A, power light and three buttons"></p>

- The symbols on the bezel show what is below them. The power switch is **on towards the USB-C port**.
- Support the SMA connectors when you attach heavy cables. The case holds the VNA but does not relieve strain on the ports.

> [!WARNING]
> **PLA softens at about 55–60 °C.** Don't leave the case in a parked car or in strong summer sun. For regular use in the heat, print it in PETG with your slicer's own PETG profile, and check the gauges again.

## Make it yours

Open [`nanovna_fv2_case.scad`](nanovna_fv2_case.scad) in OpenSCAD. These are the most useful parameters, all near the top of the file:

| Parameter | Default | What it does |
|---|---|---|
| `LABEL` | `"NanoVNA-F V2"` | Text below the display, such as your callsign |
| `HANDLES` | `"both"` | `"left"`, `"right"` or `"none"` |
| `VNA_W`, `VNA_L`, `VNA_H` | `75`, `130`, `22` | Size of your VNA |
| `WIN_W`, `WIN_L`, `WIN_FROM_TOP` | `63.5`, `102.5`, `61.2` | Display opening, and the distance from the port end to its centre |
| `PORT_SLOT`, `BUTTON_SLOT` | `[-33.2, 5.7]`, `[12.2, 34.0]` | Left and right ends of the two openings on the bottom edge, from the centre line |
| `CTRL_DEPTH` | `9.8` | Distance from the display face to the middle of those openings |
| `CLR_X`, `CLR_Y` | `0.4`, `0.5` | Play on each side and at each end |
| `CLR_Z` | `0.8` | Total play in thickness |
| `GRIP_GAP` | `25` | Space for your fingers; try `30` for gloves |

### Build it yourself

You need [OpenSCAD](https://openscad.org) (tested with 2021.01) and the Liberation Sans font. No libraries are required.

```bash
# Export one part
openscad -D 'PART="bezel"' -D 'LABEL="N0CALL"' -o bezel.stl nanovna_fv2_case.scad

# Rebuild all STLs and the Bambu Studio project (needs Bambu Studio and Python 3)
print/build.sh

# The same, with your own parameters
print/build.sh -D 'LABEL="N0CALL"' -D 'HANDLES="right"'

# Redraw the pictures in this README (needs ImageMagick 7)
docs/render.sh
```

> [!NOTE]
> `print/build.sh` overwrites the `.3mf`, including any changes you saved in Bambu Studio. Keep a copy first.

### Check your changes

The model can test itself for collisions, with check numbers 1 to 5:

```bash
openscad -D 'PART="check"' -D CHECK=2 -o check.stl nanovna_fv2_case.scad
```

| Check | What it tests | Good result |
|---|---|---|
| 1 | Tray against bezel | "Top level object is empty" |
| 2 | VNA being lowered into the tray | "Top level object is empty" |
| 3 | VNA against the bezel | `Facets: 0`. The surfaces touch, so a manifold warning is normal. |
| 4, 5 | USB plugs, fingertip access and SMA adapters against the tray and the bezel | "Top level object is empty" |

## Troubleshooting

| Problem | Try this |
|---|---|
| The VNA doesn't go into the tray | Scrape down the thin ribs on the side walls, or raise `CLR_X` to `0.6` |
| The VNA rattles | Put a strip of thin foam tape on the tray floor, or lower `CLR_Z` to `0.6` |
| The halves don't close | Check for elephant's foot or stringing on the lip, or raise `LAP_CLR` to `0.3` |
| A USB plug doesn't go in fully | Its housing is larger than about 12.5 × 7 mm (USB-C) or 16 × 8 mm (USB-A). Use a slimmer cable or widen `PORT_SLOT`. |
| The screws don't reach the nuts | Press the nuts in fully, and check that the screws are 20 mm long |

## Compatibility

The case is for the **NanoVNA-F V2** with its original metal enclosure. The firmware makes no difference; it was designed around a unit running [DipStick](https://github.com/HamRadioDude/NanoVNA-DipStick). Other models, such as the NanoVNA-F, F V3, H and H4, have not been checked.

## Contributing

Photos, measurements and [fit reports](../../issues/new?template=fit_report.md) are very welcome, especially if a gauge did not match. See [CONTRIBUTING.md](CONTRIBUTING.md).

## Credits and licence

- Dimensions and control layout: [NanoVNA-F V2 user guide](https://archive.org/download/Chinese-producten-manuals/NanoVNA_Vector_Network_Analyzer_Manual.pdf) by SYSJOINT.
- Model, STL files, pictures and documentation: [CC BY-SA 4.0](LICENSE).
- Scripts: [MIT](LICENSE-CODE.md).

This is an independent project. It is not affiliated with SYSJOINT, the NanoVNA project or Dude Tested.
