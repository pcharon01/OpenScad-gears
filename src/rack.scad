/**
 * \brief Create a rack
 *
 * Creates a simple rack.
 *
 * \param l Rack length
 * \param hp Pitch height
 * \param m Module
 * \param pa Pressure angle in degrees (default 20)
 * \param a Addendum, -1 is auto (default -1)
 * \param d Dedendum, -1 is auto (default -1)
*/
module rack(l, hp, m, pa=20, a=-1, d=-1) {
    ha = (a == -1) ? hp + m : hp + a;
    hd = (d == -1) ? hp - 1.25 * m : hp - d;

    tl = (PI * m) / 2;

    n = floor(l / (2 * tl)) - 1;

    echo(n);

    da = (ha - hp) * tan(pa);
    dd = (hp - hd) * tan(pa);

    for (x = [-n:2:n]) {
        translate([x * tl, -hp / 2, 0])
        polygon([
            [-tl / 2 - dd, hd],
            [-tl / 2 + da, ha],
            [tl / 2 - da, ha],
            [tl / 2 + dd, hd]
        ]);
    }

    square([l, hd], center = true);
}