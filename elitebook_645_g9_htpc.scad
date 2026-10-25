// ===========================================================================
// HP EliteBook 645 G9 Headless TV PC Enclosure (Parametric CAD v2)
// Target Material: PETG / ASA / ABS | Layer Height: 0.20mm | Walls: 4
// ===========================================================================

$fn = 64;

/* [Render Selection] */
// Select "base", "lid", or "test_plate" to export STLs, or "assembly" / "open_view" / "internals" to inspect
render_part = "assembly"; // ["assembly", "open_view", "internals", "base", "lid", "test_plate"]
show_internals = true;    // Show 3D mockup of EliteBook 645 G9 motherboard, cooler, RAM, SSD & I/O board

/* [Enclosure Dimensions (mm)] */
// Sized for EliteBook 645 G9 Mainboard + Left I/O Daughterboard + Blower Fan
inner_length = 265.0; // X-axis (Left-to-Right width of boards)
inner_width  = 155.0; // Y-axis (Front-to-Back depth of boards)
inner_height = 24.0;  // Z-axis internal clearance
wall_thick   = 3.2;   // Rigid perimeter walls
floor_thick  = 3.6;   // Heavy baseplate for VESA load bearing
corner_rad   = 6.0;   // Exterior fillet radius

/* [Standoffs & Heat-Set Inserts (mm)] */
mb_standoff_h   = 5.0; // Clears bottom-mounted SMD components & solder joints
mb_standoff_od  = 7.0; // Outer diameter of PCB standoff pillar
m25_insert_id   = 3.4; // Hole for M2.5 heat-set insert (3.5mm OD brass)
m3_insert_id    = 4.3; // Hole for M3 lid corner heat-set insert (4.5mm OD brass)
m3_clearance_id = 3.4; // Lid through-hole for M3 screw

/* [Power Button, DC-In Cradle, CMOS Holder & Fan Shroud] */
pwr_btn_x       = 78.0;  // X position of 12mm panel-mount power button on Front Wall (Y=0)
pwr_btn_d       = 12.2;  // Clearance bore for standard M12 momentary pushbutton switch
led_pipe_d      = 2.2;   // Bore for 1.75mm clear filament light-pipe
cmos_center     = [58.0, 32.0]; // CR2032 coin-cell battery holder center (X, Y)
cmos_id         = 20.8;  // Inner diameter for heat-shrunk CR2032 battery (20mm nominal)
fan_shroud_h    = 8.5;   // Lid anti-recirculation shroud drop height (seals to blower fan)

// Internal Zip-Tie Anchor Coordinates [X, Y, Rotation_Deg]
ziptie_anchors = [
    [ 80.0,  22.0,  0], // Front-left: Power button & CMOS battery leads
    [ 46.0,  88.0, 90], // Mid-left: Main Wi-Fi coax lead (keeps clear of fan rotor)
    [ 92.0,  78.0, 90], // Fan-right: Keyboard ZIF power switch harness
    [218.0, 136.0,  0]  // Top-right: DC-in barrel jack braided harness
];

/* [Motherboard & Daughterboard Mounting Coordinates (X, Y from Inside Bottom-Left)] */
// NOTE: Verify against your specific G9 PCB revision via the flatbed scanner trick!
// Right-justified Mainboard + Fan holes, Left-justified I/O Board holes
board_standoffs = [
    // Main System Board (Right & Center span)
    [252.0,  18.0], // Bottom-Right (Near USB-A ports)
    [252.0, 132.0], // Top-Right (Near DC-in / USB-C / HDMI)
    [185.0,  15.0], // Bottom-Center (Near SODIMM RAM edge)
    [178.0, 138.0], // Top-Center (Near Heatsink / CPU VRM)
    [105.0,  22.0], // Bottom-Left of Main PCB (Near M.2 2280 SSD)
    [110.0, 125.0], // Top-Left of Main PCB (Near Fan connector)

    // Cooling Fan Housing Mounts
    [ 72.0, 135.0], // Fan Top Mounting Tab
    [ 68.0,  88.0], // Fan Bottom Mounting Tab

    // Left I/O Daughterboard (RJ45 LAN + USB-A)
    [ 14.0,  35.0], // I/O Board Bottom Mount
    [ 14.0,  95.0]  // I/O Board Top Mount
];

