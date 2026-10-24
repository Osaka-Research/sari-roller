# Design Notes

## Why Thermal Printer Architecture?

A thermal printer paper roll mechanism is one of the most elegant low-cost tensioning systems:

1. **Zero-backlash**: The spring-loaded bracket keeps the roll from bouncing or loosening
2. **Self-centering**: The V-groove seat naturally centres the axle regardless of roll diameter
3. **Tool-free swap**: Squeeze-to-open mechanism needs no tools — critical for fabric handling
4. **Adjustable drag**: The platen roller creates consistent, adjustable back-tension

All of these properties are exactly what you need when rolling 9 metres of silk or georgette.

---

## Spindle Diameter Choice

Thermal printers use Ø8–12 mm cores. For 1.3 m of fabric:

- Bending moment at centre = (fabric tension × span²) / 8
- At 5 N fabric tension, 1.4 m span: M = (5 × 1.4²) / 8 = **1.2 N·m**
- Ø20 mm 6061 Al rod: deflection at centre < 0.8 mm ✓
- Ø16 mm would deflect ~2 mm (visible sag) ✗

**Chosen: Ø20 mm aluminium 6061**

---

## Core Diameter Choice

Larger core = less fabric creasing per revolution (larger bend radius).

Minimum bend radius for common sari fabrics:
- Silk georgette: R > 15 mm → core Ø30 mm minimum
- Silk crepe: R > 20 mm → core Ø40 mm minimum  
- Banarasi brocade: R > 25 mm → core Ø50 mm recommended

**Chosen: Ø50 mm PVC pipe** (easily sourced, lightweight, smooth surface)

---

## Spring Arm Force

Thermal printers typically use 2–5 N spring force to seat the paper roll.
For the sari roller, the spindle + fabric can weigh 400–800 g:

- Min seating force = mass × 1.5 safety factor = 0.8 × 9.8 × 1.5 = **11.8 N**
- Spring spec: 0.5 mm wire, 20 N/m constant, compressed 15 mm → **3 N per spring**
- Two springs per bracket → **6 N** — adequate for empty spindle, borderline when loaded

**V2 recommendation:** upgrade to 0.7 mm wire / 35 N/m spring for loaded use.

---

## Drag Brake Design

Copied directly from thermal printer platen mechanism:
- Felt washer (3 mm thick) against smooth flange face
- M6 bolt provides normal force
- Friction coefficient of felt on PETG ≈ 0.35
- At 5 N bolt force: brake torque = 0.35 × 5 × 0.055 (flange radius) = **0.096 N·m**
- At max fabric tension (20 N at 600 mm radius roll): required torque = **12 N·m**

→ The drag brake only provides light resistance for hand-rolling. For motorised V2 it needs to be redesigned as a band brake.

---

## V2 Motor Specification

Thermal printer feed motors are typically:
- 12V DC geared, 60–120 RPM output
- 0.3–0.8 N·m torque

For the sari roller at 0.5 m/min roll speed, Ø50 mm core:
- RPM = (0.5 m/min) / (π × 0.05 m) = **3.2 RPM**
- Too slow for standard thermal printer motor — need further reduction

Gear ratio from motor (100 RPM) to spindle: **30:1**
Options: worm gear, planetary gearbox, or 3-stage spur gear train.
