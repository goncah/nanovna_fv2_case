// Rugged handheld case for the NanoVNA-F V2
// SPDX-License-Identifier: CC-BY-SA-4.0
//
// Two parts, no supports: a tray with two handles and a screw-on bezel.
// The halves meet at the height of the controls on the bottom edge, so every
// opening is an open notch while printing.
//
// Assembled axes: x to the right, y towards the SMA ports, z towards the user.
// The origin is the centre of the VNA, on the outer back face of the case.

/* [What to show] */
PART = "assembly"; // [assembly, exploded, tray, bezel, gauge_end, gauge_front, check]
// Handles on the tray
HANDLES = "both"; // [both, left, right, none]
// Engraved below the display: your callsign, for example
LABEL = "NanoVNA-F V2";
// Draw the VNA in the assembly views
SHOW_VNA = true;
// Collision check to run with PART = "check" (see the README)
CHECK = 1; // [1:5]

/* [VNA size - measure yours] */
VNA_W = 75;
VNA_L = 130;
VNA_H = 22;
// Display opening: width, length, and distance from the port end to its centre
WIN_W = 63.5;
WIN_L = 102.5;
WIN_FROM_TOP = 61.2;

/* [Controls on the bottom edge] */
// x positions are from the centre line, depths are from the display face
USB_C_X = -26.1;
SWITCH_X = -15.6;
USB_A_X = -3.0;
LED_X = 8.9;
LED_DEPTH = 6.8;
BUTTON_X = [16.3, 22.8, 29.8];
CTRL_DEPTH = 9.8;  // also where the two halves meet
// Openings: [left, right]; the first one is shared by USB-C, switch and USB-A
PORT_SLOT = [-33.2, 5.7];
BUTTON_SLOT = [12.2, 34.0];
SLOT_H = 10.5;

/* [Fit] */
CLR_X = 0.4;    // each side
CLR_Y = 0.5;    // each end
CLR_Z = 0.8;    // total; the crush ribs on the floor take it up
LAP_CLR = 0.2;  // between the halves

/* [Case] */
BACK = 3.0;
FRONT = 2.8;
WALL = 3.2;
WALL_BOTTOM = 3.6;
CORNER_R = 6;
CHAMFER = 1.2;

/* [Handles] */
GRIP_GAP = 25;  // room for the fingers
GRIP_W = 16;
GRIP_H = 22;

/* [Screws: 4 x M3x20 cap or button head, 4 x M3 hex nut] */
SCREW_LEN = 20;
SCREW_D = 3.4;
HEAD_D = 6.4;
HEAD_DEPTH = 3.2;
NUT_AF = 5.7;
NUT_H = 2.6;
BOSS_X = 46.5;
BOSS_Y = 52;
BOSS_R = 8;

/* [Hidden] */
LAYER = 0.2;
e = 0.01;
T = BACK + VNA_H + CLR_Z + FRONT;            // total thickness
ZF = T - FRONT;                              // display face of the VNA
SPLIT = ZF - CTRL_DEPTH;
CW = VNA_W + 2*CLR_X;
CY = VNA_L/2 + CLR_Y;                        // cavity end
OW = CW + 2*WALL;
Y0 = -CY - WALL_BOTTOM;
Y1 = CY + WALL;
WIN_Y = VNA_L/2 - WIN_FROM_TOP;
LAP_T = 1.5;
LAP_H = 2;
STOP_X = 28;                                 // half width of the end stops
NUT_TOP = T - HEAD_DEPTH - SCREW_LEN + NUT_H;
FONT = "Liberation Sans:style=Bold";

// ---------------------------------------------------------------- helpers
module rrect(w, l, r) { offset(r, $fn=64) square([w - 2*r, l - 2*r], center=true); }

// Extrude child 2D with a 45 degree chamfer on the z = 0 edge
module plate(h, c=CHAMFER) {
    n = round(c/LAYER);
    for (i = [0:n-1]) translate([0, 0, i*LAYER])
        linear_extrude(LAYER + e) offset(delta=-(c - i*LAYER)) children();
    translate([0, 0, c]) linear_extrude(h - c) children();
}

module body2d() hull() for (x = [-1, 1]) {
    translate([x*(OW/2 - CORNER_R), Y0 + CORNER_R]) circle(CORNER_R, $fn=96);
    // small radius at the open end, where the side walls finish
    translate([x*(OW/2 - 1.6), Y1 - 1.6]) circle(1.6, $fn=48);
}

