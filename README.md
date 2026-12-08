# Sari Roller

**Spring-tensioned mechanical fabric roller for 5–9.5 m saris, built from 20×20 mm aluminium extrusion, PVC pipe, and parametric OpenSCAD/SVG parts (~₹1,435 INR BOM).**

[![GitHub stars](https://img.shields.io/github/stars/Osaka-Research/sari-roller?style=flat-square)](https://github.com/Osaka-Research/sari-roller/stargazers)
[![GitHub last commit](https://img.shields.io/github/last-commit/Osaka-Research/sari-roller?style=flat-square)](https://github.com/Osaka-Research/sari-roller/commits/main)
[![CAD](https://img.shields.io/badge/CAD-OpenSCAD%20%2B%20SVG-orange?style=flat-square)](#repository-layout)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue?style=flat-square)](#license)

```mermaid
flowchart LR
    A["1. Squeeze Spring Arms<br/>(Ø5 mm pivot pin)"] --> B["2. Load Sari onto Ø50 mm Core<br/>& Align Fixed Left Flange"]
    B --> C["3. Lock Sliding Right Flange<br/>(800–1300 mm width)"]
    C --> D["4. Drop Axle into V-Grooves<br/>(Self-centering seat)"]
    D --> E["5. Set Felt Drag Brake & Crank<br/>(Even back-tension roll)"]
```

[Quick Start](#quick-start) · [Why This Exists](#why-this-exists) · [Features](#features) · [How It Works](#how-it-works) · [Parameters & Specs](#parameters--specs) · [Roadmap](#roadmap)

---

## Why This Exists

Folding a 5–9.5 m sari (1.1–1.3 m wide) by hand introduces fold creases and edge drift, while commercial motorized textile winders are bulky and costly for household or boutique use. `sari-roller` adapts the paper-roll mechanism of a thermal printer—a removable core spindle, spring-loaded V-groove brackets, edge registration walls, and a friction drag brake—into a ~800 g open-hardware frame.

| Capability | Hand Folding | Sari Roller (V1) | Commercial Textile Winder |
|---|---|---|---|
| **Roll / fold creases** | Sharp fold lines | Ø50 mm core sleeve avoids sharp bends | Large core tube |
| **Edge alignment** | Manual eyeballing | Fixed left + sliding right Ø110 mm flanges | Guided end plates |
| **Spindle swap** | N/A | Tool-free squeeze-to-open spring arms | Set-screw collars / chucks |
| **Rolling tension** | Uneven manual pull | Adjustable felt-washer M6 drag brake | Motorized clutch / tensioner |
| **Build cost** | ₹0 | ~₹1,435 INR (20-item BOM) | High commercial pricing |

---

## Features

- **Tool-free spindle swaps**: Squeeze-to-open spring arms pivot on Ø5 mm pins so the Ø20 mm × 1400 mm Aluminium 6061 axle lifts straight out of its 12 mm deep V-groove seats.
- **Crease-safe Ø50 mm core**: Sleeved in Ø50 mm OD PVC pipe (meeting or exceeding the Ø30 mm, Ø40 mm, and Ø50 mm minimum core diameters for silk georgette, silk crepe, and Banarasi brocade) with <0.8 mm calculated center deflection at 5 N tension.
- **Adjustable width registration**: A fixed left flange and sliding right flange (Ø110 mm × 15 mm thick, recessed for 608ZZ ball bearings) accommodate fabric widths from 800 mm to 1300 mm.
- **Consistent light drag tension**: An M6 drag brake knob presses a 3 mm felt washer against the flange face (~0.096 N·m at 5 N bolt force) to keep fabric flat during hand-cranking.
- **Print or laser-cut fabrication**: Includes parametric OpenSCAD models ([`design/openscad/`](design/openscad/)) for 3D-printed PETG parts and 2D SVG drawings ([`design/svg/bracket_plate.svg`](design/svg/bracket_plate.svg), [`design/svg/flange.svg`](design/svg/flange.svg)) for 6 mm acrylic or 4 mm aluminium sheet.
- **Locally sourceable BOM**: Built from standard 20×20 mm T-slot aluminium extrusion, PVC pipe, M4/M6 hardware, and optional 608ZZ bearings ([`bom/bom.csv`](bom/bom.csv)).

---

## Quick Start

### 1. Clone the repository

```bash
git clone https://github.com/Osaka-Research/sari-roller.git
cd sari-roller
```

### 2. Generate 3D-printable STLs (or use the laser-cut SVGs)

Open [`design/openscad/assembly.scad`](design/openscad/assembly.scad) in OpenSCAD to preview the full mechanism, or export individual STLs from the command line:

```bash
openscad -o bracket.stl design/openscad/bracket.scad
openscad -o spindle.stl design/openscad/spindle.scad
openscad -o assembly.stl design/openscad/assembly.scad
```

For laser cutting instead of 3D printing, cut [`design/svg/bracket_plate.svg`](design/svg/bracket_plate.svg) (1:1 scale, mirror for right side) and [`design/svg/flange.svg`](design/svg/flange.svg) (red lines `#FF0000` = cut, blue dashed lines `#0000FF` = engrave).

### 3. Source the BOM and assemble

Follow [`docs/assembly_guide.md`](docs/assembly_guide.md) and [`bom/bom.csv`](bom/bom.csv):

1. Cut the 20×20 mm extrusion base rails (1400 mm × 2) and uprights (300 mm), then square and bolt the frame with M6×12 bolts and T-slot nuts.
2. Slide the Ø50 mm PVC sleeve onto the Ø20 mm aluminium rod, press 608ZZ bearings into the flanges, and mount the brackets (torque M6 bolts to 3 N·m).
3. Thread the M6 drag brake knob with a 3 mm felt washer (start at finger-tight minus 1/4 turn), seat the spindle, and crank clockwise to roll.

---

## How It Works

Every subsystem maps directly from thermal printer paper-feed mechanics to fabric handling (see [`docs/design_notes.md`](docs/design_notes.md) for bending-moment and brake-torque calculations):

| Thermal Printer Component | Sari Roller Equivalent | Mechanical Role |
|---|---|---|
| Paper roll core | Ø50 mm PVC core sleeve | Supports fabric above minimum bend radius |
| Spring bracket arms | PETG spring arm + Ø5 mm pin | Tool-free retention in V-groove seats |
| Platen roller drag | M6 knob + 3 mm felt washer | Adjustable back-tension while rolling |
| Width registration wall | Fixed left + sliding right flanges | Prevents lateral fabric drift |
| Paper out sensor | *(V3 planned)* Fabric end detector | End-of-roll stop trigger |

### Load & Unload Sequence

1. **Release**: Squeeze the spring arms on both brackets to lift the spindle out of the V-grooves.
2. **Feed & Align**: Drape the sari edge onto the PVC core sleeve, align against the fixed left flange, and slide the right flange flush against the opposite selvedge.
3. **Seat**: Drop the aluminium axle back into the V-groove seats until the spring arms snap closed.
4. **Tension & Roll**: Dial the drag brake knob for light resistance (loosen 1/4 turn if fabric creases) and turn the hand crank clockwise.

### Repository Layout

```text
sari-roller/
├── bom/
│   └── bom.csv                  # 20-item bill of materials (~₹1,435 INR)
├── design/
│   ├── openscad/
│   │   ├── assembly.scad        # Full 1400 mm frame + spindle + brackets preview
│   │   ├── bracket.scad         # Parametric V-groove bracket & pivoting spring arm
│   │   └── spindle.scad         # Axle, Ø50 mm PVC sleeve, and 608ZZ flange model
│   └── svg/
│       ├── bracket_plate.svg    # 90×80 mm laser-cut bracket plate (1:1, mm)
│       └── flange.svg           # Ø110 mm flange disc with 608ZZ seat (mm)
├── docs/
│   ├── assembly_guide.md        # Step-by-step build, torque, and maintenance guide
│   └── design_notes.md          # Deflection, spring force, brake, & V2 gear math
└── README.md
```

---

## Parameters & Specs

### Machine Specifications

| Parameter | Value | Notes |
|---|---|---|
| Fabric width range | 800 – 1300 mm | Sliding right bracket and flange adjustment |
| Max fabric length | 9500 mm | Designed for 5–9 m saris |
| Core / max roll OD | Ø50 mm PVC core / 120 mm max OD | Adjustable core range 30–80 mm |
| Frame footprint | 1400 mm rails × 300 mm uprights | 20×20 mm T-slot aluminium extrusion |
| Spindle axle | Ø20 mm × 1400 mm Aluminium 6061 | <0.8 mm center deflection at 5 N tension |
| Tension springs | 0.5 mm wire, 20 N/m, ID 8 mm × 40 mm | 2 springs per build |
| Frame weight | ~800 g | Extrusion frame + PETG/acrylic hardware |

### Parametric OpenSCAD Variables

Edit the top-level variables in [`design/openscad/spindle.scad`](design/openscad/spindle.scad), [`design/openscad/bracket.scad`](design/openscad/bracket.scad), and [`design/openscad/assembly.scad`](design/openscad/assembly.scad) to customize for different rods, bearings, or fabric widths:

| Variable | Default | File | Description |
|---|---|---|---|
| `spindle_length` | `1400` mm | `spindle.scad` | Total Aluminium 6061 axle length |
| `spindle_dia` | `20` mm | `spindle.scad` / `bracket.scad` | Main axle rod outer diameter |
| `core_od` / `core_id` | `50` / `44` mm | `spindle.scad` | PVC core sleeve outer and inner diameters |
| `flange_od` / `flange_thickness` | `110` / `15` mm | `spindle.scad` | Fabric edge guide disc dimensions |
| `bearing_od` / `bearing_id` / `bearing_depth` | `22` / `8` / `7` mm | `spindle.scad` | 608ZZ ball bearing pocket dimensions |
| `bracket_w` / `bracket_h` / `bracket_d` | `90` / `80` / `40` mm | `bracket.scad` | Bracket block outer dimensions |
| `v_groove_depth` | `12` mm | `bracket.scad` | Depth of spindle V-groove seat |
| `spring_pin_dia` | `5` mm | `bracket.scad` | Spring arm pivot pin bore diameter |
| `rail_length` / `upright_height` | `1400` / `300` mm | `assembly.scad` | 20×20 mm extrusion rail and upright lengths |

---

## Roadmap

- **V1 (Current)**: Manual hand-crank mechanism with PETG/laser-cut brackets, Ø50 mm PVC sleeve, and felt-washer drag brake.
- **V2 (Planned)**: Upgrade tension springs to 0.7 mm wire / 35 N/m for heavier loaded spindles, replace the felt washer with a band brake, and add a 12V DC geared motor with a 30:1 reduction (~3.2 RPM spindle speed at 0.5 m/min) and PWM speed control.
- **V3 (Planned)**: Mount a rotary encoder on the spindle plus a fabric-end sensor to track rolled fabric length.

---

## License

MIT — build, modify, and distribute freely with attribution. Built by [Osaka Research](https://github.com/Osaka-Research).

If this design helped you build or adapt a fabric roller, consider starring the repository so others can find it.
