// Apollo R PRO-1 box for mounting ABOVE the drywall: square, no flange, no drywall legs.
// The closed cover sits on the back of the drywall so the radars look through it without touching it.
// Fixing: a 300 x 18 x 2.8mm flat mending plate stood on edge between the box and the side of the joist.
// The box bolts to the plate's last two holes (36mm apart, centre to centre)
// with M4 countersunk bolts into captive nuts, countersinks facing the joist so the heads sit flush.
// Slide the box along the joist away from the light hole and screw whichever plate holes you can reach into the joist.
// Either of the two bolt walls can face the joist.
// PCB tabs from the original ceiling-mount brackets (tab-foot-*.dxf): fit the board tilted, LD2412 end first.
// Print cover-down, no supports.
// xfmr_box adds a closed 28 x 35mm box on the USB-C end for a mains-to-5V module (HLK-10M05), with its own lid (part "xfmr_lid").
cover_t    = 1.2;    // closed cover under the sensor; kept thin so the radar sees through it
sensor_h   = 12.2;   // PCB surface to the face of the small radar board, its pins clipped short
sensor_gap = 0.7;
pcb_len    = 57.47;
pcb_width  = 45.6;
pcb_diag   = 68;
pcb_gap    = 0.25;
half       = 31.5;   // outside of the box, half its width (63mm square)
h          = 33;     // box height
xfmr_box   = true;    // transformer box on the USB-C (-x) end, printed with the box
screw_z    = xfmr_box ? 25 : 9; // bolt centres, up from the drywall face. 9: middle of the 18mm plate resting on the drywall; 25 with the transformer box, plate higher up
screw_x    = [-18, 18]; // the plate's last two holes, 36mm apart
screw_d    = 4.5;    // M4 clearance
nut_flats  = 6.75;   // M4 nut, measured
nut_points = 7.8;    // nut_flats / cos(30)
nut_fit    = 0.3;    // slot width over the flats: tight enough that the nut can't turn
nut_t      = 3.2;
skin       = 2.4;    // plastic between the bracket and the nut
ld2450_y   = 4.5;
ld2450_gap = 8;
lid_t      = 2;      // lid plate
skirt_h    = 3;      // lid skirt that presses into the box (RJ45 jack tops out about 29.3, the skirt bottom is at h - 3)
skirt_t    = 1.6;
fit        = 0.15;   // gap per side between skirt and box: friction fit, raise it if the lid is too tight
usb_x      = -(pcb_len / 2 - 3.5); // USB-C centre: 3.5mm in from the LD2412 (-x) short edge, centred between the long sides
usb_in     = usb_x + 4.5;          // hole edge toward the board centre: fixed, don't move it
usb_hole   = [7, 12];              // grows outward from usb_in to x = -27.735: notches the skirt, leaving it 1.1mm thick here
usb_r      = 0.5;                  // corner radius
poe_x0     = -(pcb_len / 2 - 13.5); // RJ45 hole starts 13.5mm in from the same short edge, centred between the long sides
poe_hole   = [17, 16.5];            // along the board x across it; square corners because the jack comes right up to the lid
poe_vent_x = [6 : 6 : 24];          // the vent at x = 0 would run into the RJ45 hole
lid_port   = "usb";                // which hole the lid gets: "usb" or "poe"
vent_x     = [0 : 6 : 24];        // vent slot centres
vent       = [2.5, 36];         // vent slot size
xfmr_in    = [28, 35]; // its inside: out from the end wall x along it
xfmr_wall  = 2;
xfmr_floor = 2;       // on the drywall, under the mains side
cable_hole = [usb_hole.y, usb_hole.x]; // one at each short (28mm) end of its lid, same size as the USB hole so the plug fits through
cable_r    = usb_r;
zip_slot   = [5, 2.5]; // zip-tie slot through both long walls of the transformer box, at bolt height: along x (tie width) by z
// LD6004 option: the LD2450 comes off and an HLK-LD6004 lies antenna-down on the cover beside where it was (+y side),
// with a 3.3 V regulator board for the LD6004 (AMS1117 module, fed from the header's 5 V) on the floor the LD2450 left. The LD2450's 2 x 4 2mm header
// (x 19..26.5, y -9.2..-1.2) and the floor under it stay clear for the jumper wires. Positions from r-pro-1-pcb.obj:
// nothing on the R PRO-1 hangs lower than z 11.7 (ESP32 module) over either pocket; the 10mm electrolytic starts at y 13.5.
ld6004      = true;
// Carrier (needs ld6004): a cradle that takes over the box's job. It carries the PCB tabs on two end walls and the
// LD6004 / regulator frames on a floor plate, so on the bench the R PRO-1 rolls into it LD2412-end first exactly as
// it did into the box, everything gets wired, and the loaded cradle drops straight down into a plain box.
// The lid skirt lands on the cradle's end walls and holds it all down. The box grows 1.4mm at each end to fit them.
// Print the cradle plate-down, no supports. Hold the two small boards in their frames with a dot of double-sided tape.
carrier     = true;
ld_size     = [35, 7];   // LD6004 outline, measured
ld_pcb_t    = 1.8;       // measured
ld_aip_h    = 1.14;      // antenna package above its PCB, measured: it rests on the cover
ld_rib      = [[2.5, 3.5], [26, 28]]; // ribs the PCB rests on, mm from the antenna-package end (that end faces -x)
ld_pos      = [-12, 2.5]; // pocket corner
ld_cover    = 1.5;       // cover under the LD6004: half a wavelength of 60GHz in PETG/PLA, so the plastic itself reflects least
reg_board   = [25.6, 11.3];   // 3.3 V regulator, components up, wires soldered to its top pads: AMS1117 module, measured.
                              // The Mini-360 used before was [17.35, 11.73] with reg_pos [-6, -12.8].
