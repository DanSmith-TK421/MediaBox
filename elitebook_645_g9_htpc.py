from build123d import *

# --- Parametric Dimensions (mm) ---
INNER_L, INNER_W, INNER_H = 265.0, 155.0, 24.0
WALL_T, FLOOR_T = 3.2, 3.6
CORNER_R = 6.0
STANDOFF_H, STANDOFF_OD, INSERT_M25 = 5.0, 7.0, 3.4
PWR_BTN_X, PWR_BTN_D, LED_PIPE_D = 78.0, 12.2, 2.2
CMOS_CENTER, CMOS_ID = (58.0, 32.0), 20.8

TOTAL_L = INNER_L + 2 * WALL_T
TOTAL_W = INNER_W + 2 * WALL_T
TOTAL_H = INNER_H + FLOOR_T
PCB_Z = FLOOR_T + STANDOFF_H

# Standoff XY Coordinates (Relative to bottom-left inside corner)
STANDOFF_PTS = [
    (252.0, 18.0), (252.0, 132.0), (185.0, 15.0), (178.0, 138.0),
    (105.0, 22.0), (110.0, 125.0), (72.0, 135.0), (68.0, 88.0),
    (14.0, 35.0),  (14.0, 95.0)
]

# Right Wall Ports: (Y_offset, Z_offset_from_PCB, Width_Y, Height_Z)
RIGHT_PORTS = [
    (22.0, -1.0, 15.0, 8.0),  # USB-A 1
    (42.0, -1.0, 15.0, 8.0),  # USB-A 2
    (64.0, -1.0, 18.0, 8.5),  # HDMI 2.1
    (88.0,  0.0, 11.0, 5.5),  # USB-C 4.0 / PD
    (106.0, 0.5,  8.0, 7.0),  # 3.5mm Audio
    (126.0, 0.0, 10.0, 9.0),  # DC Barrel Jack
]

# Left Wall Ports (RJ45 Daughterboard)
LEFT_PORTS = [
    (42.0, -2.0, 18.0, 15.0), # RJ-45 Gigabit LAN
    (68.0, -1.0, 15.0, 8.0),  # Left USB-A
]

with BuildPart() as base_enclosure:
    # 1. Outer Shell
    with BuildSketch() as outer_sk:
        RectangleRounded(TOTAL_L, TOTAL_W, CORNER_R, align=(Align.MIN, Align.MIN))
    extrude(amount=TOTAL_H)

    # 2. Hollow Interior
    with BuildSketch(Plane.XY.offset(FLOOR_T)) as inner_sk:
        with Locations((WALL_T, WALL_T)):
            RectangleRounded(INNER_L, INNER_W, CORNER_R - WALL_T, align=(Align.MIN, Align.MIN))
    extrude(amount=INNER_H + 1.0, mode=Mode.SUBTRACT)

    # 3. VESA 75x75 and 100x100 Through-Holes
    with BuildSketch(Plane.XY) as vesa_sk:
        with Locations((TOTAL_L / 2, TOTAL_W / 2)):
            for span in [75.0, 100.0]:
                with GridLocations(span, span, 2, 2):
                    Circle(radius=2.25)  # M4 clearance
    extrude(amount=FLOOR_T + 1.0, mode=Mode.SUBTRACT)

    # 4. Right I/O Cutouts
    for y_off, z_off, w_y, h_z in RIGHT_PORTS:
        with Locations((TOTAL_L - WALL_T - 0.5, WALL_T + y_off, PCB_Z + z_off)):
            Box(WALL_T + 1.0, w_y, h_z, align=(Align.MIN, Align.MIN, Align.MIN), mode=Mode.SUBTRACT)

    # 5. Left I/O Cutouts
    for y_off, z_off, w_y, h_z in LEFT_PORTS:
        with Locations((-0.5, WALL_T + y_off, PCB_Z + z_off)):
            Box(WALL_T + 1.0, w_y, h_z, align=(Align.MIN, Align.MIN, Align.MIN), mode=Mode.SUBTRACT)

    # 6. Rear Heatsink Fin Exhaust Window
    with Locations((WALL_T + 115.0, TOTAL_W - WALL_T - 0.5, PCB_Z - 1.0)):
        Box(65.0, WALL_T + 1.0, 14.0, align=(Align.MIN, Align.MIN, Align.MIN), mode=Mode.SUBTRACT)

    # 7. Front Wall 12mm Power Button & LED Light-Pipe Bores
    with BuildSketch(Plane.XZ) as front_sk:
        with Locations((WALL_T + PWR_BTN_X, FLOOR_T + 12.0)):
            Circle(radius=PWR_BTN_D / 2)
        with Locations((WALL_T + PWR_BTN_X + 12.0, FLOOR_T + 12.0)):
            Circle(radius=LED_PIPE_D / 2)
    extrude(amount=WALL_T + 1.0, both=True, mode=Mode.SUBTRACT)

    # 8. Captive DC-In Barrel Jack Cradle
    with Locations((WALL_T + INNER_L - 15.5, WALL_T + 126.0 - 2.2, FLOOR_T)):
        Box(15.5, 14.4, STANDOFF_H + 7.5, align=(Align.MIN, Align.MIN, Align.MIN))
    with Locations((WALL_T + INNER_L - 13.1, WALL_T + 126.0, PCB_Z)):
        Box(14.0, 10.0, 10.0, align=(Align.MIN, Align.MIN, Align.MIN), mode=Mode.SUBTRACT)
    with Locations((WALL_T + INNER_L - 16.0, WALL_T + 128.2, PCB_Z + 1.0)):
        Box(4.0, 5.6, 9.0, align=(Align.MIN, Align.MIN, Align.MIN), mode=Mode.SUBTRACT)

    # 9. Add Standoff Bosses & Heat-Set Insert Bores
    pts_global = [(WALL_T + x, WALL_T + y) for x, y in STANDOFF_PTS]
    with BuildSketch(Plane.XY.offset(FLOOR_T)) as boss_sk:
        with Locations(pts_global):
            Circle(radius=STANDOFF_OD / 2)
    extrude(amount=STANDOFF_H)

    with BuildSketch(Plane.XY.offset(FLOOR_T + 0.5)) as insert_sk:
        with Locations(pts_global):
            Circle(radius=INSERT_M25 / 2)
    extrude(amount=STANDOFF_H, mode=Mode.SUBTRACT)

# Export native CAD STEP and printable STL
export_step(base_enclosure.part, "elitebook_645_g9_base.step")
export_stl(base_enclosure.part, "elitebook_645_g9_base.stl")
print("Exported elitebook_645_g9_base.step and .stl successfully.")
