use <../src/helical_gear.scad>

z = 15;
d = 15;
m = d / z;
h = 5;
ha = 30;

helical_gear(d / 2, m, h, ha, slices=100);