reg_board_t = 1;
reg_h       = 4.5;       // with its inductor, only for the preview and the clearance check
reg_pos     = [17 - 1.2 - 26.4, -12.8]; // pocket corner, on the floor the LD2450 left: its frame ends where the header corridor starts
push_depth  = 16.2;      // box top down to the back of the R PRO-1 with the cradle in, measured (the model says 17.2)
push_extra  = 0.2;       // posts reach this far past it so the lid presses the board onto its tabs
push_posts  = [[-1, 1, 6], [1, -1, 6], [1, 1, 6], [-1, -1, 4]]; // [x side, y side, size] in box coords; -x,-y has a part 4mm in
reg_extra   = [0.4, 0.4]; // on top of clr: printed holes come out ~0.25 small (17.4 x 11.4 printed 17.15 x 11.35)
clr         = 0.2;       // gap round each board, per side
frame_t     = 1.2;
frame_over  = 0.5;
wire_room   = 3;         // solder and wire bends above the LD6004 pads
parts_low   = 11.7;      // lowest R PRO-1 part over the pockets
plate_t     = 2;         // cradle floor plate: solid wherever nothing needs to come through it (1.2 and struts flexed)
lip         = [1.2, 7];  // lip along each long edge, width x top z, kept 0.3 off the R PRO-1 parts (the electrolytic hangs to z 4.05)
header      = [[19, -9.2], [26.5, -1.2]]; // LD2450 header, open floor under it for the pins and wires
cradle_t    = 1.2;       // cradle end walls
cradle_clr  = 0.2;       // cradle to box, per side
ld2412_fp   = [[-29, -18.5], [-15, 18.5]]; // floor the LD2412 board covers (face 0.7 above the cover): the plate stays off it
rail_in     = 19.5;      // the plate's long-edge rails run from here out to the cavity wall, past the LD2412
part          = "box";  // "box", "lid", "xfmr_lid", "combo_lid" (both lids as one piece), "carrier", "xiao_carrier" or "brace_foot"
// brace_foot: an L. The box's bolt wall alone (same holes and nut traps), with a foot on the drywall reaching in from its
// outside face, for a plate end that can't be screwed into the joist. Print foot-down, no supports.
foot_len      = 20;     // foot depth from the wall's outside face
foot_t        = 2.4;    // foot thickness (the box cover is only cover_t)
foot_web      = 5;      // triangular support strip where the foot joins the wall, each leg
preview_parts = false;
check_fit     = false;
// XIAO cradle (part "xiao_carrier"): no R PRO-1. The same box, lid and transformer bay hold a Seeed XIAO ESP32-C5/C6,
// the LD6004, an HLK-LD2412 and the AMS1117. The LD6004 keeps its place over the box's antenna pad. The XIAO stands on
// end under the lid's USB-C hole, components toward the end wall, header pins toward the middle, held as in
// ~/dev/3d-prints/ld6004-ceiling-mount. The AMS1117 stands on its long edge in a slot between the LD6004 and the rail,
// pads facing the LD6004, and the second radar (LD2412 or LD2410C) lies face-down on ledges just above the box cover in a
// closed window, centred between the -y edge and the LD6004. Frames that meet share one xc_wall.
xiao_size   = [17.8, 21]; // width, length (USB-C at the top end)
xiao_pcb_t  = 1.15;       // measured
pin_row     = 7.62;       // header rows, from the centre line
pin_tail    = 1.85;       // header tails standing proud of the component face
radar2      = "ld2412";   // second radar: "ld2412" or "ld2410c"
r2_size     = radar2 == "ld2410c" ? [22, 16] : [28, 11]; // LD2410C from Hi-Link's drawing, LD2412 from listings: measure yours
r2_t        = 1.2;        // guess; only sets the frame height
xc_wall     = 1;          // wall between two pockets
xc_zt       = h - skirt_h - 0.5;       // XIAO's top (USB-C) end, just under the lid skirt
xc_reg_x    = -12;        // AMS1117 slot start; the slot's y runs from the LD6004 frame to the rail
xc_reg_wall = 9;          // slot walls' top z: the board stands from the plate to z 14.5, the rail behind it to xc_rail.y
xc_r2_x     = -13;        // second radar pocket corner x; its y is centred on the free floor
xc_ledge    = [1.5, 0.6]; // ledges the second radar rests on, all round, so the loaded cradle holds it on the bench: width x thickness (its air gap to the cover)
xc_rail     = [6, 12];    // rail along the +y long edge, tied into both end walls so the cradle can't flex: width x top z (lid posts stop at 16.6)

