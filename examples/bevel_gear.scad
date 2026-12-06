use <../src/bevel_gear.scad>

h = 2;
theta = 30;

d = 8;
z = 20;
m = d / z;

conical_gear(d / 2, m, h, theta);
