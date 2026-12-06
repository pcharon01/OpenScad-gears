use <../src/spur_gear.scad>

$fn = 64;

z = 15;
d = 15;
m = d / z;

translate([30, 0, 0])
linear_extrude(5)
  spur_gear(d / 2, m);

d2 = 30;
z2 = 40;
m2 = d2 / z2;

difference() {
  union() {
    difference() {
      linear_extrude(2)
        spur_gear(d2 / 2, m2);

      translate([0, 0, 1])
        cylinder(d = 25, h = 1);

      for (a = [0 : 90 : 360]) {
        rotate(a) translate([8, 0, 0]) {
          cylinder(d = 7.5, h = 2);
        }
      }
    }

    cylinder(d = 7.5, h = 2);
  }

  cylinder(d = 3, h = 2);

  translate([1, 0, 0]) cube([1.5, 1.5, 4], center = true);
}