pcb_z = cover_t + sensor_h + sensor_gap;
cav_gx = carrier ? pcb_gap + cradle_t + cradle_clr : pcb_gap; // box cavity past the PCB, at the ends
cav_gy = carrier ? pcb_gap + cradle_clr : pcb_gap;            // and along the long sides
half_x = half + cav_gx - pcb_gap;                             // end walls keep their thickness
zip_x  = -half_x - 4; // zip-tie slot centre, next to the radar box
cy    = pcb_width / 2 + pcb_gap;

lp = [ld_size.x + 2 * clr, ld_size.y + 2 * clr];
mp = reg_board + [2, 2] * clr + reg_extra;
ld_top = ld_cover + ld_aip_h + ld_pcb_t;
xc_usb_x  = usb_in - usb_hole.x / 2;             // lid USB-C hole centre
xiao_x    = xc_usb_x + 1.63;                     // component face of the XIAO: its receptacle is centred 1.63 in front of it
xc_hw     = xiao_size.x / 2 + clr;
xc_zp     = xc_zt - xiao_size.y;                 // XIAO's lower end
xc_xt     = xiao_x + xiao_pcb_t + 0.15;          // tongue face behind the XIAO
xc_end    = -(pcb_len / 2 + pcb_gap);            // inside face of the cradle's -x end wall
xc_rp     = [xc_reg_x, ld_pos.y + lp.y + frame_t]; // AMS1117 slot corner
xc_rs     = [mp.x, pcb_width / 2 + pcb_gap - xc_rail.x - xc_rp.y]; // slot: along x, and the gap to the rail
lp2       = r2_size + [2, 2] * clr;
xc_l2     = [xc_r2_x, (-(pcb_width / 2 + pcb_gap) + ld_pos.y - frame_t - lp2.y) / 2]; // centred between the -y edge and the LD6004 frame

