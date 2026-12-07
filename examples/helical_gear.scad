use <../src/helical_gear.scad>

z = 15;
d = 15;
m = d / z;

helical_gear(d / 2, m, 5, 15, slices=100);
