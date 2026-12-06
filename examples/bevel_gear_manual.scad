use <../src/spur_gear.scad>

$fn = 32;

h = 2;
a = 45;

d = 8;
z = 20;
m = d / z;

s = 1 - (2 * h / d) * tan(a);

echo(s);

linear_extrude(h, scale=s)
  spur_gear(d / 2, m);
