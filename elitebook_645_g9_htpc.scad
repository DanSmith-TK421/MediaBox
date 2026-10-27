// ===========================================================================
// HP EliteBook 645 G9 Headless TV PC Enclosure - v5 (Ultra-Slim Console, No 2.5" Bay)
// Target Material: PETG / ASA | Layer Height: 0.20mm | Walls: 4
// ===========================================================================
//
// COORDINATE SYSTEM ("laptop frame", used for every hardware position below):
//   Looking at the UNDERSIDE of the laptop (bottom cover removed) with the
//   HINGE AT THE BOTTOM - i.e. exactly the view in Reference Pics photo
//   PXL_20261025_100633829.jpg.
//   X = mm from the laptop's LEFT outer edge  (daughterboard / RJ-45 side)
//   Y = mm from the HINGE (rear) outer edge   (battery side is high Y)
//   The enclosure keeps this orientation: the side you see in the photos faces
//   the lid, so the fan draws air in through the lid grille as it did through
//   the bottom cover.
//
// ALL HARDWARE POSITIONS ARE PHOTO ESTIMATES (+/-5 mm). Verify with the test
// plates and calipers before printing the base. See docs/MEASUREMENTS.md.
// ===========================================================================

$fn = 48;

/* [Render Selection] */
render_part       = "assembly"; // ["assembly", "open_view", "internals", "base", "lid", "test_plate_main", "test_plate_left"]
show_internals    = true;       // Show the hardware mockup in assembly/open_view
keep_wwan         = false;      // Unused in slim console mode
include_vesa_ears = false;      // External perimeter ears (false = sleek standalone console look)
include_vesa_keyholes = true;   // Integrated 100x100mm underside VESA keyhole slots

/* [Enclosure] */
lap_origin   = [2.0, 2.0];  // Laptop-frame point that maps to the inner cavity's corner
inner_length = 318.0;       // X: laptop X 2..320
inner_width  = 160.0;       // Y: laptop Y 2..162 - board front edge (148) + the front-right lid post with ~4.5 mm to spare
inner_height = 17.5;        // Ultra-slim: 15.0 mm RJ-45 jack height + 2.5 mm lid clearance (no bulky HDD)
wall_thick   = 3.0;
port_wall_t  = 1.4;         // Wall thinned to this around port cutouts so plugs seat fully
floor_thick  = 2.0;         // 2 mm floor with hex grilles under heat zones
lid_clearance = 0.6;        // Gap each side between the lid's locating lip and the base walls (allows for SLS +/-0.4 %)
lid_thick    = 2.0;         // Rigid 2.0 mm lid with integral fan shroud
corner_rad   = 5.0;

/* [Board mounting] */
standoff_h   = 5.0;   // Gap under the board (keyboard side faces the floor) - MEASURE components on that side.
                      // The board stays 7 mm above the outside bottom
pcb_th       = 1.2;   // Laptop boards are typically 1.0-1.2 mm
pcb_top      = standoff_h + pcb_th;  // Height of board top surface above the inner floor
standoff_od  = 6.0;
m2_insert_id = 3.2;   // Hole for M2 heat-set insert (check your insert supplier's recommended hole)
m3_insert_id = 4.0;   // Hole for M3 heat-set insert (check supplier)
m3_clear     = 3.4;

// Main board outline (laptop frame) - photo estimate
main_board_outline = [
    [119, 148], [318, 148], [318, 28], [140, 28], [140, 42], [119, 62]
];

// Main board screw holes (calibrated from close-up tape photos; HP uses M2 x 2.5 screws)
main_board_holes = [
    [127, 141],  // Front-left copper hole (M2xL2.5), next to SSD connector
    [209, 141],  // Front-middle copper hole (M2xL2.5), left of battery connector
    [216,  92],  // Centre copper hole BETWEEN the two DDR4 SODIMM slots (revealed under RAM shield)
    [276, 143],  // Front-right hole, just left of the WWAN M.2 connector
    [158,  36],  // Rear-left copper hole (M2xL2.5), at left end of VRM inductors
    [294,  33]   // Rear-right hole, near Wi-Fi 6E card / right hinge
];

