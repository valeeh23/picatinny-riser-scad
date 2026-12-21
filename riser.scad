// picatinny-riser-scad
// Parametric, 3D-printable Picatinny (MIL-STD-1913 style) optic riser.
// License: MIT (see LICENSE)
//
// Coordinate system: X = width, Y = length (along the rail), Z = height.
// Z = 0 is the bottom face of the riser (the face that sits on the host rail).
//
// IMPORTANT: rail dimensions are taken from the published MIL-STD-1913 values
// and are exposed as parameters. Fit on real hardware depends on printer,
// material and calibration: tune `clearance` before trusting it. See docs/FIT.md.

/* [Riser] */
// Number of slots on the top rail
slots = 12;           // [2:1:30]
// Height from the bottom face to the seat of the top rail (mm)
lift = 17;            // [8:0.5:40]
// Wall thickness beside the bottom channel (mm)
wall = 2.4;
// Slide-fit clearance added around the host rail in the bottom channel (mm)
clearance = 0.20;     // [0:0.05:0.6]

/* [Retention] */
// Number of M4 set-screw pilot holes per side (0 disables them)
set_screws = 2;       // [0:1:4]
// Pilot hole diameter for M4 thread-forming / tapping (mm)
screw_pilot_d = 3.3;

/* [Picatinny geometry (MIL-STD-1913 nominal)] */
// Slot pitch, centre to centre (mm)
pitch = 10.01;
// Slot width (mm)
slot_w = 5.23;
// Height of the slot floor above the rail seat (mm)
slot_floor = 1.0;
// Rail width across the top lips (mm)
rail_w_top = 21.2;
// Rail width at the narrow neck (mm)
rail_w_neck = 15.67;
// Total rail height (mm)
rail_h = 3.865;

/* [Hidden] */
eps = 0.01;
$fn = 48;

length  = slots * pitch;
body_w  = rail_w_top + 2 * wall;
flank_h = (rail_w_top - rail_w_neck) / 2;   // 45 degree flank height

assert(slots >= 2, "slots must be >= 2");
assert(lift > rail_h + clearance + 3, "lift too small for the bottom channel");
assert(slot_floor < rail_h, "slot_floor must be below the rail top");
assert(clearance >= 0, "clearance must be >= 0");

// 2D rail cross-section: X = width, Y = height (seat at y = 0)
module rail_profile() {
    polygon([
        [-rail_w_neck / 2, 0],
        [ rail_w_neck / 2, 0],
        [ rail_w_top  / 2, flank_h],
        [ rail_w_top  / 2, rail_h],
        [-rail_w_top  / 2, rail_h],
        [-rail_w_top  / 2, flank_h]
    ]);
}

// Extrude a 2D (X, height) profile along Y, centred on Y = 0
module along_y(len) {
    rotate([90, 0, 0]) linear_extrude(height = len, center = true) children();
}

// Top rail with N slots, seat at z = 0
module top_rail() {
    difference() {
        along_y(length) rail_profile();
        for (i = [0 : slots - 1])
            translate([-(rail_w_top + 2) / 2,
                       -length / 2 + i * pitch + (pitch - slot_w) / 2,
                       slot_floor])
                cube([rail_w_top + 2, slot_w, rail_h]);
    }
}

// Female channel that slides onto a host rail
module bottom_channel() {
    along_y(length + 2) offset(delta = clearance) rail_profile();
}

// M4 pilot holes that bear on the vertical lip of the host rail
module set_screw_holes() {
    if (set_screws > 0)
        for (i = [0 : set_screws - 1])
            for (side = [-1, 1]) {
                y = -length / 2 + (i + 1) * length / (set_screws + 1);
                translate([side * (body_w / 2 + eps), y, rail_h - 0.8])
                    rotate([0, side * -90, 0])
                        cylinder(d = screw_pilot_d, h = wall + (rail_w_top - rail_w_neck) / 2 + 2);
            }
}

module riser() {
    difference() {
        union() {
            translate([-body_w / 2, -length / 2, 0]) cube([body_w, length, lift]);
            translate([0, 0, lift - eps]) top_rail();
        }
        translate([0, 0, 0]) bottom_channel();
        set_screw_holes();
    }
}

riser();
