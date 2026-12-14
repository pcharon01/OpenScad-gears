use <../src/rack.scad>

hp = 5;
m = 1;
pa = 20;
l = 20;

linear_extrude(5)
    rack(l, hp, m, pa = pa);