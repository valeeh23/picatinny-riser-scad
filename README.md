# picatinny-riser-scad

[![CI](https://github.com/valeeh23/picatinny-riser-scad/actions/workflows/ci.yml/badge.svg)](https://github.com/valeeh23/picatinny-riser-scad/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)

A fully parametric, 3D-printable **Picatinny (MIL-STD-1913 style) optic riser** written in [OpenSCAD](https://openscad.org). Change the slot count and the lift height, export an STL, and print it. Built for airsoft and general accessory use.

- Configurable slot count (2-30) and lift height
- Slide-on bottom channel with a tunable printer clearance
- Optional M4 set-screw pilot holes for retention
- Input validation: invalid parameters fail loudly instead of producing a broken model
- Automated geometry tests and a CI pipeline that builds and checks every variant
- Tagged releases that ship ready-to-print STL files

## Quick start

```bash
git clone https://github.com/valeeh23/picatinny-riser-scad.git
cd picatinny-riser-scad
make stl        # builds STLs into ./build
make test       # builds and verifies every variant
```

Or open `riser.scad` in the OpenSCAD Customizer and adjust the sliders. Command line:

```bash
openscad -o my-riser.stl -D slots=12 -D lift=17 -D clearance=0.25 riser.scad
```

## Parameters

| Parameter | Default | Meaning |
|---|---|---|
| `slots` | 12 | Number of slots on the top rail |
| `lift` | 17 | Height from the bottom face to the seat of the top rail (mm) |
| `wall` | 2.4 | Wall thickness beside the bottom channel (mm) |
| `clearance` | 0.20 | Slide-fit clearance around the host rail (mm) |
| `set_screws` | 2 | M4 pilot holes per side (0 disables) |
| `screw_pilot_d` | 3.3 | Pilot hole diameter (mm) |
| `pitch`, `slot_w`, `slot_floor`, `rail_w_top`, `rail_w_neck`, `rail_h` | nominal | Picatinny geometry values |

Overall height is `lift + rail_h` (3.865 mm). More detail in [docs/PARAMETERS.md](docs/PARAMETERS.md).

## Printing

- Orientation: bottom face down on the bed, no supports needed (the 45 degree flanks print as-is; the channel roof is a ~21 mm bridge).
- Suggested: PETG or ASA, 0.2 mm layers, 4 walls, 40%+ gyroid or cubic infill.
- Print a short test piece first (`slots=4`) to tune `clearance` for your printer. See [docs/FIT.md](docs/FIT.md).

## Status and limitations

- **Verified:** the model is checked automatically (manifold solid, outer dimensions, positive volume, parameter validation) on every push.
- **Not yet verified:** fit across many printers and rail brands. Dimensions follow nominal MIL-STD-1913 values, but real rails vary. Please report your results using the **Fit report** issue template; that feedback drives the next releases.
- This is an accessory-mount part. It is not load-rated. Do not use printed parts where failure could cause injury.

## Roadmap

- [ ] Cross-bolt clamp option instead of set screws
- [ ] Recoil-lug slot on the underside
- [ ] Offset / cantilever variant
- [ ] Community-submitted fit table per printer and filament (see `docs/FIT.md`)
- [ ] Rendered preview images in the README

## Contributing

Issues and pull requests are welcome. Please read [CONTRIBUTING.md](CONTRIBUTING.md) and run `make test` before submitting.

## License

[MIT](LICENSE) (c) 2026 Valentin Ungurean