// Left I/O daughterboard (Model X85A-IO/B, DAX85AP18C0), PCB X 7..33, Y 24..135
daughter_outline = [[7, 24], [33, 24], [33, 135], [7, 135]];
daughter_holes   = [[9.5, 131], [16.0, 29]];

// Thermal module (fan + heatsink + 2 heat pipes - one rigid assembly screwed over the CPU)
fan_center     = [86.0, 64.0];  // Impeller centre (tape: 236 mm from right edge)
fan_intake_r   = 24.0;          // Radius of the fan's intake opening (impeller ~49 mm)
fan_housing    = [[35, 30], [136, 113]];  // Bounding box of the fan housing
fan_top_z      = standoff_h + 8.0;  // Top of the fan housing above the inner floor (13.0 mm)
fan_holes      = [[36.5, 111.0], [38.0, 42.0], [131.0, 66.0]];  // Fan fixing tabs (from close-up photos)
fin_stack      = [[52, 12], [140, 30]];   // Heatsink fins along the hinge, exhausting rearward (-Y)
cpu_plate      = [[183, 50], [248, 84]];  // CPU cold plate / 4-screw frame

// Other components (bounding boxes, laptop frame)
ram_shield     = [[141, 87], [297, 138]];  // 2x DDR4 SODIMM (green sticks under black shield)
ssd_box        = [[33, 116], [121, 138]];  // M.2 2280 NVMe, connector at right end (X~121)
ssd_screw      = [35.0, 126.0];            // SSD far-end screw (tape: 96 mm from front -> Y=126)
ssd_post_h     = pcb_top + 1.5;            // Post height for the SSD end screw
wlan_box       = [[282, 46], [306, 72]];   // M.2 2230 Wi-Fi 6E card (CE UK)
wwan_box       = [[282, 146], [314, 188]]; // M.2 WWAN slot
wwan_screw     = [298, 186];
ribbon_box     = [[33, 100], [121, 118]];  // Daughterboard FFC ribbon (runs under the SSD)

/* [Ports] - [Y_centre, width, height, Z_centre above board top] */
// Right wall, from hinge (Y=0) forward (measured directly off close-up photo tape):
//   18..26 mm  = 4.5 mm DC barrel input (centre 22.0)
//   42..56 mm  = USB-A #1 (centre 49.0)
//   63..77 mm  = USB-A #2 (centre 70.0)
//   85..95 mm  = USB-C PD power + DP 1.4 (centre 90.0)
//  100..116 mm = HDMI 2.0 (centre 108.0)
right_ports = [
    [ 22.0,  9.0,  9.0, 2.0],  // HP 4.5 mm DC-in barrel jack (9 mm clearance opening for blue-tip plug collar)
    [ 49.0, 14.6,  7.2, 2.0],  // USB-A 5 Gbps (#1, rear-most)
    [ 70.0, 14.6,  7.2, 2.0],  // USB-A 5 Gbps (#2, middle)
    [ 90.0, 10.0,  4.6, 1.5],  // USB-C 10 Gbps (USB PD power input + DP 1.4)
    [108.0, 16.2,  7.0, 2.0]   // HDMI 2.0
];
// Left wall (daughterboard X85A-IO/B, measured from close-up tape):
//   33..50 mm = RJ-45 drop-jaw (centre 41.5)
//   59..73 mm = USB-A 5 Gbps (centre 66.0)
left_ports = [
    [ 41.5, 17.0, 14.0, 1.8],  // RJ-45 Gigabit Ethernet
    [ 66.0, 14.6,  7.2, 2.0]   // USB-A 5 Gbps
];
include_audio_cutout = false;
audio_port = [116.0, 6.5, 6.5, 2.0];

/* [Power button & branding] */
pwr_btn_x      = 292.0;   // Power button near front-right corner
pwr_btn_z      = 8.5;     // Above inner floor: 10.5 mm above outside bottom, centered in the 19.5 mm front wall
pwr_btn_d      = 12.2;    // M12 threaded momentary illuminated push button
exhaust_x      = [46.0, 138.0];  // Rear-wall exhaust louvre, aligned with the fin stack
exhaust_z      = [4.0, 14.0];    // Above the inner floor (level with the fin stack)

