<h1 align="center">NanoVNA-F V2 Field Case</h1>

<p align="center">
  A sturdy 3D-printed case with <b>two handles</b> and <b>UHF (SO-239) sockets</b> for the NanoVNA-F V2 antenna analyzer.<br>
  Your cables pull on the case, not on the delicate SMA ports.
</p>

<p align="center"><img src="docs/images/hero.png" width="720" alt="Orange and dark grey case with a handle on each side, holding a NanoVNA-F V2 with two UHF sockets at the top"></p>

<p align="center">
  <a href="print/nanovna_fv2_case_A1_PLA.3mf"><b>Bambu Studio project</b></a> ·
  <a href="print/stl"><b>STL files</b></a> ·
  <a href="nanovna_fv2_case.scad"><b>OpenSCAD source</b></a>
</p>

## Highlights

- **Two UHF sockets that take the strain.** They sit in a solid panel, locked into the case on all four sides. Short, slack leads inside connect them to the SMA ports.
- **The stylus lives inside a handle.** It slides in from the top corner and a printed spring holds it, so the grip and the screen stay clear.
- **Two full-size handles**, with a 25 mm gap for your fingers. Hold it in either hand and use the touch screen with the other.
- **Protects the display.** The bezel stands 2.8 mm above the front of the VNA.
- **Every control stays reachable:** USB-C, power switch, USB-A, power light and the three buttons. The buttons are recessed, so they are hard to press by accident.
- **Really closed.** Six M3 screws run into captive steel nuts, and the two halves interlock along the sides.
- **Three printed parts, no supports**, about 195 g of PLA.
- **Fit gauges** and socket panels that print first, in about an hour, so you can check the fit before printing the case.
- **One parametric OpenSCAD file.** Put your callsign on the front, or leave out a handle.

| | |
|---|---|
| Fits | NanoVNA-F V2, nominally 130 × 75 × 22 mm; the pocket is set for a measured 129.5 × 74 mm |
| Outside size | 163 × 196 × 29 mm, including the handles, plus about 12 mm for the sockets |
| Walls | 3.2 mm sides, 3.6 mm bottom edge, 3 mm back |
| Printer | Bambu Lab A1, 0.4 mm nozzle, or any printer with a 165 × 200 mm bed |

> [!IMPORTANT]
> **Project status:** version 1.0.0 has been **printed in both PLA and PETG**. It fits the VNA snugly, and the UHF sockets, stylus holder and every opening work as intended. VNAs and UHF sockets vary between batches, so **print plate 1 first** to check yours.

## What you need