assert(!ld6004 || ld_top + wire_room <= parts_low - 1, "LD6004 runs into the R PRO-1's parts");
assert(!ld6004 || cover_t + (carrier ? plate_t : 0) + reg_h <= parts_low - 1, "regulator runs into the R PRO-1's parts");
assert(!carrier || ld6004, "the carrier holds the LD6004");
assert(!carrier || ld2412_fp[1].x <= ld_pos.x - frame_t && rail_in >= ld2412_fp[1].y + 1, "cradle plate runs under the LD2412");
assert(!carrier || reg_pos.y - frame_t >= -rail_in, "regulator frame meets the rail oddly");
assert(!carrier || cover_t + plate_t <= 4.05 - 0.5, "plate runs into the electrolytic");
assert(!ld6004 || ld_top + frame_over < pcb_z - 2.25 - 6.06, "LD6004 frame reaches the PCB tab ramps");
assert(!ld6004 || ld_pos.y - frame_t >= 0.5 && ld_pos.y + lp.y + frame_t <= 13, "LD6004 frame must stay between the LD2450 header line and the electrolytic");
assert(!ld6004 || ld_pos.x - frame_t >= -15, "LD6004 frame runs under the LD2412");
assert(!ld6004 || reg_pos.x + mp.x + frame_t <= 17 && reg_pos.y + mp.y + frame_t <= ld_pos.y - frame_t, "regulator frame blocks the header corridor or the LD6004");
assert(norm([xc_l2.x + lp2.x + frame_t, xc_l2.y]) <= pcb_diag / 2 + pcb_gap, "XIAO cradle: radar pocket runs into the rounded corner");
assert(xc_l2.y + lp2.y + xc_wall <= ld_pos.y - frame_t && xc_l2.y - frame_t >= -(pcb_width / 2 + pcb_gap) + 1, "XIAO cradle: radar pocket runs into the LD6004 frame or the -y edge");
assert(xc_rs.y >= reg_h + 2 * clr, "XIAO cradle: AMS1117 slot narrower than the board");
assert(xc_rp.x - frame_t >= ld_pos.x - frame_t && xc_rp.x + xc_rs.x + frame_t <= ld_pos.x + lp.x + frame_t, "XIAO cradle: AMS1117 slot runs past the LD6004 frame");
assert(cover_t + plate_t + reg_board.y <= h - push_depth - push_extra - 1, "XIAO cradle: standing AMS1117 reaches the lid posts' height");
assert(xc_xt + 5 <= ld_pos.x - frame_t, "XIAO cradle: XIAO plinth runs into the LD6004 frame");
assert(xiao_x - pin_tail - 0.25 - 1.6 >= xc_end, "XIAO cradle: XIAO lips past the end wall");
assert(xc_zp - cover_t - plate_t >= 4, "XIAO cradle: no room under the XIAO's jumper plugs");
assert(xc_hw + 1.6 <= pcb_width / 2 - 6, "XIAO cradle: runs under a lid post");
assert(half_x - (carrier ? pcb_len / 2 + cav_gx : 29.3) >= 1.6, "end walls thinner than 1.6mm");
assert(half - skin - nut_t - 0.6 - (pcb_width / 2 + cav_gy) >= 0.8, "no room for the nut traps");
assert(h >= pcb_z + 4, "walls end below the PCB");
assert(screw_z - nut_points / 2 - 0.2 > cover_t, "nut slot cuts into the cover");
assert(max(screw_x) + (nut_flats + nut_fit) / 2 <= half - 1.6, "nut slot runs out of the wall");

// PCB tab outlines (the ledges the board rolls onto), one per end, taken from the original ceiling-mount brackets
module foot(s) import(s < 0 ? "tab-foot-usb-end.dxf" : "tab-foot-far-end.dxf");

module prism(pts, y0, y1) translate([0, (y0 + y1) / 2, 0]) rotate([90, 0, 0]) linear_extrude(y1 - y0, center = true) polygon(pts);

module tabs() for (s = [-1, 1]) translate([s * pcb_gap, 0, 0]) {
    zb = pcb_z - 2.25;
    translate([0, 0, zb]) linear_extrude(2.25) foot(s);
    intersection() {
        translate([0, 0, zb - 6]) linear_extrude(6) foot(s);
        if (s < 0) mirror([1, 0, 0]) prism([[23.24, zb], [29.3, zb], [29.3, zb - 6.06]], -50, 50);
        else {
            prism([[23.24, zb], [29.3, zb], [29.3, zb - 6.06]], ld2450_y, 50);
            prism([[27.99, zb], [29.3, zb], [29.3, zb - 1.31]], -50, ld2450_y);
        }
    }
}

module outline(g) outline2(g, g);
module outline2(gx, gy) intersection() {
    square([pcb_len + 2 * gx, pcb_width + 2 * gy], center = true);
    circle(d = pcb_diag + 2 * gx, $fn = 180);
}