// Lid hex grille panels [[x0, y0], [x1, y1]] (laptop frame), plus the round fan intake grille.
lid_grilles = [
    [[142,  70], [290, 138]],  // Over the CPU & dual DDR4 SODIMM RAM slots
    [[ 16,  96], [112, 142]],  // Over the NVMe SSD and daughterboard
    [[ 58,  12], [130,  32]]   // Over the rear fin stack
];
lid_emblem_at  = [216, 42];  // Debossed emblem + wordmark, in the solid rear-center band

// Floor hex grille panels (laptop frame). Solid bands are left down the two keyhole columns
// so a VESA-hung box keeps a solid load path from each keyhole to the walls.
floor_grilles = [
    [[ 44,  92], [112, 150]],  // Under the SSD
    [[152,  44], [236, 136]],  // Under the main board, between the keyhole columns
    [[252,  44], [300, 136]]   // Under the main board, right of the keyhole columns
];
floor_fan_grille_r = 22.0;   // Round grille under the blower's lower intake

/* [VESA Mounts] */
vesa_spacing      = 100;     // 100 mm standard VESA horizontal spacing (external ears)
vesa_center_x     = 205;     // Shifted right of the exhaust fin stack (ears at X=155 and X=255)
vesa_keyhole_cx   = 195.0;   // Underside VESA keyhole centre X (X holes at 145 and 245 mm)
vesa_keyhole_cy   = 83.0;    // Underside VESA keyhole centre Y (Y holes at 33 and 133 mm)

// Zip-tie anchors [X, Y, rotation] (laptop frame)
ziptie_anchors = [[45, 138, 0], [150, 152, 0], [250, 152, 0]];

// ===========================================================================
// HELPERS
// ===========================================================================

// Place children at a laptop-frame XY position, Z above the inner floor
module at(p, z = 0) {
    translate([wall_thick + p[0] - lap_origin[0], wall_thick + p[1] - lap_origin[1], floor_thick + z])
        children();
}

module box_at(b, z0, h) {
    at(b[0], z0) cube([b[1][0] - b[0][0], b[1][1] - b[0][1], h]);
}

module rounded_box(l, w, h, r) {
    rad = max(0.1, r);
    hull() for (x = [rad, l - rad], y = [rad, w - rad])
        translate([x, y, 0]) cylinder(r = rad, h = h);
}

module hex_grille(radius, hex_d, spacing, h) {
    step_x = (hex_d + spacing) * cos(30);
    step_y = (hex_d + spacing);
    max_r = radius - hex_d / 2;
    union() {
        for (x = [-radius : step_x : radius], y = [-radius : step_y : radius]) {
            off = (round(x / step_x) % 2 == 0) ? 0 : step_y / 2;
            if (norm([x, y + off]) <= max_r) {
                translate([x, y + off, -0.5]) cylinder(d = hex_d, h = h + 1, $fn = 6);
            }
        }
    }
}

// Hex holes filling a laptop-frame rectangle b = [[x0, y0], [x1, y1]] (whole hexes only), skipping
// any hole whose centre lies within r of a keep-out [x, y, r] (enclosure frame). Cuts z = -0.5..h + 0.5
module hex_field(b, hex_d, spacing, h, keepouts = []) {
    step_x = (hex_d + spacing) * cos(30);
    step_y = hex_d + spacing;
    x0 = cx(b[0][0]) + hex_d / 2;  x1 = cx(b[1][0]) - hex_d / 2;
    y0 = cy(b[0][1]) + hex_d / 2;  y1 = cy(b[1][1]) - hex_d / 2;
    render() union() {
        for (i = [0 : floor((x1 - x0) / step_x)], j = [0 : floor((y1 - y0) / step_y)]) {
            p = [x0 + i * step_x, y0 + j * step_y + (i % 2) * step_y / 2];
            if (p[1] <= y1 && len([for (k = keepouts) if (norm(p - [k[0], k[1]]) < k[2]) 1]) == 0)
                translate([p[0], p[1], -0.5]) cylinder(d = hex_d, h = h + 1, $fn = 6);
        }
    }
}

module ziptie_anchor() {
    difference() {
        translate([-4.5, -2.7, 0]) cube([9, 5.4, 3.8]);  // 1.4 mm bridge over the strap slot (resin-safe)
        translate([-1.9, -3.2, 0.8]) cube([3.8, 6.4, 1.6]);
    }
}