module outline2d() {
    // the double offset fillets the corners between ears and body
    offset(-5, $fn=64) offset(5, $fn=64) {
        body2d();
        for (x = [-1, 1], y = [-1, 1]) hull() {
            translate([x*BOSS_X, y*BOSS_Y]) circle(BOSS_R, $fn=64);
            translate([x*(OW/2 - 3), y*BOSS_Y]) square([2, 2*BOSS_R], center=true);
        }
    }
}

module cavity2d() {
    // open towards the ports
    translate([-CW/2, -CY]) square([CW, 2*CY + 20]);
}

// Interlocking lip along both long sides
module lap2d(g=0) {
    translate([-CW/2 - LAP_T - g, -CY + 5 - g]) square([CW + 2*(LAP_T + g), 2*CY - 9 + 2*g]);
}

// Room for the heads of the four panel screws on the bottom edge
module head_relief2d() {
    for (x = [-34, 34]) translate([x - 3, -CY - 1.5]) square([6, 3]);
}

// Opening through the bottom wall, flared outwards. dir = +1/-1 runs it out
// through the open side of the tray/bezel.
module slot(span, dir) {
    w = span[1] - span[0];
    module s(g, t) rotate([90, 0, 0]) linear_extrude(t) hull()
        for (k = [0, 1]) translate([0, k*dir*12]) rrect(w + 2*g, SLOT_H + 2*g, 2 + g);
    translate([(span[0] + span[1])/2, 0, SPLIT]) {
        translate([0, -CY + 1, 0]) s(0, WALL_BOTTOM + 2);
        hull() {
            translate([0, Y0 + 1.5, 0]) s(0, e);
            translate([0, Y0 + e, 0]) s(1.5, 1);
        }
    }
}

module controls(dir) {
    slot(PORT_SLOT, dir);
    slot(BUTTON_SLOT, dir);
    translate([LED_X, -CY + 1, ZF - LED_DEPTH]) rotate([90, 0, 0])
        cylinder(d=3.2, h=WALL_BOTTOM + 2, $fn=32);
}

// Pocket from z = 0 up to `depth` with a screw hole above it. The two thin
// steps let the slicer bridge the pocket ceiling without supports.
module pocket_and_hole(depth, h) {
    translate([0, 0, -1]) linear_extrude(depth + 1) children();
    translate([0, 0, depth - e]) linear_extrude(LAYER + e)
        intersection() { children(); square([SCREW_D, 20], center=true); }
    translate([0, 0, depth - e]) linear_extrude(2*LAYER + e)
        square(SCREW_D, center=true);
    cylinder(d=SCREW_D, h=h, $fn=32);
}

module at_screws() {
    for (x = [-1, 1], y = [-1, 1]) translate([x*BOSS_X, y*BOSS_Y]) children();
}

module crush_rib(len, h) {  // triangular ridge along +z, pointing to +x
    linear_extrude(len) polygon([[-e, -0.7], [h, -0.1], [h, 0.1], [-e, 0.7]]);
}

// ---------------------------------------------------------------- handles
module puck(h) {
    r = GRIP_W/2;
    c = 2.6;   // 45 degree chamfer on the bed side
    t = 4;     // rounded on the other side
    rotate_extrude($fn=72) polygon(concat(
        [[0, 0], [r - c, 0], [r, c]],
        [for (a = [0:15:90]) [r - t + t*cos(a), h - t + t*sin(a)]],
        [[0, h]]));
}

module handle() {  // right hand side
    bx = OW/2 + GRIP_GAP + GRIP_W/2;
    r = 13;
    // [x, y, height]: low beside the ears, full height along the grip
    half = concat(
        [[BOSS_X, BOSS_Y, SPLIT], [bx - r, BOSS_Y, SPLIT]],
        [for (a = [82.5:-7.5:0]) [bx - r + r*cos(a), BOSS_Y - r + r*sin(a),
                              SPLIT + (GRIP_H - SPLIT)*(90 - a)/90]]);
    n = len(half);
    path = concat(half, [for (i = [n-1:-1:0]) [half[i][0], -half[i][1], half[i][2]]]);
    for (i = [0:len(path) - 2]) hull() for (p = [path[i], path[i+1]])
        translate([p[0], p[1], 0]) puck(p[2]);
}