/* [Port Cutout Definitions along Walls] */
// Right Wall (X = inner_length): [Y_start, Z_offset_from_PCB, Width_Y, Height_Z]
// Origin Y=0 is Front-Right, Y=inner_width is Rear-Right
right_wall_ports = [
    [ 22.0, -1.0, 15.0,  8.0], // USB-A 3.2 Gen 1 (Port 1)
    [ 42.0, -1.0, 15.0,  8.0], // USB-A 3.2 Gen 1 (Powered Port 2)
    [ 64.0, -1.0, 18.0,  8.5], // HDMI 2.1 Port
    [ 88.0,  0.0, 11.0,  5.5], // SuperSpeed USB-C (10Gbps + PD + DP 1.4)
    [106.0,  0.5,  8.0,  7.0], // 3.5mm Audio Combo Jack
    [126.0,  0.0, 10.0,  9.0]  // 4.5mm HP Barrel DC-In Jack
];

// Left Wall (X = 0): RJ-45 Gigabit LAN + USB-A Daughterboard
left_wall_ports = [
    [ 42.0, -2.0, 18.0, 15.0], // RJ-45 Gigabit Ethernet (extra Z depth for drop-jaw)
    [ 68.0, -1.0, 15.0,  8.0]  // Left USB-A 3.2 Gen 1
];

// Rear Wall (Y = inner_width): Heatsink Fin Exhaust Cutout
exhaust_x_start = 115.0;
exhaust_width   = 65.0;
exhaust_height  = 14.0;

// Fan Center for Lid Intake Grille (X, Y)
fan_center = [85.0, 112.0];
fan_radius = 28.0;

// ===========================================================================
// MODULES
// ===========================================================================

module rounded_box(l, w, h, r) {
    rad = max(0.1, r);
    hull() {
        for (x = [rad, l - rad]) {
            for (y = [rad, w - rad]) {
                translate([x, y, 0])
                    cylinder(r = rad, h = h);
            }
        }
    }
}

module vesa_flange_tabs(total_l, total_w, thick) {
    // Integrated VESA 100x100mm and 75x75mm mounting ears + through-holes
    center_x = total_l / 2;
    center_y = total_w / 2;

    // External mounting ears along Top/Bottom edges for VESA or Wall Screw access
    for (dx = [-50, 50]) {
        for (dy = [-1, 1]) {
            ear_y = (dy < 0) ? -10 : total_w + 10;
            hull() {
                translate([center_x + dx, ear_y, 0])
                    cylinder(d = 18, h = thick);
                translate([center_x + dx, (dy < 0) ? 4 : total_w - 4, 0])
                    cylinder(d = 22, h = thick);
            }
        }
    }
}

module vesa_holes(total_l, total_w, thick) {
    center_x = total_l / 2;
    center_y = total_w / 2;

    // Internal VESA 75x75 and 100x100 M4 clearance holes with countersinks
    for (span = [75, 100]) {
        for (dx = [-span/2, span/2]) {
            for (dy = [-span/2, span/2]) {
                translate([center_x + dx, center_y + dy, -0.5]) {
                    cylinder(d = 4.5, h = thick + 5);
                    translate([0, 0, thick - 1.5])
                        cylinder(d1 = 4.5, d2 = 8.5, h = 2.1); // Countersink
                }
            }
        }
    }

    // External Flange Mounting Holes (100mm X spacing, outside Y perimeter)
    for (dx = [-50, 50]) {
        for (ear_y = [-10, total_w + 10]) {
            translate([center_x + dx, ear_y, -0.5])
                cylinder(d = 4.8, h = thick + 2);
        }
    }
}

module hex_grille(radius, hex_d, spacing, h) {
    step_x = (hex_d + spacing) * cos(30);
    step_y = (hex_d + spacing);
    intersection() {
        cylinder(r = radius, h = h);
        union() {
            for (x = [-radius : step_x : radius]) {
                for (y = [-radius : step_y : radius]) {
                    offset_y = (round(x / step_x) % 2 == 0) ? 0 : step_y / 2;
                    translate([x, y + offset_y, -0.5])
                        cylinder(d = hex_d, h = h + 1, $fn = 6);
                }
            }
        }
    }
}

// Captive U-Shaped Cradle for the Corded 4.5mm HP DC-In Barrel Jack
// Prevents the corded jack from sliding inward when plugging in the AC adapter
module dc_jack_cradle() {
    jack_y = 126.0;
    jack_w = 10.0;
    cradle_depth = 15.5;
    wall_w = 2.2;
    cradle_h = mb_standoff_h + 7.5;

