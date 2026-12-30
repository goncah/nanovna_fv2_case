# Changelog

Notable changes to this project are listed here. The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).

## [Unreleased]

### Added

- The callsign CT7BUW, engraved above the display. `CALLSIGN` changes it. Only the bezel changed.

## [1.0.0] - 2026-12-23

### Added

- Connector chamber with two UHF (SO-239) sockets in a slide-in panel, which keeps cable loads off the SMA ports. `HEADER="none"` gives the short case without it.
- Two versions of the socket panel, with D-shaped and round holes, to suit different connectors.
- Stylus holder inside the right handle, with a printed spring. `STYLUS` moves it to the left handle or leaves it out.
- Test piece for the stylus holder, and three more collision checks.

### Changed

- Tighter pocket. In version 0.0.1, the VNA had 1.8 mm of play sideways and 1.5 mm lengthwise. Its size is now set to 74.0 × 129.5 mm instead of the nominal 75 × 130 mm, with gaps of 0.2 mm on each side and 0.25 mm at each end.
- The case is now 196 mm long instead of 138 mm, and needs six screws and nuts instead of four.

### Tested

- Printed in PLA and PETG. The fit, the UHF sockets, the stylus holder and all openings were confirmed on a real NanoVNA-F V2.

## [0.0.1] - 2026-12-16

### Added

- Parametric OpenSCAD model: tray with two handles, screw-on bezel and two fit gauges.
- STL files and a three-plate Bambu Studio project for the A1 in PLA.
- Collision checks built into the model.
- Scripts that rebuild the print files and the pictures.

### Known limitations

- The VNA has 1.5–1.8 mm of play in the case.

[Unreleased]: ../../compare/1.0.0...HEAD
[1.0.0]: ../../compare/0.0.1...1.0.0
[0.0.1]: ../../releases/tag/0.0.1