// ---------------------------------------------------------------- tray
module tray(ribs=true) {
    difference() {
        union() {
            plate(SPLIT) outline2d();
            if (HANDLES == "both" || HANDLES == "right") handle();
            if (HANDLES == "both" || HANDLES == "left") mirror([1, 0, 0]) handle();
            translate([0, 0, SPLIT - 1]) linear_extrude(LAP_H + 1) lap2d();
        }
        translate([0, 0, BACK]) linear_extrude(T) { cavity2d(); head_relief2d(); }
        controls(1);
        at_screws() pocket_and_hole(NUT_TOP, T) circle(d=NUT_AF/cos(30), $fn=6);
    }
    // end stop: passes under the SMA connectors
    translate([0, CY, BACK - e]) rotate([90, 0, 90]) translate([0, 0, -STOP_X])
        linear_extrude(2*STOP_X) polygon([[0, -1], [WALL, -1], [WALL, 4.1], [WALL - 1, 5.1], [0, 5.1]]);
    if (ribs) {
        for (x = [-20, 20]) translate([x, 55, BACK]) rotate([90, 0, 0]) rotate(90) crush_rib(110, 0.6);
        for (s = [0, 180], y = [-40, 40]) rotate(s) translate([-CW/2, y, BACK - e]) crush_rib(SPLIT - BACK - 1, 0.3);
        for (x = [-12, 23]) translate([x, -CY, BACK - e]) rotate(90) crush_rib(6, 0.4);
    }
}

// ---------------------------------------------------------------- bezel
module icon_row() {
    translate([USB_C_X - 1.8, 0]) text("USB", size=3.4, font=FONT, halign="center", valign="center");
    translate([SWITCH_X + 1.4, 0]) text("ON", size=3.4, font=FONT, halign="center", valign="center");
    translate([SWITCH_X - 3.8, 0]) rotate(180) circle(1.7, $fn=3);
    translate([USB_A_X, 0]) text("5V", size=3.4, font=FONT, halign="center", valign="center");
    translate([BUTTON_X[0], 0]) rotate(180) circle(2.2, $fn=3);
    translate([BUTTON_X[1], 0]) square(3.2, center=true);
    translate([BUTTON_X[2], 0]) circle(2.2, $fn=3);
}

module labels2d() {
    translate([-21.5, 63]) text("PORT 2", size=4, font=FONT, halign="center", valign="center");
    translate([ 21.5, 63]) text("PORT 1", size=4, font=FONT, halign="center", valign="center");
    translate([0, -55.5]) text(LABEL, size=5, font=FONT, halign="center", valign="center");
    translate([0, -63.8]) icon_row();
}

module bezel() {
    difference() {
        translate([0, 0, T]) mirror([0, 0, 1]) plate(T - SPLIT) outline2d();
        // VNA
        translate([0, 0, SPLIT - 1]) linear_extrude(ZF - SPLIT + 1) { cavity2d(); head_relief2d(); }
        // step for the tray's tongue
        translate([0, 0, SPLIT - 1]) linear_extrude(LAP_H + LAP_CLR + 1) lap2d(LAP_CLR);
        controls(-1);
        // display, bevelled so that thumbs reach the edge of the touch screen
        translate([0, WIN_Y, 0]) {
            translate([0, 0, SPLIT]) linear_extrude(T) rrect(WIN_W, WIN_L, 3);
            hull() {
                translate([0, 0, T - 2]) linear_extrude(e) rrect(WIN_W, WIN_L, 3);
                translate([0, 0, T]) linear_extrude(e) rrect(WIN_W + 4, WIN_L + 4, 5);
            }
        }
        at_screws() translate([0, 0, T]) mirror([0, 0, 1])
            pocket_and_hole(HEAD_DEPTH, T) circle(d=HEAD_D, $fn=48);
        translate([0, 0, T - 0.6]) linear_extrude(1)
            labels2d();
    }
    // end stop: ends above the SMA nuts and stiffens the strip over the ports
    translate([-STOP_X, CY, ZF - 1.6]) cube([2*STOP_X, WALL - CHAMFER, 1.6 + e]);
}

// ---------------------------------------------------------------- fit gauges
// Fits over the bottom end of the VNA. Seen from outside, like the real wall.
module gauge_end() {
    module slots2d() translate([0, -CTRL_DEPTH]) for (s = [PORT_SLOT, BUTTON_SLOT])
        translate([(s[0] + s[1])/2, 0]) rrect(s[1] - s[0], SLOT_H, 2);
    h = VNA_H + CLR_Z;
    mirror([1, 0, 0]) difference() {     // inside faces up on the bed
        linear_extrude(6.6) translate([0, -h/2]) rrect(CW + 3.2, h + 3.2, 2);
        translate([0, -h/2, 1.6]) linear_extrude(10) square([CW, h], center=true);
        translate([0, 0, -1]) linear_extrude(5) {
            slots2d();
            translate([LED_X, -LED_DEPTH]) circle(1.6, $fn=32);
        }
    }
}

// Lay it on the VNA: checks length, width and the display opening.
module gauge_front() {
    linear_extrude(0.8) difference() {
        square([VNA_W, VNA_L], center=true);
        translate([0, WIN_Y]) rrect(WIN_W, WIN_L, 3);
        for (x = [-21.5, 21.5]) translate([x, VNA_L/2]) circle(2, $fn=32);
    }
}