    translate([wall_thick + inner_length - cradle_depth, wall_thick + jack_y - wall_w, floor_thick - 0.1]) {
        difference() {
            // Solid block from floor up to top of DC-in jack
            cube([cradle_depth + 0.1, jack_w + 2 * wall_w, cradle_h + 0.1]);

            // Upper pocket for the DC-in jack body (above Z = mb_standoff_h)
            translate([2.4, wall_w, mb_standoff_h + 0.1])
                cube([cradle_depth, jack_w, 10.0]);

            // Rear wire exit slot through the thrust-stop back wall (for 4-wire harness)
            translate([-0.5, wall_w + 2.2, mb_standoff_h + 1.0])
                cube([4.0, jack_w - 4.4, 9.0]);
        }
    }
}

// Snap-in C-Clip Holder for CR2032 RTC (CMOS) Battery
module cmos_battery_holder() {
    holder_h = 4.2;
    wall_w   = 1.8;
    translate([wall_thick + cmos_center[0], wall_thick + cmos_center[1], floor_thick - 0.1]) {
        difference() {
            cylinder(d = cmos_id + 2 * wall_w, h = holder_h + 0.1);
            translate([0, 0, -0.5])
                cylinder(d = cmos_id, h = holder_h + 1.5);
            // Front thumb-notch & wire exit opening
            translate([0, -5.0, -0.5])
                cube([cmos_id, 10.0, holder_h + 1.5]);
        }
    }
}

// Low-Profile Slotted Zip-Tie Anchor Bridge (Accepts 2.5mm x 1.0mm micro zip-ties)
module ziptie_anchor() {
    bridge_l = 9.0;
    bridge_w = 5.4;
    bridge_h = 3.2;
    slot_w   = 3.8;
    slot_h   = 1.6;
    difference() {
        translate([-bridge_l/2, -bridge_w/2, 0])
            cube([bridge_l, bridge_w, bridge_h + 0.1]);
        // Tunnel for zip-tie strap
        translate([-slot_w/2, -bridge_w/2 - 0.5, 0.8])
            cube([slot_w, bridge_w + 1.0, slot_h]);
    }
}

// ===========================================================================
// INTERNAL HARDWARE MOCKUP (HP EliteBook 645 G9 Internals)
// ===========================================================================
module internal_hardware_mockup(include_lid_antennas = false, lid_z_offset = 0) {
    pcb_z  = floor_thick + mb_standoff_h;
    pcb_th = 1.6;

