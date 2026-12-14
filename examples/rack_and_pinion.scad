use <../src/rack.scad>
use <../src/spur_gear.scad>

hp = 5;
m = 1;
pa = 20;
l = 20;

d = 15;

linear_extrude(5)
    rack(l, hp, m, pa = pa);

translate([0, 3 * d / 4, 0])
    linear_extrude(5)
        spur_gear(d / 2, m, pa=pa);