// Scenes for docs/images. Run docs/render.sh after print/build.sh.
// SPDX-License-Identifier: CC-BY-SA-4.0
use <../nanovna_fv2_case.scad>
X = 0;          // how far the parts are pulled apart
PULL = 0;       // stylus pulled out by this much
BEZEL = true;   // false: look inside
T = 28.6;       // case thickness, as in the model
SCREEN_Z = 24.9;

module curve() {
    f = function(x) 2 + 30*pow(abs(x)/26, 1.4);
    for (x = [-26:1:25]) hull() for (k = [x, x + 1]) translate([k, f(k)]) circle(0.5, $fn=12);
}
color("#e8731a") import("../print/stl/tray.stl", convexity=10);
translate([0, 0, 1.1*X]) {
    vna();
    color("#e8731a") panel_in_place() import("../print/stl/uhf_panel_d.stl", convexity=6);
    sockets();
    leads();
}
translate([0, 3.8, SCREEN_Z + 1.1*X]) {
    color("#f4d21f") linear_extrude(0.1) translate([0, -20]) curve();
    color("#555d66") linear_extrude(0.05) for (y = [-20:10:20]) translate([0, y]) square([54, 0.25], center=true);
    color("#ffffff") linear_extrude(0.1) translate([0, 33]) text("SWR 1.1", size=6, font="Liberation Sans:style=Bold", halign="center");
}
if (BEZEL) translate([0, 0, 2.3*X]) {
    color("#3d4349") translate([0, 0, T]) rotate([0, 180, 0]) import("../print/stl/bezel.stl", convexity=10);
    color("#f2f2f2") translate([0, 0, T - 0.6]) linear_extrude(0.45) labels2d();
}
if (BEZEL) screws(3.0*X);
translate([0, PULL + 2*X, 0]) stylus();