    translate([wall_thick, wall_thick, pcb_z]) {

        // -------------------------------------------------------------------
        // 1. MAIN SYSTEM BOARD PCB (HP Blue/Teal Solder Mask)
        // -------------------------------------------------------------------
        color("#0f4c81")
        difference() {
            // Main board outline with cutout around the radial fan bay
            linear_extrude(height = pcb_th)
                polygon(points = [
                    [ 98.0,  10.0],
                    [263.0,  10.0],
                    [263.0, 144.0],
                    [115.0, 144.0],
                    [102.0, 132.0],
                    [116.0, 118.0],
                    [116.0,  86.0],
                    [ 98.0,  72.0]
                ]);

            // Mounting screw holes at the 6 mainboard standoffs
            for (i = [0:5]) {
                translate([board_standoffs[i][0], board_standoffs[i][1], -0.5])
                    cylinder(d = 3.0, h = pcb_th + 1.0);
            }
        }

        // Gold grounding rings & M2.5 pan-head screws on all 10 standoffs
        for (pt = board_standoffs) {
            color("#d4af37")
            translate([pt[0], pt[1], pcb_th])
                difference() {
                    cylinder(d = 5.6, h = 0.15);
                    translate([0, 0, -0.1]) cylinder(d = 2.8, h = 0.4);
                }
            color("#b0b5b9")
            translate([pt[0], pt[1], pcb_th + 0.1])
                cylinder(d = 4.6, h = 1.5);
        }

        // -------------------------------------------------------------------
        // 2. RIGHT-EDGE I/O PORTS & DC-IN HARNESS
        // -------------------------------------------------------------------
        // 2x USB-A 3.2 Gen 1 Ports
        for (py = [22.0, 42.0]) {
            color("#c0c5ce")
            translate([250.0, py + 0.5, -0.5])
                cube([15.5, 14.0, 7.0]);
            color("#1d1f21")
            translate([258.0, py + 2.0, 2.5])
                cube([7.6, 11.0, 2.2]);
        }

        // HDMI 2.1 Port
        color("#c0c5ce")
        translate([252.0, 64.5, -0.5])
            cube([13.5, 16.5, 7.0]);

        // SuperSpeed USB-C Port (10Gbps + PD + DP 1.4)
        color("#d0d5dd")
        translate([255.0, 88.8, 0.5])
            cube([10.5, 9.4, 3.8]);

        // 3.5mm Audio Combo Jack
        color("#22252a")
        translate([252.0, 106.8, 1.0])
            cube([13.0, 6.4, 5.5]);

        // 4.5mm HP Barrel DC-In Jack (Seated inside Captive Cradle) & Braided Cable
        color("#1b1d20")
        translate([252.2, 126.4, 0.2])
            cube([13.2, 9.2, 7.2]);
        color("#e5e7eb")
        translate([232.0, 134.0, pcb_th])
            cube([7.0, 5.0, 3.2]); // 4-pin DC-in board header
        color("#2b2e33")
        hull() {
            translate([249.0, 131.0, 3.5]) sphere(d = 3.0);
            translate([235.5, 136.5, 3.2]) sphere(d = 3.0);
        }

        // -------------------------------------------------------------------
        // 3. AMD RYZEN 5000U APU, COPPER HEAT PIPE, FIN STACK & BLOWER FAN
        // -------------------------------------------------------------------
        // CPU Coldplate & Retention Frame
        color("#2c3038")
        translate([142.0, 94.0, pcb_th])
            cube([32.0, 28.0, 2.2]);

        // Rear Heatsink Fin Array (Aligned with Rear Exhaust Window X=115..180)
        color("#b87333")
        translate([exhaust_x_start + 1.0, 141.0, 0.0])
            cube([exhaust_width - 2.0, 13.5, 1.2]); // Lower copper baseplate
        color("#9ca3af")
        for (fx = [exhaust_x_start + 2.0 : 2.2 : exhaust_x_start + exhaust_width - 2.0]) {
            translate([fx, 141.0, 1.2])
                cube([0.7, 13.5, 11.5]); // Individual cooling fins
        }
        color("#b87333")
        translate([exhaust_x_start + 1.0, 141.0, 12.7])
            cube([exhaust_width - 2.0, 13.5, 1.0]); // Upper copper shroud

        // Dual Flattened Copper Heat Pipes (CPU -> Fin Stack -> Blower Exhaust)
        color("#c87533") {
            hull() {
                translate([150.0, 102.0, pcb_th + 2.2]) cylinder(d = 8.0, h = 2.6);
                translate([150.0, 143.0, 10.5]) cylinder(d = 8.0, h = 2.6);
            }
            hull() {
                translate([150.0, 143.0, 10.5]) cylinder(d = 8.0, h = 2.6);
                translate([118.0, 143.0, 10.5]) cylinder(d = 8.0, h = 2.6);
            }
            hull() {
                translate([162.0, 102.0, pcb_th + 2.2]) cylinder(d = 7.0, h = 2.6);
                translate([172.0, 143.0, 10.5]) cylinder(d = 7.0, h = 2.6);
            }
        }

        // Radial Blower Fan Housing (Centered at fan_center = [85, 112], R = 28)
        color("#25282c") {
            difference() {
                union() {
                    // Main spiral scroll casing
                    translate([fan_center[0], fan_center[1], 0])
                        cylinder(r = fan_radius, h = 9.5);
                    // Exhaust throat feeding into the rear fin stack
                    hull() {
                        translate([fan_center[0], fan_center[1] + 10.0, 0])
                            cylinder(r = 18.0, h = 9.5);
                        translate([115.0, 136.0, 0])
                            cube([8.0, 18.0, 9.5]);
                    }
                    // Mounting tabs to standoffs [72, 135] and [68, 88]
                    for (fpt = [[72.0, 135.0], [68.0, 88.0]]) {
                        hull() {
                            translate([fpt[0], fpt[1], 0]) cylinder(d = 8.5, h = pcb_th);
                            translate([fan_center[0], fan_center[1], 0]) cylinder(d = 12.0, h = pcb_th);
                        }
                    }
                }
                // Open rotor intake cavity
                translate([fan_center[0], fan_center[1], 1.2])
                    cylinder(r = fan_radius - 3.2, h = 9.0);
                // Standoff screw holes
                for (fpt = [[72.0, 135.0], [68.0, 88.0]]) {
                    translate([fpt[0], fpt[1], -0.5]) cylinder(d = 3.0, h = 5.0);
                }
            }
        }

        // Blower Fan Motor Hub & Impeller Blades
        color("#3b4048")
        translate([fan_center[0], fan_center[1], 1.2]) {
            cylinder(d = 18.0, h = 7.2);
            for (ang = [0 : 15 : 345]) {
                rotate([0, 0, ang])
                    translate([8.0, -0.6, 0])
                        cube([fan_radius - 12.5, 1.1, 6.5]);
            }
        }
        // Brushed Aluminum Hub Cap
        color("#d1d5db")
        translate([fan_center[0], fan_center[1], 8.4])
            cylinder(d = 14.0, h = 0.4);

        // -------------------------------------------------------------------
        // 4. DUAL DDR4 SODIMM RAM SLOTS (Under Secondary Honeycomb Vent)
        // -------------------------------------------------------------------
        for (ry = [28.0, 64.0]) {
            // Black SODIMM Edge Socket
            color("#1f2328")
            translate([166.0, ry, pcb_th])
                cube([70.0, 4.5, 4.2]);
            // Green DDR4 SODIMM Stick (67.6 x 30.0 mm)
            color("#1e6f40")
            translate([167.2, ry + 2.5, pcb_th + 2.0])
                cube([67.6, 30.0, 1.2]);
            // 4x Black DRAM ICs per stick
            color("#181a1b")
            for (ic_x = [172.0 : 15.5 : 220.0]) {
                translate([ic_x, ry + 9.0, pcb_th + 3.2])
                    cube([11.0, 14.0, 1.0]);
            }
            // Silver SODIMM Latches
            color("#c0c5ce") {
                translate([165.0, ry, pcb_th + 1.5]) cube([1.8, 32.5, 2.0]);
                translate([235.2, ry, pcb_th + 1.5]) cube([1.8, 32.5, 2.0]);
            }
        }

        // -------------------------------------------------------------------
        // 5. M.2 SLOTS: PRIMARY 2280 NVMe SSD, SECONDARY 2242 SSD & WI-FI 6E
        // -------------------------------------------------------------------
        // Primary M.2 2280 NVMe SSD (22 x 80 mm)
        color("#1f2328")
        translate([112.0, 18.0, pcb_th])
            cube([22.0, 4.0, 3.2]); // M.2 Key-M socket
        color("#111827")
        translate([112.0, 20.0, pcb_th + 1.8])
            cube([22.0, 80.0, 1.4]); // 2280 NVMe PCB
        color("#d4af37")
        translate([115.0, 26.0, pcb_th + 3.2])
            cube([16.0, 16.0, 0.9]); // NVMe Controller IC
        color("#1f2937")
        translate([114.0, 46.0, pcb_th + 3.2])
            cube([18.0, 42.0, 0.9]); // NAND Flash packages

        // Secondary M.2 2242 WWAN / 2nd NVMe Slot (22 x 42 mm)
        color("#1f2328")
        translate([138.0, 18.0, pcb_th])
            cube([22.0, 4.0, 3.2]);
        color("#047857")
        translate([138.0, 20.0, pcb_th + 1.8])
            cube([22.0, 42.0, 1.4]);

        // M.2 2230 Wi-Fi 6E / Bluetooth 5.2 Module (22 x 30 mm)
        color("#1f2328")
        translate([138.0, 68.0, pcb_th])
            cube([22.0, 4.0, 3.2]);
        color("#065f46")
        translate([138.0, 70.0, pcb_th + 1.8])
            cube([22.0, 22.0, 1.2]);
        color("#d1d5db")
        translate([140.0, 73.0, pcb_th + 3.0])
            cube([18.0, 15.0, 1.2]); // RF Shield Can

        // -------------------------------------------------------------------
        // 6. LEFT-SIDE I/O DAUGHTERBOARD (RJ45 LAN + USB-A) & FLEX RIBBON
        // -------------------------------------------------------------------
        // Daughterboard PCB (Mounted on [14, 35] and [14, 95])
        color("#0f4c81")
        difference() {
            translate([2.0, 27.0, 0])
                rounded_box(36.0, 76.0, pcb_th, 3.0);
            for (i = [8:9]) {
                translate([board_standoffs[i][0], board_standoffs[i][1], -0.5])
                    cylinder(d = 3.0, h = pcb_th + 1.0);
            }
        }

        // RJ-45 Gigabit Ethernet Drop-Jaw Port (Y = 42..60, recessed -2mm in Z)
        color("#c0c5ce")
        translate([-1.5, 43.0, -1.8])
            cube([21.5, 16.0, 13.5]);

        // Left USB-A 3.2 Gen 1 Port (Y = 68..83)
        color("#c0c5ce")
        translate([-1.5, 68.5, -0.5])
            cube([15.5, 14.0, 7.0]);

        // High-Speed ZIF Flex Ribbon Cable (Bridging Daughterboard to Mainboard)
        color("#1f2328") {
            translate([31.0, 52.0, pcb_th]) cube([4.0, 22.0, 1.8]); // Left ZIF connector
            translate([100.0, 52.0, pcb_th]) cube([4.0, 22.0, 1.8]); // Mainboard ZIF connector
        }
        color("#d97706")
        translate([34.0, 54.0, pcb_th + 0.4])
            cube([67.0, 18.0, 0.4]); // Kapton/copper flex ribbon

        // -------------------------------------------------------------------
        // 7. RTC (CMOS) COIN-CELL BATTERY (Seated in Snap-In Holder)
        // -------------------------------------------------------------------
        color("#111827")
        translate([cmos_center[0], cmos_center[1], -mb_standoff_h + 0.2])
            cylinder(d = 20.2, h = 3.5);
        color("#dc2626")
        hull() {
            translate([cmos_center[0] + 9.0, cmos_center[1], -mb_standoff_h + 2.0]) sphere(d = 1.6);
            translate([98.0, 38.0, pcb_th + 1.0]) sphere(d = 1.6);
        }

        // -------------------------------------------------------------------
        // 8. 12MM PANEL-MOUNT MOMENTARY POWER BUTTON & ZIF RIBBON HARNESS
        // -------------------------------------------------------------------
        btn_z = 12.0 - mb_standoff_h; // Centered at Z = floor_thick + 12.0
        translate([pwr_btn_x, 0, btn_z]) {
            // Exterior stainless bezel & glowing LED ring
            color("#d1d5db")
            rotate([90, 0, 0])
                cylinder(d = 14.8, h = wall_thick + 1.5);
            color("#10b981")
            rotate([90, 0, 0])
                cylinder(d = 9.5, h = wall_thick + 1.8);
            // Internal threaded switch body & retention hex nut
            color("#9ca3af")
            rotate([-90, 0, 0])
                cylinder(d = 11.8, h = 14.0);
            color("#d4af37")
            rotate([-90, 0, 0])
                cylinder(d = 15.0, h = 2.8, $fn = 6);
        }
        // Keyboard ZIF Connector on Mainboard & 2-Wire Power Button Lead
        color("#e5e7eb")
        translate([102.0, 74.0, pcb_th])
            cube([4.0, 12.0, 1.5]);
        color("#10b981") {
            hull() {
                translate([pwr_btn_x, 14.0, btn_z]) sphere(d = 1.8);
                translate([92.0, 22.0, -mb_standoff_h + 1.5]) sphere(d = 1.8);
            }
            hull() {
                translate([92.0, 22.0, -mb_standoff_h + 1.5]) sphere(d = 1.8);
                translate([92.0, 78.0, -mb_standoff_h + 1.5]) sphere(d = 1.8);
            }
            hull() {
                translate([92.0, 78.0, -mb_standoff_h + 1.5]) sphere(d = 1.8);
                translate([102.0, 80.0, pcb_th + 1.0]) sphere(d = 1.8);
            }
        }

        // -------------------------------------------------------------------
        // 9. LID-MOUNTED WI-FI 6E / BLUETOOTH 5.2 FOIL ANTENNAS (Optional)
        // -------------------------------------------------------------------
        if (include_lid_antennas) {
            ant_z = (inner_height - mb_standoff_h) + lid_z_offset - 2.2;
            // Copper Foil Antenna Patches on Underside of Plastic Lid
            color("#d97706") {
                translate([18.0, 118.0, ant_z]) cube([42.0, 14.0, 0.4]); // Main (Aux 1)
                translate([200.0, 12.0, ant_z]) cube([42.0, 14.0, 0.4]); // Aux (Aux 2)
            }
            // Coaxial Leads from M.2 2230 Wi-Fi Card to Foil Patches
            color("#374151") {
                hull() {
                    translate([145.0, 90.0, pcb_th + 3.0]) sphere(d = 1.4);
                    translate([58.0, 125.0, ant_z]) sphere(d = 1.4);
                }
                hull() {
                    translate([153.0, 90.0, pcb_th + 3.0]) sphere(d = 1.4);
                    translate([200.0, 19.0, ant_z]) sphere(d = 1.4);
                }
            }
        }
    }
}