module shell() difference() {
        translate([-half_x, -half, 0]) cube([2 * half_x, 2 * half, h]);
        translate([0, 0, cover_t]) linear_extrude(h) outline2(cav_gx, cav_gy);
        for (a = [0, 180], x = screw_x) rotate(a) translate([x, 0, screw_z]) {
            rotate([-90, 0, 0]) cylinder(d = screw_d, h = half + 1, $fn = 32);
            // nut drops in from the top point-down, flats against the slot sides so it can't turn
            translate([-(nut_flats + nut_fit) / 2, half - skin - nut_t - 0.6, -nut_points / 2 - 0.2])
                cube([nut_flats + nut_fit, nut_t + 0.6, h]);
        }
}

module mount() {
    shell();
    if (!carrier) tabs();
    if (xfmr_box) xfmr();
    if (ld6004) { if (carrier) carrier_box(); else ld6004_frames(); }
}

// solid floor except under the LD2412 and the LD2450 header; the rails run on past the LD2412 to the end wall
module carrier_plate() difference() {
    outline2(pcb_gap + cradle_t, pcb_gap);
    translate([-50, -rail_in]) square([50 + ld2412_fp[1].x, 2 * rail_in]);
    translate(header[0] - [1, 1]) square(header[1] - header[0] + [2, 2]);
}

module carrier_lip() difference() {
    e = pcb_width / 2 + pcb_gap;
    translate([0, 0, cover_t]) linear_extrude(lip.y - cover_t) intersection() {
        outline2(pcb_gap + cradle_t, pcb_gap);
        for (sy = [-1, 1]) translate([-50, sy > 0 ? e - lip.x : -e]) square([100, lip.x]);
    }
    minkowski() { rpro1_parts(pcb_z); cube(0.6, center = true); }
}

// the cradle: end walls + the box's old tabs + floor plate with the LD6004 and regulator frames
module carrier_part() difference() {
    union() {
        translate([0, 0, cover_t]) {
            linear_extrude(plate_t) carrier_plate();
            linear_extrude(h - skirt_h - cover_t) difference() { // up to the lid skirt, which presses it down
                outline2(pcb_gap + cradle_t, pcb_gap);
                outline(pcb_gap);
                square([2 * (pcb_len / 2 - 6), 100], center = true); // ends only; the long sides stay open
            }
            translate(ld_pos) ring(lp.x, lp.y, ld_top - cover_t + frame_over);
            translate(reg_pos) ring(mp.x, mp.y, plate_t + reg_board_t + frame_over + 0.5);
            for (b = ld_rib) translate([ld_pos.x + clr + b[0], ld_pos.y, 0]) cube([b[1] - b[0], lp.y, ld_cover - cover_t + ld_aip_h]);
        }
        carrier_lip();
        intersection() { tabs(); linear_extrude(h) outline2(pcb_gap + cradle_t, pcb_gap); } // the old box tabs, trimmed to the cradle
    }
    // window under the LD6004 between its two ribs: only the box's pad is in front of the antenna
    translate([ld_pos.x, ld_pos.y, 0]) for (i = [0 : len(ld_rib) - 2])
        translate([clr + ld_rib[i][1], 0, -1]) cube([ld_rib[i + 1][0] - ld_rib[i][1], lp.y, h]); // inside the frame walls only
    translate([ld_pos.x, ld_pos.y, ld_cover + ld_aip_h]) cube([lp.x, lp.y, h]); // nothing above the ribs inside the frame
}

// carrier mode, in the box: the pad under the antenna, which also keys the cradle's window
module carrier_box() {
    translate([ld_pos.x + clr + ld_rib[0][1] + clr, ld_pos.y + clr, cover_t])
        cube([ld_rib[1][0] - ld_rib[0][1] - 2 * clr, lp.y - 2 * clr, ld_cover - cover_t]);
}

// closed locating frame round an l x w pocket whose corner is at the origin
module ring(l, w, ht) difference() {
    translate([-frame_t, -frame_t, 0]) cube([l + 2 * frame_t, w + 2 * frame_t, ht]);
    translate([0, 0, -1]) cube([l, w, ht + 2]);
}