| Qty | Part | Notes |
|---|---|---|
| ~219 g | PLA | Includes the gauges. A second colour for the bezel looks good. |
| 2 | UHF (SO-239) panel sockets, single hole with rear nut, solder type | [mauser.pt 011-0577](https://mauser.pt/011-0577/ficha-uhf-so239-de-soldar-femea-de-painel-com-porca). See the sizes below. |
| 2 | Short leads with an **SMA male** plug on one end | Cut one thin SMA male to SMA male cable (RG316 or similar) in half |
| 6 | M3 × 20 mm screws | Socket cap or button head, up to 6 mm wide. Not countersunk. |
| 6 | M3 hex nuts | Standard, 5.5 mm across flats |
| 1 | Hex key | 2.5 mm for cap head, 2 mm for button head |

<details>
<summary><b>Which UHF sockets fit?</b></summary>

| Feature | Designed for |
|---|---|
| Thread behind the flange | 5/8"-24, about 15.9 mm wide |
| Mounting hole | 16 mm, round or with one flat |
| Flange and nut | Up to 22 mm across the widest point |
| Panel thickness under the nut | 2.4 mm |

Square sockets with four screw holes do not fit.

</details>

## Printing

Open [`print/nanovna_fv2_case_A1_PLA.3mf`](print/nanovna_fv2_case_A1_PLA.3mf) in Bambu Studio. It is set up for a Bambu Lab A1 with a 0.4 mm nozzle, PLA Basic and the textured PEI plate.

| Plate | Contents | Time | Filament |
|---|---|---|---|
| **1. Gauges and UHF panels** | Three test pieces and two versions of the socket panel | 58 min | 29 g |
| **2. Bezel** | Front frame, printed face down | 1 h 42 min | 55 g |
| **3. Tray** | Back, sides and handles | 3 h 43 min | 135 g |

Times and weights are estimates from Bambu Studio.

### 1. Print plate 1 and check the fit

| Gauge | How to use it | It should |
|---|---|---|
| `gauge_front` | Lay it on the front of the VNA | Match the outline, and leave the whole display visible |
| `gauge_end` | Push it over the bottom edge of the VNA, with the small round hole towards the display | Slide on snugly, without force, with every control inside an opening |
| `gauge_stylus` | Slide the stylus in from the round corner | Go in easily, click past the spring with light pressure, and stay in when you turn the piece upside down |
| `uhf_panel_d` | Try a UHF socket in the hole | Fit, if your socket has a flat side on its thread. **Use this one if you can:** the flat stops the socket from turning. |
| `uhf_panel_round` | Try it if the other one doesn't fit | Fit any 16 mm socket. Tighten its nut firmly. |

If something is off, change the matching [parameter](#make-it-yours) and [rebuild](#build-it-yourself) before you print the rest.

### 2. Print the bezel and the tray

<details>
<summary><b>Using another printer or slicer</b></summary>

The [STL files](print/stl) are already in print orientation. Print one of each, but only the `uhf_panel` version that fits your sockets:

| Setting | Value |
|---|---|
| Layer height | 0.20 mm |
| Walls | 4 |
| Top and bottom layers | 5 and 5 |
| Infill | 20 % gyroid; 100 % for the UHF panel |
| Outer wall speed | 120 mm/s |
| Supports and brim | None |

</details>

## Assembly

<p align="center"><img src="docs/images/exploded.png" width="560" alt="Exploded view: screws, bezel, VNA with leads and socket panel, tray with handles, and nuts"></p>

### 1. Wire the UHF sockets

<p align="center"><img src="docs/images/inside.png" width="640" alt="Open case showing two short leads from the SMA ports to the UHF sockets in their panel"></p>

> [!IMPORTANT]
> Connect the leads with **SMA plugs**. Don't solder anything to the VNA itself: heat can damage its ports, and you would no longer be able to take it out.

1. **Cut the leads** to about 55 mm, measured from the tip of the SMA plug to the cut end. A straight run takes about 46 mm, so this leaves enough slack for a gentle curve.
2. **Solder the centre conductors** to the socket pins, with the sockets *outside* the plastic panel. Let them cool.
3. **Mount the sockets.** Pass each lead through the panel from the smooth side. Then slide the solder tag and the nut over the lead, into the round recess, and tighten. Bend the tags away from the panel.
4. **Solder the cable shields** to the tags. Be quick, because the plastic softens at about 60 °C.
5. **Test with a multimeter.** Centre pin to centre pin and shell to shell must conduct. Centre to shell must not.

### 2. Close the case

1. **Press the six nuts** into the hexagonal pockets on the back of the tray, all the way in. If one is tight, pull it in from the front with a screw.
2. **Screw the SMA plugs** onto the VNA. Keep them in line with the ports, and tighten them gently.
3. **Lower the VNA and the panel** into the tray together. The VNA lies between the small ribs, and the panel slides into its groove.
4. **Check the leads.** They must be slack and clear of the edges.
5. **Put the bezel on.** It locks the panel from above.
6. **Fit the six screws.** Start all of them by hand, then tighten them in a cross pattern. Stop when they are snug.

## Using it

<p align="center"><img src="docs/images/sockets.png" width="640" alt="Top end of the case with two UHF sockets marked PORT 1 and PORT 2"></p>

<p align="center"><img src="docs/images/controls.png" width="640" alt="Bottom edge of the case with openings for USB-C, switch, USB-A, power light and three buttons"></p>

- **Stylus:** push it into the top corner of the right handle, tip first, until the head stops. Pull it out by the head.
- **PORT 1** is on the right, as on the VNA. Use it for antennas.
- The symbols on the bezel show what is below them. The power switch is **on towards the USB-C port**.

<p align="center"><img src="docs/images/stylus.png" width="560" alt="Stylus half pulled out of the top corner of the right handle"></p>

### Calibrate at the UHF sockets

The leads and sockets are now part of the measurement, so **calibrations made at the SMA ports no longer apply**. Repeat OPEN, SHORT and LOAD at the UHF sockets, using standards with PL-259 plugs:

- **Open:** nothing connected, or an empty plug
- **Short:** a plug with its pin soldered to its shell by a very short link
- **Load:** a good 50 Ω dummy load that covers the frequencies you use

UHF connectors do not have a constant 50 Ω impedance. They are fine for HF and usually good enough up to the 2 m band. For 70 cm and above, take the VNA out and use the SMA ports directly, or print the case with `HEADER="none"`.

> [!WARNING]
> **Never transmit into the VNA**, and disconnect it from outdoor antennas when thunderstorms are about.

> [!WARNING]
> **PLA softens at about 55–60 °C.** Don't leave the case in a parked car or in strong summer sun. For regular use in the heat, print it in PETG: the same files work, with your slicer's own PETG profile. Print plate 1 first again, because PETG shrinks a little differently.

## Make it yours

Open [`nanovna_fv2_case.scad`](nanovna_fv2_case.scad) in OpenSCAD. These are the most useful parameters, all near the top of the file:

| Parameter | Default | What it does |
|---|---|---|
| `CALLSIGN` | `"CT7BUW"` | Text above the display: put your own callsign here |
| `LABEL` | `"NanoVNA-F V2"` | Text below the display |
| `HEADER` | `"uhf"` | `"none"` makes the short case, with the SMA ports exposed and four screws |
| `HANDLES` | `"both"` | `"left"`, `"right"` or `"none"` |
| `STYLUS` | `"right"` | Handle that stores the stylus: `"right"`, `"left"` or `"none"` |
| `STYLUS_D`, `STYLUS_L` | `5.4`, `94` | Thickness and total length of the stylus |
| `STYLUS_GRIP` | `4.5` | Free width at the spring; smaller holds tighter |
| `VNA_W`, `VNA_L`, `VNA_H` | `74.0`, `129.5`, `22` | Size of your VNA. Width and length come from the first print, not from the data sheet. |
| `WIN_W`, `WIN_L`, `WIN_FROM_TOP` | `63.5`, `102.5`, `61.2` | Display opening, and the distance from the port end to its centre |
| `PORT_SLOT`, `BUTTON_SLOT` | `[-33.2, 5.7]`, `[12.2, 34.0]` | Left and right ends of the two openings on the bottom edge, from the centre line |
| `CTRL_DEPTH` | `9.8` | Distance from the display face to the middle of those openings |
| `CLR_X`, `CLR_Y` | `0.2`, `0.25` | Gap on each side and at each end, mostly taken up by small ribs |
| `CLR_Z` | `0.8` | Total gap in thickness, mostly taken up by small ribs |
| `UHF_HOLE`, `UHF_FLAT` | `16.3`, `14.9` | Socket hole: width, and height of the D shape |
| `HEADER_L` | `55` | Room for the leads, from the VNA to the panel |
| `GRIP_GAP` | `25` | Space for your fingers; try `30` for gloves |

### Build it yourself

You need [OpenSCAD](https://openscad.org) (tested with 2021.01) and the Liberation Sans font. No libraries are required.

```bash
# Export one part
openscad -D 'PART="bezel"' -D 'CALLSIGN="N0CALL"' -o bezel.stl nanovna_fv2_case.scad

# Rebuild all STLs and the Bambu Studio project (needs Bambu Studio and Python 3)
print/build.sh

# The same, with your own parameters
print/build.sh -D 'CALLSIGN="N0CALL"' -D 'HANDLES="right"'

# Redraw the pictures in this README (needs ImageMagick 7)
docs/render.sh
```

> [!NOTE]
> `print/build.sh` overwrites the `.3mf`, including any changes you saved in Bambu Studio. Keep a copy first.

### Check your changes

The model can test itself for collisions, with check numbers 1 to 8:

```bash
openscad -D 'PART="check"' -D CHECK=2 -o check.stl nanovna_fv2_case.scad
```

| Check | What it tests | Good result |
|---|---|---|
| 1 | Tray against bezel | `Facets: 6`. Only flat faces touch, so a manifold warning is normal. |
| 2 | VNA being lowered into the tray | "Top level object is empty" |
| 3 | VNA against the bezel | `Facets: 0`. The surfaces touch, so a manifold warning is normal. |
| 4, 5 | USB plugs, fingertips, SMA plugs and PL-259 plugs against the tray and the bezel | "Top level object is empty" |
| 6, 7 | UHF panel with its sockets, being lowered into the tray and against the bezel | "Top level object is empty" |
| 8 | Stylus in its bore, without the spring | "Top level object is empty" |

## Troubleshooting

| Problem | Try this |
|---|---|
| The VNA doesn't go into the tray | Don't force it. Scrape down the thin ribs on the side walls and the bottom edge. If it is still tight, raise `CLR_X` to `0.4` or `CLR_Y` to `0.5`, or set `VNA_W` and `VNA_L` to the size you measure. |
| The VNA rattles | Measure the total play sideways and lengthwise. Reduce `VNA_W` or `VNA_L` by that amount and rebuild. For play in thickness, lower `CLR_Z` to `0.6` or put thin foam tape on the tray floor. |
| The halves don't close | Check for elephant's foot or stringing on the lip, or raise `LAP_CLR` to `0.3` |
| The stylus is too loose or too tight | Change `STYLUS_GRIP` in steps of 0.3. If it doesn't enter the bore at all, measure it and set `STYLUS_D`. |
| The stylus spring doesn't move | Free it from the back of the handle with a thin blade: it stands in the narrow slot there |
| A USB plug doesn't go in fully | Its housing is larger than about 12.5 × 7 mm (USB-C) or 16 × 8 mm (USB-A). Use a slimmer cable or widen `PORT_SLOT`. |
| A UHF socket turns when you tighten a plug | Tighten its rear nut, or use the D-shaped panel |
| The socket nut has too little thread | Lower `PANEL_GRIP` to `2.0`, or leave out the lock washer |
| The screws don't reach the nuts | Press the nuts in fully, and check that the screws are 20 mm long |

## Compatibility

The case is for the **NanoVNA-F V2** with its original metal enclosure. The firmware makes no difference; it was designed around a unit running [DipStick](https://github.com/HamRadioDude/NanoVNA-DipStick). Other models, such as the NanoVNA-F, F V3, H and H4, have not been checked.

## Contributing

Photos, measurements and [fit reports](../../issues/new?template=fit_report.md) are very welcome, especially if a gauge did not match. See [CONTRIBUTING.md](CONTRIBUTING.md).

## Credits and licence

- Dimensions and control layout: [NanoVNA-F V2 user guide](https://archive.org/download/Chinese-producten-manuals/NanoVNA_Vector_Network_Analyzer_Manual.pdf) by SYSJOINT.
- Stylus size: scaled from the [package photo](https://www.passion-radio.com/meter/vnav2-2171.html) by Passion Radio.
- UHF socket dimensions: [CCS drawing UBJSS](https://ccsukltd.co.uk/image/catalog/UHF/DRAWINGS/UBJSS.pdf).
- Model, STL files, pictures and documentation: [CC BY-SA 4.0](LICENSE).
- Scripts: [MIT](LICENSE-CODE.md).

This is an independent project. It is not affiliated with SYSJOINT, the NanoVNA project or Dude Tested.