module enclosure_base() {
    total_l = inner_length + 2 * wall_thick;
    total_w = inner_width  + 2 * wall_thick;
    total_h = inner_height + floor_thick;
    pcb_z   = floor_thick  + mb_standoff_h;

    difference() {
        union() {
            // Main Shell
            rounded_box(total_l, total_w, total_h, corner_rad);
            // VESA / Wall Mounting Ears
            vesa_flange_tabs(total_l, total_w, floor_thick + 1.5);
        }

        // Hollow Interior Cavity
        translate([wall_thick, wall_thick, floor_thick])
            rounded_box(inner_length, inner_width, inner_height + 2.0, corner_rad - wall_thick);

        // VESA 75/100 & Flange Mounting Holes
        vesa_holes(total_l, total_w, floor_thick + 2.0);

        // Right Wall I/O Port Cutouts
        for (p = right_wall_ports) {
            translate([total_l - wall_thick - 1.0, wall_thick + p[0], pcb_z + p[1]])
                cube([wall_thick + 2.0, p[2], p[3]]);
        }

        // Right Wall Status LED Light-Pipe Bore (Next to DC-In Jack, Y=120mm)
        translate([total_l - wall_thick - 1.0, wall_thick + 120.0, pcb_z + 2.5])
            rotate([0, 90, 0])
                cylinder(d = led_pipe_d, h = wall_thick + 2.0);

        // Left Wall I/O Port Cutouts
        for (p = left_wall_ports) {
            translate([-1.0, wall_thick + p[0], pcb_z + p[1]])
                cube([wall_thick + 2.0, p[2], p[3]]);
        }

        // Rear Heatsink Exhaust Louver Window
        translate([wall_thick + exhaust_x_start, total_w - wall_thick - 1.0, pcb_z - 1.0])
            cube([exhaust_width, wall_thick + 2.0, exhaust_height]);

        // Front Wall: 12mm Panel-Mount Momentary Power Button Bore (at X = pwr_btn_x)
        translate([wall_thick + pwr_btn_x, -1.0, floor_thick + 12.0])
            rotate([-90, 0, 0])
                cylinder(d = pwr_btn_d, h = wall_thick + 2.0);

        // Front Wall: Status LED Light-Pipe Bore (Next to Power Button)
        translate([wall_thick + pwr_btn_x + 12.0, -1.0, floor_thick + 12.0])
            rotate([-90, 0, 0])
                cylinder(d = led_pipe_d, h = wall_thick + 2.0);

        // Front Passive Intake Slots (Skips zone around the 12mm Power Button)
        for (sx = [36 : 12 : 228]) {
            if (abs(sx + 2.5 - pwr_btn_x) > 16.0) {
                translate([wall_thick + sx, -1.0, floor_thick + 4.0])
                    cube([5.0, wall_thick + 2.0, 12.0]);
            }
        }
    }

