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

## Helical gear

Helical gears allows transmitting higher loads and quieter operation than simple spur gears; however, they create laterak thrust.The provided module is similar to the spur gear module, but adds two parameters: the gear height `h`, the helix angle `ha`, and a `slices` parameter which is passed as is to the `linear_extrude` function.

Module signature: `module helical_gear(rp, m, h, ha, pa=20, a=-1, d=-1, slices=-1)`

Example usage:

```
z = 15;
d = 15;
m = d / z;

helical_gear(d / 2, m, 5, 15, slices=100);
```

![Example helical gear with dp = 15 and z = 15 (m = 1), h = 5 and ha = 15](images/helical_gear.png)

## Licensing

This project is licensed under the 
[0-clause BSD licence](https://opensource.org/license/0bsd). See
[LICENCE.md](./LICENCE.md).

## Acknowledgements

Several information sources have been used for the elaboration of this project:

 * Articles available at [KHK Stock Gears](https://khkgears.net/new/gear_knowledge/), in particular the [Basic Gear Terminology and Calculation](https://khkgears.net/new/gear_knowledge/abcs_of_gears-b/basic_gear_terminology_calculation.html) article
 * Several articles from Wikipedia, including ["Gear"](https://en.wikipedia.org/wiki/Gear) and ["Spur Gear"](https://en.wikipedia.org/wiki/Spur_gear)
 * CED Engineering course ["Basic Gear Fundamentals"](https://www.cedengineering.com/courses/basic-gear-fundamentals) by Robert P. Tata (PDF [here](https://www.cedengineering.com/userfiles/Basic%20Gear%20Fundamentals%20R1.pdf))
 * GitHub repository ["pd-gears"](https://github.com/sadr0b0t/pd-gears) from [sadr0b0t](https://github.com/sadr0b0t)
 * GitHub repository ["MCAD/involute_gears.scad"](https://github.com/openscad/MCAD/blob/master/involute_gears.scad), extract from ["MCAD"](https://github.com/openscad/MCAD/tree/master) by [openscad](https://github.com/openscad)
 * GitHub gist ["involute_gear_2d.scad"](https://gist.github.com/triffid/fd57832765fb67485599) by [triffid](https://gist.github.com/triffid)

While I dislike AI, I have to admit I sporadically asked questions to LLMs. They provided no useful information though.