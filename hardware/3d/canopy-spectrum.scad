// Canopy Spectrum: side-facing sensor head with diffuser and stake clamp
// CAD drafted and rendered to STL. Not sliced or printed. Licence: CERN-OHL-P-2.0.
// Set the aperture at internode height and keep its compass direction fixed. Diffuser is a 20 mm PTFE or opal disc.
include <oasis_lib.scad>
part = "all";  // "all" or one of: head, head-lid, stake-clamp
module head() {
  difference() {
    rbox(44, 40, 26, 4);
    translate([4, 4, 3]) cube([36, 32, 40]);                       // AS7265x breakout pocket, measure yours
    translate([22, -1, 14]) rotate([-90,0,0]) cylinder(d=16, h=8);
    translate([22, 1.2, 14]) rotate([-90,0,0]) cylinder(d=20.4, h=1.8);  // diffuser seat
    translate([38, 20, 8]) cube([10, 10, 5]);                      // cable exit
  }
}
module head_lid() { difference() { union() { rbox(44, 40, 2.4, 4); translate([4.3, 4.3, 2.3]) cube([35.4, 31.4, 2]); } translate([22, 20, 0]) hole(3, 20); } }
module stake_clamp() { rod_clamp(10, w=16); translate([15, -9, 0]) difference() { cube([20, 4, 16]); translate([12, 0, 8]) rotate([90,0,0]) hole(3.4, 20); } }

if (part == "head") head();
if (part == "head-lid") head_lid();
if (part == "stake-clamp") stake_clamp();
if (part == "all") {
  translate([0, 0, 0]) head();
  translate([0, 55, 0]) head_lid();
  translate([70, 20, 0]) stake_clamp();
}