    // Add Captive U-Cradle for Corded 4.5mm HP DC-In Barrel Jack
    dc_jack_cradle();

    // Add Snap-In C-Clip Holder for CR2032 CMOS Coin-Cell Battery
    cmos_battery_holder();

    // Add 4x Internal Zip-Tie Cable Routing Bridges
    for (zt = ziptie_anchors) {
        translate([wall_thick + zt[0], wall_thick + zt[1], floor_thick - 0.1])
            rotate([0, 0, zt[2]])
                ziptie_anchor();
    }

    // Add Motherboard, Fan, and Daughterboard Standoff Bosses
    for (pt = board_standoffs) {
        translate([wall_thick + pt[0], wall_thick + pt[1], floor_thick - 0.1])
            difference() {
                // Tapered base for shear strength
                union() {
                    cylinder(d = mb_standoff_od, h = mb_standoff_h + 0.1);
                    cylinder(d1 = mb_standoff_od + 3.0, d2 = mb_standoff_od, h = 2.0);
                }
                translate([0, 0, 0.5])
                    cylinder(d = m25_insert_id, h = mb_standoff_h + 1.0);
            }
    }

    // Add 4x Corner Bosses for Lid M3 Heat-Set Inserts
    corner_offsets = [
        [wall_thick + 5, wall_thick + 5],
        [total_l - wall_thick - 5, wall_thick + 5],
        [wall_thick + 5, total_w - wall_thick - 5],
        [total_l - wall_thick - 5, total_w - wall_thick - 5]
    ];
    for (c = corner_offsets) {
        translate([c[0], c[1], floor_thick - 0.1]) {
            difference() {
                cylinder(d = 9.0, h = inner_height + 0.1);
                translate([0, 0, inner_height - 10.0])
                    cylinder(d = m3_insert_id, h = 11.0);
            }
        }
    }
}