module m2_standoff(h) {
    difference() {
        union() {
            cylinder(d = standoff_od, h = h);
            cylinder(d1 = standoff_od + 3, d2 = standoff_od, h = 1.5);
        }
        translate([0, 0, 0.6]) cylinder(d = m2_insert_id, h = h);
    }
}

// ===========================================================================
// ENCLOSURE BASE
// ===========================================================================
total_l = inner_length + 2 * wall_thick;
total_w = inner_width  + 2 * wall_thick;
total_h = floor_thick + inner_height;

function cy(y) = wall_thick + y - lap_origin[1];   // laptop Y -> enclosure Y
function cx(x) = wall_thick + x - lap_origin[0];   // laptop X -> enclosure X

module port_cut(side, p) {
    // side: 1 = right wall, 0 = left wall. p = [y_centre, w, h, z_centre_above_board]
    y0 = cy(p[0]) - p[1] / 2;
    z0 = floor_thick + pcb_top + p[3] - p[2] / 2;
    xo = (side == 1) ? total_l - wall_thick - 1 : -1;
    // Through-cut
    translate([xo, y0, z0]) cube([wall_thick + 2, p[1], p[2]]);
    // Thin the wall around the port from the outside
    xp = (side == 1) ? total_l - (wall_thick - port_wall_t) : -1;
    zr = max(z0 - 2.5, 1.2);
    translate([xp, y0 - 2.5, zr]) cube([wall_thick - port_wall_t + 1, p[1] + 5, z0 + p[2] + 2.5 - zr]);
}

module vesa_ears() {
    ear_h  = floor_thick + 5.0;  // 7.0 mm thick reinforced ear pad
    guss_h = 16.0;               // Structural gusset height up the case wall
    for (dx = [-vesa_spacing / 2, vesa_spacing / 2], side = [0, 1]) {
        ear_y = side == 0 ? -11 : total_w + 11;
        edge  = side == 0 ? 3 : total_w - 3;
        cx_e  = vesa_center_x + dx;
        difference() {
            union() {
                hull() {
                    translate([cx_e, ear_y, 0]) cylinder(d = 20, h = ear_h);
                    translate([cx_e, edge,  0]) cylinder(d = 28, h = ear_h);
                }
                for (rx = [-8, 4.5]) hull() {
                    translate([cx_e + rx, side == 0 ? -11 : total_w + 1, 0]) cube([3.5, 10, ear_h]);
                    translate([cx_e + rx, side == 0 ? 0 : total_w - 3, 0])   cube([3.5, 3, guss_h]);
                }
            }
            translate([cx_e, ear_y, -1]) cylinder(d = 4.5, h = guss_h + 2);
            translate([cx_e, ear_y, ear_h]) cylinder(d = 10.5, h = guss_h);
        }
    }
}

// "DANDROID TV" wordmark with the O drawn as a play button, centred on the origin (2D)
module dandroid_wordmark(size = 4.5) {
    k = size / 5.2;
    translate([-26.09 * k, 0]) difference() {
        offset(r = -0.2) offset(r = 0.2) union() {
            text("DANDROID TV", size = size, font = "Liberation Sans:style=Bold", spacing = 1.06, valign = "center");
            translate([30.15 * k, 0]) scale([k, 0.93 * k]) circle(d = 4.3);
        }
        translate([30.15 * k, 0]) scale(k) polygon([[-0.9, -1.25], [-0.9, 1.25], [1.35, 0]]);
    }
}

// Droid-head TV emblem: robot dome with eyes and antennae over a TV screen with a play button (2D)
module droid_tv_emblem() {
    offset(r = -0.2) offset(r = 0.2) translate([0, -3.25]) {
        difference() {
            union() {
                translate([0, 4.5]) intersection() { circle(r = 9); translate([-9, 0]) square([18, 9]); }  // dome
                translate([0, -2.5]) offset(r = 1.2) square([15.6, 9.6], center = true);                   // screen body
            }
            for (ex = [-3.4, 3.4]) translate([ex, 8.2]) circle(r = 1.1);                // eyes
            translate([0, 4.6]) square([22, 1.0], center = true);                       // neck gap
            translate([0, -2.5]) offset(r = 0.6) square([12, 6.6], center = true);      // screen window
        }
        translate([0.6, -2.5]) polygon([[-2, -2.6], [-2, 2.6], [2.8, 0]]);              // play button
        for (s = [-1, 1]) rotate(s * 28) translate([-0.55, 11.6]) square([1.1, 3.6]);   // antennae
    }
}