// LD6004: the pocket floor thickened to ld_cover, two ribs hold its PCB level with the antenna package on that floor.
// Regulator: a low frame so its pads stay reachable.
module ld6004_frames() translate([0, 0, cover_t]) {
    translate(ld_pos) {
        ring(lp.x, lp.y, ld_top - cover_t + frame_over);
        cube([lp.x, lp.y, ld_cover - cover_t]);
        for (b = ld_rib) translate([clr + b[0], 0, 0]) cube([b[1] - b[0], lp.y, ld_cover - cover_t + ld_aip_h]);
    }
    translate(reg_pos) ring(mp.x, mp.y, reg_board_t + frame_over + 0.5);
}

module boards() {
    color("green") translate([ld_pos.x + clr, ld_pos.y + clr, ld_cover + ld_aip_h]) cube([ld_size.x, ld_size.y, ld_pcb_t]);
    color("black") translate([ld_pos.x + clr + 4, ld_pos.y + clr + 1, ld_cover]) cube([18, ld_size.y - 2, ld_aip_h]); // antenna package, roughly
    color("royalblue") translate([reg_pos.x + clr, reg_pos.y + clr, cover_t + (carrier ? plate_t : 0)]) cube([reg_board.x, reg_board.y, reg_h]);
}

// Transformer box: its own floor and walls against the solid end wall, so mains stays out of the radar box.
module xfmr() difference() {
    translate([-half_x - xfmr_in.x - xfmr_wall, -xfmr_in.y / 2 - xfmr_wall, 0]) cube([xfmr_in.x + xfmr_wall + 0.5, xfmr_in.y + 2 * xfmr_wall, h]);
    translate([-half_x - xfmr_in.x, -xfmr_in.y / 2, xfmr_floor]) cube([xfmr_in.x, xfmr_in.y, h]);
    // the tie goes in one side, across the box, out the other and over the lid
    translate([zip_x - zip_slot.x / 2, -xfmr_in.y / 2 - xfmr_wall - 1, screw_z - zip_slot.y / 2]) cube([zip_slot.x, xfmr_in.y + 2 * xfmr_wall + 2, zip_slot.y]);
}

// its lid, same friction-fit skirt as the main lid, printed plate-down
module xfmr_lid() difference() {
    union() {
        translate([-half_x - xfmr_in.x - xfmr_wall, -xfmr_in.y / 2 - xfmr_wall, 0]) cube([xfmr_in.x + xfmr_wall, xfmr_in.y + 2 * xfmr_wall, lid_t]);
        translate([-half_x - xfmr_in.x / 2, 0, 0]) linear_extrude(lid_t + skirt_h) difference() {
            square([xfmr_in.x - 2 * fit, xfmr_in.y - 2 * fit], center = true);
            square([xfmr_in.x - 2 * fit - 2 * skirt_t, xfmr_in.y - 2 * fit - 2 * skirt_t], center = true);
        }
    }
    for (s = [-1, 1]) translate([-half_x - xfmr_in.x / 2, s * (xfmr_in.y / 2 - fit - skirt_t - cable_hole.y / 2 - 0.5), -1])
        linear_extrude(lid_t + 2) rrect(cable_hole, cable_r);   // clear of the skirt
}

module pcb() translate([0, 0, pcb_z]) linear_extrude(1.7) outline(0);

// Friction-fit lid, printed plate-down: a skirt pressed into the top of the box opening. It also keeps the nuts in.
module lid() difference() {
    union() {
        translate([-half_x, -half, 0]) cube([2 * half_x, 2 * half, lid_t]);
        linear_extrude(lid_t + skirt_h) difference() { outline2(cav_gx - fit, cav_gy - fit); outline2(cav_gx - fit - skirt_t, cav_gy - fit - skirt_t); }
        if (carrier) translate([0, 0, lid_t + h]) mirror([0, 0, 1]) mirror([0, 1, 0]) push_posts(); // flipped over onto the box
    }
    // the USB hole runs on down through the skirt, notching its inner face
    if (lid_port == "poe") translate([poe_x0, -poe_hole.y / 2, -1]) cube([poe_hole.x, poe_hole.y, lid_t + 2]);
    else translate([usb_in - usb_hole.x / 2, 0, -1]) linear_extrude(lid_t + skirt_h + 2) rrect(usb_hole, usb_r);
    for (x = lid_port == "poe" ? poe_vent_x : vent_x) if (!carrier || x + vent.x / 2 < pcb_len / 2 - 6.5) translate([x, 0, -1]) linear_extrude(lid_t + 2) rrect(vent, vent.x / 2); // fully rounded ends
}