module enclosure_lid() {
    total_l = inner_length + 2 * wall_thick;
    total_w = inner_width  + 2 * wall_thick;
    lid_h   = 3.0;
    lip_h   = 2.0;
    tol     = 0.35; // 3D Print XY slip-fit tolerance

    difference() {
        union() {
            // Top Flat Plate
            rounded_box(total_l, total_w, lid_h, corner_rad);

            // Inner Alignment Lip (Steps down into base)
            translate([wall_thick + tol, wall_thick + tol, -lip_h])
                difference() {
                    rounded_box(inner_length - 2*tol, inner_width - 2*tol, lip_h + 0.5, corner_rad - wall_thick - tol);
                    translate([2.0, 2.0, -0.5])
                        rounded_box(inner_length - 2*tol - 4.0, inner_width - 2*tol - 4.0, lip_h + 1.5, corner_rad - wall_thick - tol - 2.0);
                }

            // Anti-Recirculation Fan Intake Shroud Ring (Seals lid grille to blower fan)
            translate([wall_thick + fan_center[0], wall_thick + fan_center[1], -fan_shroud_h])
                difference() {
                    cylinder(d = 2 * fan_radius + 4.0, h = fan_shroud_h + 0.5);
                    translate([0, 0, -0.5])
                        cylinder(d = 2 * fan_radius - 1.6, h = fan_shroud_h + 1.5);
                }
        }

        // Cut out Corner Boss Clearance on the Alignment Lip
        corner_offsets = [
            [wall_thick + 5, wall_thick + 5],
            [total_l - wall_thick - 5, wall_thick + 5],
            [wall_thick + 5, total_w - wall_thick - 5],
            [total_l - wall_thick - 5, total_w - wall_thick - 5]
        ];
        for (c = corner_offsets) {
            // Lip clearance around boss
            translate([c[0], c[1], -lip_h - 0.5])
                cylinder(d = 10.5, h = lip_h + 1.0);
            // M3 Screw Through-Hole
            translate([c[0], c[1], -lip_h - 1.0])
                cylinder(d = m3_clearance_id, h = lid_h + lip_h + 2.0);
            // M3 Socket Head Recess
            translate([c[0], c[1], lid_h - 1.6])
                cylinder(d = 6.2, h = 2.0);
        }

        // Honeycomb Intake Grille Directly Over the Blower Fan
        translate([wall_thick + fan_center[0], wall_thick + fan_center[1], -lip_h - 0.5])
            hex_grille(fan_radius, 5.5, 1.8, lid_h + lip_h + 1.0);

        // Secondary Honeycomb Vent Over RAM / NVMe Zone
        translate([wall_thick + 175.0, wall_thick + 65.0, -lip_h - 0.5])
            hex_grille(32.0, 5.5, 1.8, lid_h + lip_h + 1.0);
    }
}