module dandroid_tv_front_badge() {
    emblem_scale = 0.50;                       // ~11.8 mm emblem, cleanly fits inside 19.5 mm wall
    emblem_half  = 9.6 * emblem_scale;
    word_size    = 4.2;
    word_half    = 25.6 * word_size / 5.2;
    word_x       = emblem_half + 2.5 + word_half;
    end_gap      = total_l - cx(pwr_btn_x) - pwr_btn_d / 2;
    translate([end_gap + word_x + word_half, total_w + 0.5, floor_thick + pwr_btn_z])
    rotate([90, 0, 0])
    linear_extrude(1.3)
    scale([-1, 1]) {
        scale(emblem_scale) droid_tv_emblem();
        translate([word_x, 0]) dandroid_wordmark(word_size);
    }
}

module vesa_keyhole(x, y) {
    translate([x, y, -0.5]) cylinder(d = 9.2, h = floor_thick + 1.0);
    hull() {
        translate([x, y, -0.5]) cylinder(d = 4.6, h = floor_thick + 1.0);
        translate([x, y + 8.0, -0.5]) cylinder(d = 4.6, h = floor_thick + 1.0);
    }
}

module dc_jack_cradle() {
    jack_y_ctr = cy(22.0);
    jack_w = 9.4;   // width along Y
    jack_d = 10.5;  // depth inward from wall
    lift   = standoff_h - 4.0;
    jack_h = 8.5 + lift;
    x_inner = total_l - wall_thick;

    // Solid backing wall
    translate([x_inner - jack_d - 2.5, jack_y_ctr - jack_w/2 - 2.0, floor_thick])
        cube([2.5, jack_w + 4.0, jack_h]);

    // Rear guide wall
    translate([x_inner - jack_d - 2.5, jack_y_ctr - jack_w/2 - 2.0, floor_thick])
        cube([jack_d + 2.5, 2.0, jack_h]);

    // Front guide wall with wiring exit slot toward motherboard header
    difference() {
        translate([x_inner - jack_d - 2.5, jack_y_ctr + jack_w/2, floor_thick])
            cube([jack_d + 2.5, 2.0, jack_h]);
        translate([x_inner - jack_d - 3.0, jack_y_ctr + jack_w/2 - 0.5, floor_thick + 2.0 + lift])
            cube([jack_d + 4.0, 3.0, jack_h]);
    }

    // Floor riser pad to align jack with the 9 mm port cutout
    translate([x_inner - jack_d, jack_y_ctr - jack_w/2, floor_thick])
        cube([jack_d, jack_w, 2.0 + lift]);
}

// Floor grille keep-outs [x, y, r] (enclosure frame)
function floor_keepouts() = concat(
    [for (p = concat(main_board_holes, daughter_holes, fan_holes, [ssd_screw])) [cx(p[0]), cy(p[1]), 8]],
    [for (z = ziptie_anchors) [cx(z[0]), cy(z[1]), 9]],
    [for (dx = [-50, 50]) for (dy = [-50, 50]) [vesa_keyhole_cx + dx, vesa_keyhole_cy + dy + 4, 15]]);

