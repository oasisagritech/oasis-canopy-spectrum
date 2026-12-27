// Canopy Spectrum: side-facing sensor head with diffuser and stake clamp
// CAD drafted and rendered to STL. Not sliced or printed. Licence: CERN-OHL-P-2.0.
// Set the aperture at internode height and keep its compass direction fixed. Diffuser is a 20 mm PTFE or opal disc.
// Revision 3 (2026-12-18): waisted head with a full-size lid band, hollow lid lip, profiled clamp plate.
// Pocket, aperture, diffuser seat, cable exit, lid fit and all holes are unchanged.
include <oasis_lib.scad>
part = "all";  // "all" or one of: head, head-lid, stake-clamp

// rounded rectangle from corner (x0, y0) to (x1, y1): hull of four circles, never collapses
module rr(x0, y0, x1, y1, r) { hull() for (x = [x0 + r, x1 - r], y = [y0 + r, y1 - r]) translate([x, y]) circle(r = r); }
module slab(x0, y0, x1, y1, r, z0, z1) { translate([0, 0, z0]) linear_extrude(z1 - z0) rr(x0, y0, x1, y1, r); }

module head() {
  difference() {
    union() {
      // body set in 1.6 mm on the sides and back (walls 2.4 mm); front stays 4 mm for the diffuser seat
      hull() { slab(2.2, 0.6, 43.4, 37.8, 1.8, 0, 0.6); slab(1.6, 0, 42.4, 38.4, 2.4, 0.6, 21.0); }
      // pad on the back face for the stake clamp's two M3 screws, sloped underneath (no support)
      hull() { translate([14, 38.3, 4.6]) cube([16, 1.7, 8.4]); translate([14, 38.3, 3]) cube([16, 0.1, 1]); }
      // full-size band at the top that the lid sits on, flared out at 50 degrees
      hull() { slab(1.6, 0, 42.4, 38.4, 2.4, 21.0, 21.1); slab(0, 0, 44, 40, 4, 23.0, 26); }
    }
    translate([4, 4, 3]) cube([36, 32, 40]);                       // AS7265x breakout pocket, measure yours
    translate([22, -1, 14]) rotate([-90,0,0]) cylinder(d=16, h=8);
    translate([22, 1.2, 14]) rotate([-90,0,0]) cylinder(d=20.4, h=1.8);  // diffuser seat
    translate([38, 20, 8]) cube([10, 10, 5]);                      // cable exit
    for (x = [18, 26]) translate([x, 41, 8]) rotate([90, 0, 0]) cylinder(d=2.6, h=6);   // M3 self-tapping
  }
}
module head_lid() {
  difference() {
    union() {
      rbox_soft(44, 40, 2.4, 4, top=0);                            // outer face prints on the bed (chamfered edge)
      translate([4.3, 4.3, 2.3]) difference() {                    // locating lip, now a 2.4 mm ring
        rbox(35.4, 31.4, 2, 0.6);
        translate([2.4, 2.4, 0.1]) rbox(30.6, 26.6, 2, 1);
      }
    }
    translate([22, 20, 0]) hole(3, 20);
  }
}
module stake_clamp() {
  rod_clamp(10, w=16);
  // mounting plate: profiled in side view (tapers to a rounded boss round the M3 hole), filleted to the clamp
  difference() {
    translate([0, -5, 0]) rotate([90, 0, 0]) linear_extrude(4) offset(r=-2) offset(r=2) union() {
      hull() { translate([14, 0]) square([3, 16]); translate([29, 8]) circle(r=6); translate([14, 0]) square([21, 1]); }
    }
    for (x = [21, 29]) translate([x, -9, 8]) rotate([90,0,0]) hole(3.4, 20);   // screws into the head
  }
}

mat_scale() if (part == "head") head();
mat_scale() if (part == "head-lid") head_lid();
mat_scale() if (part == "stake-clamp") stake_clamp();
mat_scale() if (part == "all") {
  translate([0, 0, 0]) head();
  translate([0, 55, 0]) head_lid();
  translate([70, 20, 0]) stake_clamp();
}
