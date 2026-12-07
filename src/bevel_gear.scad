use <spur_gear.scad>

/**
 * \brief Create a spur gear
 *
 * Creates a bevel gear by scaling the top layer of a linear linear
 * extrusion.
 *
 * \param rp Pitch radius
 * \param m Gear module
 * \param h Gear height
 * \param theta Angle of the teeth with the vertical axis
 * \param pa Pressure angle in degrees (default 20)
 * \param a Addendum, -1 is auto (default -1)
 * \param d Dedendum, -1 is auto (default -1)
*/
module conical_gear(rp, m, h, theta, pa=20, a=-1, d=-1) {
  s = 1 - (h / rp) * tan(theta);

  linear_extrude(h, scale=s)
    spur_gear(rp, m, pa, a, d);
}
