use <../src/herringbone_gear.scad>

z = 15;
d = 15;
m = d / z;
h = 5;
ha = 15;
pa = 20;

herringbone_gear(d / 2, m, h, ha, pa=pa, slices=2);
