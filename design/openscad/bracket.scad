// ── Sari Roller — Spring Bracket ────────────────────────────────────────────
// Mounts to 20×20 extrusion, holds spindle in V-groove with spring pressure
// Osaka Research

// Parameters
bracket_w      = 90;    // mm
bracket_h      = 80;    // mm
bracket_d      = 40;    // mm
spindle_dia    = 20;    // mm
v_groove_depth = 12;    // mm — how deep spindle sits in groove
spring_pin_dia = 5;     // mm
wall           = 4;     // mm
extrusion_slot = 6.2;   // mm — T-slot width

module bracket_body() {
    difference() {
        // Main block
        color("steelblue")
        cube([bracket_w, bracket_d, bracket_h]);

        // V-groove at top centre for spindle
        translate([bracket_w/2, -1, bracket_h - v_groove_depth])
        rotate([-90, 0, 0])
        union() {
            // V shape = two angled cuts
            rotate([0, 45, 0])
            cube([spindle_dia, bracket_d + 2, spindle_dia]);
            rotate([0, -45, 0])
            translate([-spindle_dia, 0, 0])
            cube([spindle_dia, bracket_d + 2, spindle_dia]);
        }

        // T-slot mounting holes (bottom face, for 20×20 extrusion)
        translate([20, bracket_d/2, -1])
        cylinder(h = wall + 2, d = 6.5, $fn = 32);
        translate([bracket_w - 20, bracket_d/2, -1])
        cylinder(h = wall + 2, d = 6.5, $fn = 32);

        // Spring pin hole (horizontal, through side)
        translate([bracket_w/2, -1, bracket_h - v_groove_depth - 15])
        rotate([-90, 0, 0])
        cylinder(h = bracket_d + 2, d = spring_pin_dia, $fn = 32);

        // Material relief pocket (reduce print time)
        translate([wall, wall, wall])
        cube([bracket_w - wall*2, bracket_d - wall*2, bracket_h - wall*3]);
    }
}

// Spring arm — pivots at pin, presses spindle into groove
module spring_arm() {
    color("orange")
    difference() {
        hull() {
            cylinder(h = 8, d = 14, $fn = 32);
            translate([0, 0, 30])
            cylinder(h = 8, d = spindle_dia + 4, $fn = 32);
        }
        cylinder(h = 8, d = spring_pin_dia + 0.3, $fn = 32);
        translate([0, 0, 30])
        cylinder(h = 8, d = spindle_dia + 0.5, $fn = 64);
    }
}

bracket_body();
translate([bracket_w/2, bracket_d/2, bracket_h - v_groove_depth - 15])
rotate([90, 0, 0])
spring_arm();
