use <../src/herringbone_gear.scad>

z = 15;
d = 15;
m = d / z;

herringbone_gear(d / 2, m, 5, 10, slices=2);
