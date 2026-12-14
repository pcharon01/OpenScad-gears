use <spur_gear.scad>

function radians(d) = d * PI / 180;
function degrees(r) = r * 180 / PI;

/**
 * \brief Creates an helical gear
 *
 * Creates an helical gear, i.e. a twisted spur gear.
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
module helical_gear(rp, m, h, ha, pa=20, a=-1, d=-1, slices=-1) {
  twa = 360 / (2 * PI) * h / rp * tan(ha);

  linear_extrude(h, twist=twa, slices=slices)
    spur_gear(rp, m, pa, a, d);
}