module enclosure_base() {
    difference() {
        union() {
            rounded_box(total_l, total_w, total_h, corner_rad);
            if (include_vesa_ears) vesa_ears();
        }
        // Cavity
        translate([wall_thick, wall_thick, floor_thick])
            rounded_box(inner_length, inner_width, inner_height + 1, corner_rad - wall_thick);

        // Underside stick-on rubber foot recesses (for standalone tabletop use)
        for (fx = [22, total_l - 22], fy = [22, total_w - 22])
            translate([fx, fy, -0.1]) cylinder(d = 12.5, h = 0.7);

        // Underside VESA 100x100 keyhole slots (sliding locking TV mount)
        if (include_vesa_keyholes) {
            for (dx = [-50, 50], dy = [-50, 50])
                vesa_keyhole(vesa_keyhole_cx + dx, vesa_keyhole_cy + dy);
        }

        // Ports
        for (p = right_ports) port_cut(1, p);
        for (p = left_ports)  port_cut(0, p);
        if (include_audio_cutout) port_cut(1, audio_port);

        // Rear exhaust louvre (hinge side, Y = 0) aligned with the fin stack
        for (x = [cx(exhaust_x[0]) : 6.5 : cx(exhaust_x[1]) - 4.5])
            translate([x, -1, floor_thick + exhaust_z[0]]) cube([4.5, wall_thick + 2, exhaust_z[1] - exhaust_z[0]]);

        // Front wall (battery side): M12 illuminated push button + debossed "DANDROID TV" logo
        translate([cx(pwr_btn_x), total_w + 1, floor_thick + pwr_btn_z]) rotate([90, 0, 0])
            cylinder(d = pwr_btn_d, h = wall_thick + 2);
        dandroid_tv_front_badge();

        // Floor hex grilles: under the blower's lower intake, the SSD and the main board
        translate([cx(fan_center[0]), cy(fan_center[1]), -0.5]) hex_grille(floor_fan_grille_r, 5.0, 1.6, floor_thick + 1);
        for (g = floor_grilles) hex_field(g, 5.0, 1.6, floor_thick, floor_keepouts());
    }

    // Main board + daughterboard standoffs (M2 inserts)
    for (p = concat(main_board_holes, daughter_holes)) at(p, -0.1) m2_standoff(standoff_h + 0.1);
    // Thermal module fixing posts
    for (p = fan_holes) at(p, -0.1) m2_standoff(standoff_h + 0.1);
    // SSD end post
    at(ssd_screw, -0.1) m2_standoff(ssd_post_h + 0.1);
    if (keep_wwan) at(wwan_screw, -0.1) m2_standoff(ssd_post_h + 0.1);

    // HP 4.5 mm DC-in cable harness jack retention cradle
    dc_jack_cradle();

    // Zip-tie anchors
    for (z = ziptie_anchors) at([z[0], z[1]], -0.1) rotate([0, 0, z[2]]) ziptie_anchor();

    // Lid corner posts (M3 inserts)
    for (c = [[wall_thick + 5, wall_thick + 5], [total_l - wall_thick - 5, wall_thick + 5],
              [wall_thick + 5, total_w - wall_thick - 5], [total_l - wall_thick - 5, total_w - wall_thick - 5]])
        translate([c[0], c[1], floor_thick - 0.1]) difference() {
            cylinder(d = 9, h = inner_height + 0.1);
            translate([0, 0, inner_height - 6.5]) cylinder(d = m3_insert_id, h = 7);
        }
}

// ===========================================================================
// LID
// ===========================================================================
module enclosure_lid() {
    lip_h = 2.0;
    tol   = lid_clearance;
    shroud_h = inner_height - fan_top_z - 0.5;  // Seals down onto the fan housing (~4 mm)
    corners = [[wall_thick + 5, wall_thick + 5], [total_l - wall_thick - 5, wall_thick + 5],
               [wall_thick + 5, total_w - wall_thick - 5], [total_l - wall_thick - 5, total_w - wall_thick - 5]];
    fc = [cx(fan_center[0]), cy(fan_center[1])];