// Fast 1.2mm Draft Test Plate (Phase 3 Metrology Check)
module draft_test_plate() {
    plate_h = 1.2;
    difference() {
        union() {
            rounded_box(inner_length, inner_width, plate_h, max(0.5, corner_rad - wall_thick));
            // Raised alignment rings around each mounting hole
            for (pt = board_standoffs) {
                translate([pt[0], pt[1], plate_h - 0.1])
                    cylinder(d = 6.5, h = 1.3);
            }
        }
        // Through-holes at every M2.5 standoff coordinate
        for (pt = board_standoffs) {
            translate([pt[0], pt[1], -0.5])
                cylinder(d = 2.6, h = plate_h + 3.0);
        }
    }
}

// ===========================================================================
// RENDER DISPATCH
// ===========================================================================
if (render_part == "base") {
    enclosure_base();
} else if (render_part == "lid") {
    // Flip upside down for flat, support-free printing
    translate([0, inner_width + 2*wall_thick, 3.0])
        rotate([180, 0, 0])
            enclosure_lid();
} else if (render_part == "test_plate") {
    draft_test_plate();
} else if (render_part == "internals") {
    internal_hardware_mockup(include_lid_antennas = true, lid_z_offset = 0);
} else if (render_part == "open_view") {
    color("#2b2d2f") enclosure_base();
    if (show_internals) {
        internal_hardware_mockup(include_lid_antennas = false);
    }
} else {
    // Default "assembly": Base + Internal Hardware + Floating Semi-Transparent Lid
    color("#2b2d2f") enclosure_base();
    if (show_internals) {
        internal_hardware_mockup(include_lid_antennas = true, lid_z_offset = 28);
    }
    translate([0, 0, inner_height + floor_thick + 28])
        color("#4a6b82", 0.55) enclosure_lid();
}
