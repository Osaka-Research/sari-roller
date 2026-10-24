# Mechanical Sari Roller

> A spring-tensioned sari rolling mechanism inspired by thermal printer paper roll architecture.

---

## Concept

Thermal printer paper rolls use a simple but elegant mechanism:
- A free-spinning **core spindle** held by spring-loaded side brackets
- **Constant back-tension** keeps paper flat and feed-ready
- **Self-centering guides** prevent lateral drift

This project applies the same principles to sari fabric (5–9 m × 1.1–1.3 m) to produce a compact, evenly-tensioned roll that won't crease, tangle, or unravel.

---

## Key Features

| Feature | Thermal Printer Inspiration |
|---|---|
| Spring-loaded spindle arms | Paper roll side brackets |
| Adjustable core diameter (30–80 mm) | Interchangeable paper cores |
| Drag brake for even tension | Platen roller friction |
| Side flanges prevent edge drift | Paper width guides |
| Fold-flat stand | Printer chassis |

---

## Specifications

| Parameter | Value |
|---|---|
| Max fabric width | 1300 mm |
| Max fabric length | 9500 mm |
| Core diameter range | 30 – 80 mm |
| Roll OD (max) | 120 mm |
| Frame width | 1380 mm |
| Spindle material | Aluminium 6061 / PVC pipe |
| Bracket material | 3D printed PETG or laser-cut acrylic |
| Tension spring | 0.5 mm wire, 20 N/m constant |
| Weight (frame) | ~800 g |

---

## Mechanism Overview

```
        ┌─────────────────────────────────────────────────────┐
        │                   SARI ROLLER                       │
        │                                                     │
   ┌────┤  ╔══════════════════════════════════════════════╗   ├────┐
   │ 🔩 │  ║         SARI FABRIC (rolled)                ║   │ 🔩 │
   │    │  ║  ○─────────────────────────────────────○   ║   │    │
   │ S  │  ║       ↑ aluminium spindle axle          ║   │ S  │
   │ P  │  ╚══════════════════════════════════════════╝   │ P  │
   │ R  │                                                 │ R  │
   │ I  │     ┌──── drag brake knob ────┐                 │ I  │
   │ N  │     │  ○  tension adjust  ○  │                 │ N  │
   │ G  │     └─────────────────────────┘                 │ G  │
   └────┘                                                 └────┘
     LEFT BRACKET                               RIGHT BRACKET
     (fixed)                                    (sliding, locks)
```

### Load / Unload

1. Squeeze spring brackets → spindle lifts out (identical to swapping a paper roll)
2. Slide sari onto core, align to left flange
3. Drop spindle back into V-groove seats
4. Adjust drag brake knob for desired rolling tension

---

## Parts List (BOM)

See [`bom/bom.csv`](bom/bom.csv)

---

## File Structure

```
sari-roller/
├── design/
│   ├── openscad/          # Parametric 3D models
│   │   ├── spindle.scad
│   │   ├── bracket.scad
│   │   ├── flange.scad
│   │   └── assembly.scad
│   └── svg/               # 2D laser-cut / fabrication drawings
│       ├── bracket_plate.svg
│       ├── flange.svg
│       └── base_feet.svg
├── docs/
│   ├── assembly_guide.md
│   └── design_notes.md
├── bom/
│   └── bom.csv
└── README.md
```

---

## Build Variants

### V1 — Manual Hand-Crank
Basic version. Turn a handle to roll/unroll. Drag brake gives consistent tension.

### V2 — Motor Assist *(planned)*
12V DC geared motor (same class as thermal printer feed motor).
Speed-controlled via PWM knob. Auto-stop when tension exceeds threshold.

### V3 — Powered + Counter *(planned)*
Adds a rotary encoder on the spindle to measure fabric length rolled — like a thermal printer tracking paper feed in dots.

---

## Inspiration

```
THERMAL PRINTER                    SARI ROLLER
────────────────                   ───────────
Paper roll core          →         Fabric spindle core
Spring bracket arms      →         Spring-loaded spindle seats
Platen roller drag       →         Adjustable drag brake
Width registration wall  →         Fixed left flange
Paper out sensor         →         (V3) fabric end detector
```

---

## License

MIT — build freely, sell freely, just keep the attribution.

## Osaka Research
Built by [Osaka Research](https://github.com/Osaka-Research)