    difference() {
        union() {
            rounded_box(total_l, total_w, lid_thick, corner_rad);
            // Locating lip outer
            translate([wall_thick + tol, wall_thick + tol, -lip_h])
                rounded_box(inner_length - 2 * tol, inner_width - 2 * tol, lip_h + 0.5, 1.6);
            // Fan intake shroud outer
            if (shroud_h > 0.5)
                translate([fc[0], fc[1], -shroud_h])
                    cylinder(r = fan_intake_r + 2.0, h = shroud_h + 0.5);
        }

        // Locating lip inner hollow
        translate([wall_thick + tol + 2, wall_thick + tol + 2, -lip_h - 0.5])
            rounded_box(inner_length - 2 * tol - 4, inner_width - 2 * tol - 4, lip_h + 1.5, 0.5);

        // Fan shroud inner bore
        if (shroud_h > 0.5)
            translate([fc[0], fc[1], -shroud_h - 0.5])
                cylinder(r = fan_intake_r, h = shroud_h + 1.5);

        for (c = corners) {
            translate([c[0] < total_l / 2 ? -1 : c[0] - 5.25, c[1] < total_w / 2 ? -1 : c[1] - 5.25, -lip_h - 0.5])
                cube([(c[0] < total_l / 2 ? c[0] + 5.25 : total_l - c[0] + 5.25) + 1,
                      (c[1] < total_w / 2 ? c[1] + 5.25 : total_w - c[1] + 5.25) + 1, lip_h + 0.5]);
            translate([c[0], c[1], -lip_h - 1]) cylinder(d = m3_clear, h = lid_thick + lip_h + 2);
            // Shallow head recess leaves a 1.5 mm seat (resin-safe); M3 heads sit ~1.1 mm proud
            translate([c[0], c[1], 1.5]) cylinder(d = 6.2, h = 2);
        }
        translate([fc[0], fc[1], -lip_h - 0.5]) hex_grille(fan_intake_r, 5.0, 1.6, lid_thick + lip_h + 1);
        for (g = lid_grilles) hex_field(g, 5.0, 1.6, lid_thick);

        // Top lid debossed droid-TV emblem + wordmark, rotated 180 degrees
        // so it reads correctly when facing the front (power button) face
        translate([cx(lid_emblem_at[0]), cy(lid_emblem_at[1]), lid_thick - 0.6])
        linear_extrude(1.0)
        rotate([0, 0, 180]) {
            translate([-31, 0]) droid_tv_emblem();
            translate([12, 0]) dandroid_wordmark(5.0);
        }
    }
}

// ===========================================================================
// HARDWARE MOCKUP (photo-based)
// ===========================================================================
module internal_hardware_mockup() {
    // Main board
    color("#0f4c81") at([0, 0], standoff_h) difference() {
        linear_extrude(pcb_th) polygon(main_board_outline);
        for (p = main_board_holes) translate([p[0], p[1], -1]) cylinder(d = 2.4, h = 4);
    }
    // Daughterboard
    color("#1d5c96") at([0, 0], standoff_h) linear_extrude(pcb_th) polygon(daughter_outline);
    // Screws
    color("#b87333") for (p = concat(main_board_holes, daughter_holes)) at(p, pcb_top) cylinder(d = 4.2, h = 1.0);

    // Ports - right
    for (p = right_ports) color("#c0c5ce")
        at([316 - 14, p[0] - p[1] / 2], pcb_top + p[3] - p[2] / 2) cube([18, p[1], p[2]]);
    // HP 4.5 mm DC-in blue-tip power connector mockup
    color("#1e293b") at([318 - 10.5, 22 - 4.5], standoff_h) cube([10.5, 9.0, 8.5]);
    color("#0284c7") at([318, 22], pcb_top + 2.0) rotate([0, 90, 0]) cylinder(d = 4.5, h = 6);
    // Ports - left
    for (p = left_ports) color("#c0c5ce")
        at([2, p[0] - p[1] / 2], pcb_top + p[3] - p[2] / 2) cube([p[1] > 16 ? 22 : 15, p[1], p[2]]);

    // Thermal module
    color("#25282c") difference() {
        hull() {
            at([fan_center[0], fan_center[1]], standoff_h - 0.5) cylinder(r = 36, h = fan_top_z - standoff_h + 0.5);
            box_at([[fan_housing[0][0], fan_housing[0][1]], [fan_housing[1][0], fan_housing[0][1] + 20]], standoff_h - 0.5, fan_top_z - standoff_h + 0.5);
        }
        at(fan_center, fan_top_z - 1.5) cylinder(r = fan_intake_r, h = 3);
    }
    color("#3b4048") at(fan_center, standoff_h + 1) cylinder(r = fan_intake_r - 4, h = fan_top_z - standoff_h - 1.5);
    color("#9ca3af") for (x = [fin_stack[0][0] : 1.8 : fin_stack[1][0] - 1])
        at([x, fin_stack[0][1]], 3) cube([0.6, fin_stack[1][1] - fin_stack[0][1], 10]);
    color("#2c3038") box_at(cpu_plate, pcb_top, 2.5);
    color("#1f2328") for (dy = [0, 9]) hull() {
        at([fin_stack[1][0] - 4, 24 + dy], 8) sphere(d = 6);
        at([140, 46 + dy], pcb_top + 3.5) sphere(d = 6);
    }
    color("#1f2328") for (dy = [0, 9]) hull() {
        at([140, 46 + dy], pcb_top + 3.5) sphere(d = 6);
        at([cpu_plate[1][0] - 6, 58 + dy], pcb_top + 3.5) sphere(d = 6);
    }

