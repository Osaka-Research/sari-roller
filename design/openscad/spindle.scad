// ── Sari Roller — Spindle Assembly ──────────────────────────────────────────
// Parametric OpenSCAD model
// Osaka Research

// Parameters
spindle_length   = 1400;   // mm — total axle length
spindle_dia      = 20;     // mm — aluminium rod diameter
core_od          = 50;     // mm — PVC sleeve outer diameter
core_id          = 44;     // mm — PVC sleeve inner diameter (slides over spindle)
flange_od        = 110;    // mm — fabric side guide diameter
flange_thickness = 15;     // mm
bearing_od       = 22;     // mm — 608ZZ bearing OD
bearing_id       = 8;      // mm — 608ZZ bearing ID
bearing_depth    = 7;      // mm

// ── Spindle axle ─────────────────────────────────────────────────────────────
module spindle_axle() {
    color("silver")
    cylinder(h = spindle_length, d = spindle_dia, center = false, $fn = 64);
}

// ── Core sleeve (PVC, fabric wraps onto this) ─────────────────────────────────
module core_sleeve() {
    color("white", 0.7)
    difference() {
        cylinder(h = spindle_length - 40, d = core_od, $fn = 64);
        cylinder(h = spindle_length - 40, d = core_id, $fn = 64);
    }
}

// ── Flange ────────────────────────────────────────────────────────────────────
module flange(has_bearing = true) {
    color("royalblue")
    difference() {
        // Main disc
        cylinder(h = flange_thickness, d = flange_od, $fn = 72);
        // Centre hole — bearing seat or plain bore
        if (has_bearing) {
            cylinder(h = bearing_depth, d = bearing_od + 0.2, $fn = 64);
            cylinder(h = flange_thickness, d = spindle_dia + 0.4, $fn = 64);
        } else {
            cylinder(h = flange_thickness, d = spindle_dia + 0.4, $fn = 64);
        }
        // 4 lightening holes
        for (i = [0:3]) rotate([0, 0, i * 90])
            translate([30, 0, 0])
            cylinder(h = flange_thickness, d = 18, $fn = 32);
    }
}

// ── Assembly preview ──────────────────────────────────────────────────────────
module assembly() {
    // Left flange at z=0
    flange(has_bearing = true);

    // Core sleeve
    translate([0, 0, flange_thickness])
    core_sleeve();

    // Spindle axle through everything
    translate([0, 0, -5])
    spindle_axle();

    // Right flange
    translate([0, 0, spindle_length - 40 + flange_thickness])
    flange(has_bearing = true);
}

assembly();
