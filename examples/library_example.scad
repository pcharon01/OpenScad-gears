/*
 * This example requires you have run the install.sh script
*/
use <openscad_gears/spur_gear.scad>
use <openscad_gears/herringbone_gear.scad>
use <openscad_gears/bevel_gear.scad>

linear_extrude(5)
  spur_gear(20, 1);

translate([0, 30, 0])
  linear_extrude(5)
    spur_gear(10, 1);

translate([0, 30, 5])
  herringbone_gear(10, 1, 5, 30);

translate([0, 30, 10])
  herringbone_gear(10, 1, 5, -30);

translate([0, -30, 0])
  rotate([0, 180, 0])
    bevel_gear(10, 1, 2.5, 45);

translate([0, -30, 0]) rotate([0, 0, 9])
  linear_extrude(5)
    spur_gear(10, 1);

translate([0, -30, 5])
  rotate([0, 0, 9])
    bevel_gear(10, 1, 2.5, 45);