// ---------------------------------------------------------------- stand-in VNA
module vna(up=0) {
    z = ZF - VNA_H;
    module up() { if (up == 0) children(); else hull() { children(); translate([0, 0, up]) children(); } }
    color("#26282b") difference() {
        translate([0, 0, z]) linear_extrude(VNA_H + up) rrect(VNA_W, VNA_L, 1);
        if (up == 0) translate([0, WIN_Y, ZF - 1]) linear_extrude(2) rrect(61.5, 100.6, 2);
    }
    if (up == 0) color("#10151c") translate([0, WIN_Y + 0.4, ZF - 1]) linear_extrude(0.1) rrect(58.6, 96, 0.5);
    for (x = [-21.4, 21.4]) up() translate([x, VNA_L/2 - e, ZF - 7.4]) rotate([-90, 0, 0]) {
        color("#d8b13c") cylinder(d=9.4, h=2, $fn=6);
        color("#d8b13c") cylinder(d=6.3, h=10, $fn=32);
    }
    // panel screws, if their heads stand proud
    color("#777") for (x = [-34.5, 34.5], d = [3, 19], y = [-1, 1]) up()
        translate([x, y*VNA_L/2, ZF - d]) rotate([-90*y, 0, 0]) cylinder(d=5, h=1, $fn=24);
    color("#111") for (x = BUTTON_X) up()
        translate([x, -VNA_L/2, ZF - 10]) rotate([90, 0, 0]) cylinder(d=3.7, h=1.8, $fn=24);
    color("#aaa") up() translate([SWITCH_X - 1, -VNA_L/2 - 1.2, ZF - 10.6]) cube([2, 1.3, 2]);
    if (up == 0) color("#bbb") {
        translate([USB_C_X, -VNA_L/2 + 0.1, ZF - 8.8]) rotate([90, 0, 0]) linear_extrude(0.2) rrect(9, 3.3, 1.6);
        translate([USB_A_X, -VNA_L/2 + 0.1, ZF - 10.6]) rotate([90, 0, 0]) linear_extrude(0.2) rrect(13.4, 6.2, 0.5);
    }
}

// Bodies that must pass through the openings: plugs, a fingertip, SMA adapters
module access() {
    translate([USB_C_X, 0, ZF - 8.8]) rotate([90, 0, 0]) linear_extrude(90) rrect(12.5, 7, 2);
    translate([USB_A_X, 0, ZF - 10.6]) rotate([90, 0, 0]) linear_extrude(90) rrect(16, 8, 1);
    for (x = [-21.4, 21.4]) {
        translate([x, 0, ZF - 7.4]) rotate([-90, 0, 0]) cylinder(d=10.8, h=100, $fn=48);
        translate([x, Y1 + 1.5, ZF - 7.4]) rotate([-90, 0, 0]) cylinder(d=20, h=30, $fn=48);
    }
    for (x = BUTTON_X) translate([x, 0, ZF - 10]) rotate([90, 0, 0]) cylinder(d=6, h=90, $fn=32);
}

module check() {
    if (CHECK == 1) intersection() { tray(); bezel(); }
    if (CHECK == 2) intersection() { tray(ribs=false); vna(40); }  // VNA drops in
    if (CHECK == 3) intersection() { bezel(); vna(); }
    if (CHECK == 4) intersection() { tray(); access(); }
    if (CHECK == 5) intersection() { bezel(); access(); }
}

module screws(dz=0) color("#c9ccd1") at_screws() {
    translate([0, 0, T - HEAD_DEPTH + dz]) { cylinder(d=5.5, h=3, $fn=32); translate([0, 0, -SCREW_LEN]) cylinder(d=3, h=SCREW_LEN, $fn=24); }
    translate([0, 0, NUT_TOP - 2.4 - dz*0.5]) cylinder(d=6.3, h=2.4, $fn=6);
}

module assembly(x=0) {
    color("#e8731a") tray();
    if (SHOW_VNA) translate([0, 0, x*0.9]) vna();
    color("#3a3f45") translate([0, 0, x*2]) bezel();
    screws(x*2.8);
}

// ---------------------------------------------------------------- output
if (PART == "assembly") assembly();
if (PART == "exploded") assembly(30);
if (PART == "tray") tray();
if (PART == "bezel") translate([0, 0, T]) rotate([0, 180, 0]) bezel();
if (PART == "gauge_end") gauge_end();
if (PART == "gauge_front") gauge_front();
if (PART == "check") check();
