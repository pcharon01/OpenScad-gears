# OpenScad gears

This started as an experiment to understand gear design and geometry,
but it might be usable in actual projects.

## Spur gears

Spur gears are the simplest type of gears, but are the base building block of almost all mechanical power transmission systems. The library provides a module to build involute spur gears, given a pitch radius, a module, and optional pressure angle, addendum and dedendum values.

Module signature: `module spur_gear(rp, m, pa=20, a=-1, d=-1)`.

Example usage:

```
z = 15;
d = 15;
m = d / z;

translate([30, 0, 0])
linear_extrude(5)
  spur_gear(d / 2, m);
```

![Example of gear with dp = 15 and z = 15 (m = 1)](images/spur_gear.png)

More information available in [src/spur_gear.scad](src/spur_gear.scad)

## Bevel gear

Bevel gears enables transmitting mechanical power between aligned but angled shafts. The module provided by the library is similar to the spur gear module, but includes a height parameter `h`, and a `theta` parameter which denotes the angle between the gear teeth and the vertical axis in degrees.

Module signature: `module conical_gear(rp, m, h, theta, pa=20, a=-1, d=-1)`.

Example usage:

```
h = 2;
theta = 30;

d = 8;
z = 20;
m = d / z;

conical_gear(d / 2, m, h, theta);
```

![Example bevel gear with dp = 8 and z = 20 (m = 0.4), h = 2 and theta = 30](images/bevel_gear.png)

More information available in [src/bevel_gear.scad](src/bevel_gear.scad)

## Licensing

This project is licensed under the 
[0-clause BSD licence](https://opensource.org/license/0bsd). See
[LICENCE.md](./LICENCE.md).