// lid posts that press the R PRO-1 down at its four corners, in box coordinates (z = box top surface downward)
module push_posts() for (p = push_posts) translate([0, 0, h - push_depth - push_extra])
    linear_extrude(push_depth + push_extra) intersection() {
        outline(-0.3); // on the board, clear of the cradle walls
        translate([p[0] * pcb_len / 2 - (p[0] > 0 ? p[2] : 0), p[1] * pcb_width / 2 - (p[1] > 0 ? p[2] : 0)]) square(p[2]);
    }

// centred rectangle with rounded corners (hull of circles, so r = half the width still works)
module rrect(size, r) hull() for (sx = [-1, 1], sy = [-1, 1]) translate([sx * (size.x / 2 - r), sy * (size.y / 2 - r)]) circle(r = r, $fn = 32);

// ---------- XIAO cradle ----------
module xc_plate() difference() {
    outline2(pcb_gap + cradle_t, pcb_gap);
    translate(xc_l2) square(lp2); // radar window
}

// The XIAO drops in from the top. Its long edges are full of header solder, so nothing grips them:
// two lips in front bear on the rows of header tails, a tongue behind bears on the bare strip between the headers.
module xc_holder() translate([0, 0, cover_t]) {
    zp = xc_zp - cover_t;  zt = xc_zt - cover_t;
    translate([xc_end - 0.1, -xc_hw - 1.6, 0]) cube([xc_xt + 5 - xc_end + 0.1, 2 * xc_hw + 3.2, zp]);   // plinth
    for (s = [-1, 1]) {
        translate([xc_end - 0.1, s > 0 ? xc_hw : -xc_hw - 1.6, 0]) cube([xiao_x + xiao_pcb_t + 0.3 - xc_end + 0.1, 1.6, zt]); // cheek, tied to the end wall
        translate([xiao_x - pin_tail - 0.25 - 1.6, s > 0 ? pin_row - 0.9 : -xc_hw - 0.1, 0]) cube([1.6, xc_hw + 0.1 - pin_row + 0.9, zt]); // lip
    }
    translate([xc_xt, -pin_row + 1.27 + 0.45, 0]) cube([5, 2 * (pin_row - 1.27 - 0.45), zt - 3]); // tongue
}

module xc_frames() translate([0, 0, cover_t]) intersection() { linear_extrude(h) outline2(pcb_gap + cradle_t, pcb_gap); difference() {
    union() {
        translate(ld_pos) ring(lp.x, lp.y, ld_top - cover_t + frame_over);
        translate(xc_rp) ring(xc_rs.x, xc_rs.y, xc_reg_wall - cover_t); // its -y wall is the LD6004 frame's +y wall, raised
        translate(xc_l2) ring(lp2.x, lp2.y, plate_t + 1.5);
    }
    // pockets cut back out, so shared walls stay xc_wall thick and no frame reaches into a neighbour
    for (q = [[ld_pos, lp], [xc_rp, xc_rs], [xc_l2, lp2]]) translate([q[0].x, q[0].y, -1]) cube([q[1].x, q[1].y, h]);
} }

module xiao_carrier_part() difference() {
    union() {
        translate([0, 0, cover_t]) {
            linear_extrude(plate_t) xc_plate();
            linear_extrude(h - skirt_h - cover_t) difference() { // end walls up to the lid skirt, which presses the cradle down
                outline2(pcb_gap + cradle_t, pcb_gap);
                outline(pcb_gap);
                square([2 * (pcb_len / 2 - 6), 100], center = true);
            }
            for (b = ld_rib) translate([ld_pos.x + clr + b[0], ld_pos.y, 0]) cube([b[1] - b[0], lp.y, ld_cover - cover_t + ld_aip_h]);
        }
        xc_frames();
        xc_holder();
        translate([xc_l2.x, xc_l2.y, cover_t]) difference() { // radar ledges
            cube([lp2.x, lp2.y, xc_ledge.y]);
            translate([xc_ledge.x, xc_ledge.x, -1]) cube([lp2.x - 2 * xc_ledge.x, lp2.y - 2 * xc_ledge.x, xc_ledge.y + 2]);
        }
        translate([0, 0, cover_t]) linear_extrude(xc_rail.y - cover_t) intersection() {
            outline2(pcb_gap + cradle_t, pcb_gap);
            translate([-50, pcb_width / 2 + pcb_gap - xc_rail.x]) square([100, xc_rail.x]);
        }
    }
    // LD6004: the same window and rib floor as the R PRO-1 cradle, over the box's antenna pad
    translate([ld_pos.x, ld_pos.y, 0]) for (i = [0 : len(ld_rib) - 2])
        translate([clr + ld_rib[i][1], 0, -1]) cube([ld_rib[i + 1][0] - ld_rib[i][1], lp.y, h]);
    translate([ld_pos.x, ld_pos.y, ld_cover + ld_aip_h]) cube([lp.x, lp.y, h]);
}

