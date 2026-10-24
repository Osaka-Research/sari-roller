// ── Sari Roller — Full Assembly ──────────────────────────────────────────────
// Osaka Research

include <spindle.scad>
include <bracket.scad>

rail_length    = 1400;
upright_height = 300;
extrusion_size = 20;

// ── Base rails ────────────────────────────────────────────────────────────────
module base_rail(len) {
    color("grey")
    cube([len, extrusion_size, extrusion_size]);
}

// ── Upright ───────────────────────────────────────────────────────────────────
module upright() {
    color("grey")
    cube([extrusion_size, extrusion_size, upright_height]);
}

// ── Full assembly ─────────────────────────────────────────────────────────────
// Front base rail
translate([0, 0, 0]) base_rail(rail_length);
// Back base rail
translate([0, 60, 0]) base_rail(rail_length);

// Left uprights
translate([0, 0, extrusion_size]) upright();
translate([0, 60, extrusion_size]) upright();

// Right uprights
translate([rail_length - extrusion_size, 0, extrusion_size]) upright();
translate([rail_length - extrusion_size, 60, extrusion_size]) upright();

// Left bracket
translate([0, 10, upright_height + extrusion_size - 80])
bracket_body();

// Right bracket (mirrored)
translate([rail_length - 90, 10, upright_height + extrusion_size - 80])
bracket_body();

// Spindle assembly centered
translate([rail_length/2, 30, upright_height + extrusion_size + 5])
rotate([90, 0, 90])
assembly();
