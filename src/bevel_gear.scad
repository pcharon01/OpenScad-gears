use <spur_gear.scad>

/**
 * \brief Create a spur gear
 *
 * Creates a simple, straight spur gear.
 *
 * \param dp Pitch diameter
 * \param m Gear module
 * \param pa Pressure angle in degrees (default 20)
 * \param a Addendum, -1 is auto (default -1)
 * \param d Dedendum, -1 is auto (default -1)
*/
module conical_gear(rp, m, h, theta, pa=20, a=-1, d=-1) {
  s = 1 - (h / rp) * tan(theta);

  linear_extrude(h, scale=s)
    spur_gear(rp, m, pa, a, d);
}
