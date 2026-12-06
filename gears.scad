function radians(d) = d * PI / 180;
function degrees(r) = r * 180 / PI;

function involute_x(t) = cos(t) + radians(t) * sin(t);
function involute_y(t) = sin(t) - radians(t) * cos(t);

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
module spur_gear(rp, m, pa=20, a=-1, d=-1) {
  ra = (a == -1) ? rp + m : rp + a;
  rd = (d == -1) ? rp - 1.25 * m : rp - d;
  rb = cos(pa) * rp;

  z = (2 * rp) / m;
  ta = 360 / z;
  hta = ta / 2;

  echo("Addendum radius: ", ra);
  echo("Dedendum radius: ", rd);
  echo("Base radius: ", rb);
  echo("Teeth count: ", z);
  echo("Teeth angle: ", ta);

  circle(r=rd);

  t_end = degrees(sqrt((ra / rb) ^ 2 - 1));

  points = [[0, 0],
    for (t = [0 : 0.1 : t_end]) [
      rb * involute_x(t),
      rb * involute_y(t)
    ],

    for (t = [t_end:-0.1:0]) [
      cos(hta) * rb * involute_x(t) + sin(hta) * rb * involute_y(t),
      sin(hta) * rb * involute_x(t) - cos(hta) * rb * involute_y(t)
    ]
  ];

  for (a = [0:ta:360]) {
    rotate(a) {
      polygon(points);

    }
  }
}

spur_gear(10, 1, pa = 20);
