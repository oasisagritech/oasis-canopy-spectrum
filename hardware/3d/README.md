# Canopy Spectrum: 3D-printable parts

Side-facing sensor head with diffuser and stake clamp. Set the aperture at internode height and keep its compass direction fixed. Diffuser is a 20 mm PTFE or opal disc.

**Status:** CAD available: drafted in OpenSCAD and rendered to STL. Not sliced, printed or fit-checked.

Source: `canopy-spectrum.scad` (OpenSCAD 2021.01 or later). Board and sensor sizes are nominal: measure yours and edit the source before printing.

| File | Size X × Y × Z (mm) | Solid volume, before (cm³) | Revision 3 (cm³) | Saved |
|---|---|---|---|---|
| `stl/head.stl` | 44 × 40 × 26 | 17.7 | 14.1 | 21% |
| `stl/head-lid.stl` | 44 × 40 × 4.3 | 6.3 | 4.7 | 25% |
| `stl/stake-clamp.stl` | 44 × 18 × 16 | 6.0 | 5.9 | 3% |
| **All** | | 30.0 | 24.6 | 18% |

**Revision 3 (2026-12-18):** The head is set in 1.6 mm on the sides and back (2.4 mm walls) under a full-size band that the lid sits on; the lid lip is a 2.4 mm ring instead of a solid block; the stake clamp has a rounded tab and a profiled plate. Hole sizes and positions, seats, fits and overall sizes are unchanged; checked with `parts_check.json` (OasisAgritech parts checker). Solid volume is the plastic in a fully solid part; real prints use less with infill.

3D view: https://oasisagritech.org/designs/canopy-spectrum/

Licence: CERN-OHL-P-2.0 (hardware).
