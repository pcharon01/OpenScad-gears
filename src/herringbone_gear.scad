use <helical_gear.scad>

/**
 * \brief Creates an helical gear
 *
 * Creates an herringbone_gear gear, i.e. a double helical gear..
 *
 * \param rp Pitch radius
 * \param m Gear module
 * \param h Gear height
 * \param ha Helix angle
 * \param pa Pressure angle (default 20)
 * \param a Addendum, -1 is auto (default -1)
 * \param d Dedendum. -1 is auto (default -1)
 * \param slices Slices parameter for linear_extrude (default -1)
*/
module herringbone_gear(rp, m, h, ha, pa=20, a=-1, d=-1, slices=-1) {
  helical_gear(rp, m, h/2, ha, pa, a, d, slices);

  twa = 360 / (2 * PI) * (h / 2) / rp * tan(ha);

  translate([0, 0, h / 2]) rotate([0, 0, -twa])
    helical_gear(rp, m, h/2, -ha, pa, a, d, slices);
}