module xc_boards() {
    color("green") translate([ld_pos.x + clr, ld_pos.y + clr, ld_cover + ld_aip_h]) cube([ld_size.x, ld_size.y, ld_pcb_t]);
    color("black") translate([ld_pos.x + clr + 4, ld_pos.y + clr + 1, ld_cover]) cube([18, ld_size.y - 2, ld_aip_h]);
    color("royalblue") translate([xc_rp.x + clr, xc_rp.y + xc_rs.y - clr - reg_h, cover_t + plate_t]) cube([reg_board.x, reg_h, reg_board.y]); // on edge, PCB against the rail
    color("darkgreen") translate([xc_l2.x + clr, xc_l2.y + clr, cover_t + xc_ledge.y]) cube([r2_size.x, r2_size.y, r2_t]);
    color("teal") translate([xiao_x, -xiao_size.x / 2, xc_zp]) cube([xiao_pcb_t, xiao_size.x, xiao_size.y]);
    color("silver") translate([xiao_x - 3.26, -4.47, xc_zt - 7.3]) cube([3.26, 8.94, 7.3 + 1.2]); // USB-C receptacle
    for (sy = [-1, 1], k = [0 : 6]) color("black") // jumper plugs on the header tails behind the board
        translate([xiao_x + xiao_pcb_t, sy * pin_row - 1.25, xc_zt - 1.6 - 2.54 * k - 1.25]) cube([14, 2.5, 2.5]);
}

use <rpro1-parts.scad>

module brace_foot() {
    wall_t = half - (pcb_width / 2 + cav_gy); // the box's bolt wall thickness
    y_in = half - wall_t;
    intersection() { shell(); translate([-half_x, y_in, 0]) cube([2 * half_x, wall_t, h]); } // wall with holes and nut traps
    translate([-half_x, half - foot_len, 0]) cube([2 * half_x, foot_len, foot_t]);
    // support strip where the foot meets the wall
    rotate(90) prism([[y_in - foot_web, foot_t], [y_in + 0.01, foot_t], [y_in + 0.01, foot_t + foot_web]], -half_x, half_x);
}

if (part == "carrier") carrier_part();
else if (part == "brace_foot") brace_foot();
else if (part == "xiao_carrier") xiao_carrier_part();
else if (part == "xiao_check") { // must be empty: boards in the cradle, cradle in the box, lid posts on the cradle
    intersection() { xiao_carrier_part(); xc_boards(); }
    intersection() { mount(); xiao_carrier_part(); }
    intersection() { translate([0, 0, h + lid_t]) mirror([0, 0, 1]) mirror([0, 1, 0]) lid(); union() { xiao_carrier_part(); xc_boards(); } }
}
else if (part == "xiao_preview") { color("gold") xiao_carrier_part(); xc_boards(); }
else if (part == "lid") lid();
else if (part == "xfmr_lid") xfmr_lid();
else if (part == "combo_lid") { lid(); xfmr_lid(); } // the two plates meet at the radar box end wall
else if (check_fit) {
    intersection() { mount(); union() { pcb(); if (ld6004) boards(); } }
    if (ld6004 && carrier) intersection() { mount(); carrier_part(); }
    if (ld6004 && carrier) intersection() { carrier_part(); union() { pcb(); rpro1_parts(pcb_z); } }
}
else { mount(); if (preview_parts) { color("green", 0.6) pcb(); if (ld6004) boards(); if (ld6004 && carrier) color("orange") carrier_part(); } }