    // Dual DDR4 SODIMMs
    color("#15803d") box_at([[142, 88], [210, 118]], pcb_top + 1.2, 3.2);
    color("#15803d") box_at([[222, 88], [290, 118]], pcb_top + 1.2, 3.2);
    color("#1f2937") for (sx = [148, 165, 182, 198, 228, 245, 262, 278])
        at([sx, 95], pcb_top + 4.4) cube([7, 10, 0.8]);
    color("#e8c9b0") box_at(ribbon_box, standoff_h - 1.0, 0.3);
    color("#1f2937") box_at(ssd_box, pcb_top + 1.0, 2.3);
    color("#f8fafc") box_at([[ssd_box[0][0] + 50, ssd_box[0][1] + 2], [ssd_box[1][0] - 8, ssd_box[1][1] - 2]], pcb_top + 3.3, 0.1);
    color("#1e6f40") box_at(wlan_box, pcb_top + 1.0, 1.5);
    if (keep_wwan) {
        color("#15803d") box_at(wwan_box, pcb_top + 1.0, 1.6);
        color("#c0c5ce") at([wwan_box[0][0] + 2, wwan_box[0][1] + 10], pcb_top + 2.6) cube([16, 14.5, 7.0]);
    }

    // 12 mm illuminated stainless steel power button with LED ring
    front_in = lap_origin[1] + inner_width;
    color("#e2e8f0") at([pwr_btn_x, front_in + 2], pwr_btn_z) rotate([90, 0, 0]) cylinder(d = 11.8, h = 14);
    color("#38bdf8") at([pwr_btn_x, front_in + 2.5], pwr_btn_z) rotate([90, 0, 0]) difference() {
        cylinder(d = 9.8, h = 1.0);
        translate([0, 0, -0.5]) cylinder(d = 7.4, h = 2.0);
    }
}

// ===========================================================================
// TEST PLATES (1.2 mm - print first, lay on the real boards)
// ===========================================================================
module test_plate(holes, outline) {
    minx = min([for (p = holes) p[0]]) - 8;  maxx = max([for (p = holes) p[0]]) + 8;
    miny = min([for (p = holes) p[1]]) - 8;  maxy = max([for (p = holes) p[1]]) + 8;
    translate([-minx, -miny, 0]) difference() {
        union() {
            translate([minx, miny, 0]) cube([maxx - minx, maxy - miny, 1.2]);
            for (p = holes) translate([p[0], p[1], 1.1]) cylinder(d = 6, h = 1.0);
            if (len(outline) > 0) intersection() {
                translate([minx, miny, 0]) cube([maxx - minx, maxy - miny, 2]);
                linear_extrude(1.8) difference() { offset(r = 0.6) polygon(outline); offset(r = -0.6) polygon(outline); }
            }
        }
        for (p = holes) translate([p[0], p[1], -1]) cylinder(d = 2.3, h = 5);
        translate([minx + 15, miny + 15, -1]) cube([max(1, maxx - minx - 30), max(1, maxy - miny - 30), 5]);
    }
}

// ===========================================================================
// RENDER DISPATCH
// ===========================================================================
if (render_part == "base") {
    enclosure_base();
} else if (render_part == "lid") {
    translate([0, total_w, lid_thick]) rotate([180, 0, 0]) enclosure_lid();
} else if (render_part == "test_plate_main") {
    test_plate(main_board_holes, main_board_outline);
} else if (render_part == "test_plate_left") {
    test_plate(concat(daughter_holes, fan_holes, [ssd_screw]), daughter_outline);
} else if (render_part == "internals") {
    internal_hardware_mockup();
} else if (render_part == "open_view") {
    color("#2b2d2f") enclosure_base();
    if (show_internals) internal_hardware_mockup();
} else {
    color("#2b2d2f") enclosure_base();
    if (show_internals) internal_hardware_mockup();
    translate([0, 0, total_h + 20]) color("#4a6b82", 0.55) enclosure_lid();
}
