# Design Assumptions & Measurement Log

**Read this before printing the enclosure.** Calibration plates ([`test_plate_main.stl`](../stl/test_plate_main.stl) and [`test_plate_left.stl`](../stl/test_plate_left.stl)) should be printed first to verify hole spacing against your physical boards.

The CAD model v3 has been calibrated against high-resolution teardown photographs with an in-frame metric tape measure (`Reference Pics/Photos-1-001/`).

Confidence key:
- 🟢 **Sourced / Photogrammetric**: Measured from teardown photos with metric tape scale, or sourced from official industry standards (SFF-8201, JEDEC DDR4 SODIMM, M.2 2280).
- 🟡 **Typical**: Standard component spec with ±1 mm tolerance.
- 🔴 **To verify on physical board**: Needs a quick test-fit with the 1.2 mm test plate before final enclosure printing.

---

## 1. Physical Teardown Verification (Photo Analysis)

Analysis of teardown photos (`PXL_20261025_100633829.jpg`, `PXL_20261025_100653132.jpg`) with in-frame metric tape measure:

| Item | Photo / Teardown Finding | Impact on Design | Status |
| :--- | :--- | :--- | :--- |
| **Chassis Outline** | ~322 mm wide × ~214 mm deep | v4 enclosure cavity sized to 318 × 160 mm (wall thickness 3.0 mm): board front edge at Y 148 plus the front-right lid post | 🟢 |
| **Power Delivery** | No barrel jack present; powered via rear-most USB-C port | Removed DC barrel jack cradle; right-rear wall cutout dedicated to USB-C PD (45W/65W) | 🟢 |
| **I/O Daughterboard** | Left side carries board `DAX85AP18C0` (Model `X85A_IO/B`) with drop-jaw RJ-45 & USB-A 3.x | Daughterboard mounted on separate standoffs; flat ribbon cable routes across to motherboard | 🟢 |
| **Right Port Order** | (Rear hinge Y=0 to front, measured from `PXL_20261027_210544853` & `210738653`): **USB-C PD/DP** (Y=28.5 mm), **USB-A #1** (Y=48.0 mm), **USB-A #2** (Y=69.0 mm), **HDMI 2.0** (Y=88.5 mm), **DC-in / Audio** (Y=101.5 mm) | Corrected port order (USB-C is rear-most in front of the right hinge); right wall cutouts mapped with 1.4 mm thinned recessed borders | 🟢 |
| **Left Port Order** | (Rear hinge Y=0 to front, measured from close-up tape): **Drop-jaw RJ-45** (Y=41.5 mm), **USB-A 3.0** (Y=66.0 mm) | Left wall cutouts positioned with drop-jaw hinge clearance; external cable slot removed (drive is now 100% internal) | 🟢 |
| **Mainboard Standoffs (6)** | Calibrated on 1:1 template (`PXL_20261027_*`): `[127.0, 141.0]`, `[209.0, 141.0]`, **`[216.0, 92.0]` (between DDR4 sticks)**, `[276.0, 143.0]`, `[155.5, 35.5]`, `[307.0, 22.5]` | Calibrated `MB-5` (`[155.5, 35.5]`) and `MB-6` (`[307.0, 22.5]` on right port bracket near hinge); updated `test_plate_main.stl` | 🟢 |
| **Daughterboard, Fan & SSD Holes** | Daughterboard (`X85A-IO/B`): `[9.5, 131.0]` & `[11.6, 27.0]`; Fan (`M2x4` tabs): **`[34.5, 95.0]` (`FAN-1`, `2∇`)**, `[38.5, 42.0]` (`FAN-2`, `1∇`), `[131.0, 65.6]` (`FAN-3`, `3∇`); SSD screw: `[33.0, 127.0]` | Calibrated directly against 1:1 printed alignment template photos (`PXL_20261027_210240607` & `210337550`); moved `FAN-1` from `Y=111.0` to `Y=95.0` | 🟢 |
| **Cooling & Thermal** | Blower fan at rear-left (X ~88 mm, Y ~45 mm), copper heatpipe to APU block, exhaust fin stack at hinge (X 46–138 mm) | Exhaust louvres in rear wall; lid intake grille centered over fan rotor (R = 27 mm) | 🟢 |
| **RAM Configuration** | Dual DDR4 SODIMM slots located under black EMI/thermal shield tape in board center | Adequate clearance modeled; lid includes secondary hex grille for convection cooling | 🟢 |
| **Battery Removal Bay** | 51.3 Wh battery removed from front (~300 mm × 70 mm span) | v4 cuts this bay off the case; the drive moves under the lid | 🟢 |
| **Enclosure Height** | Drive hangs from lid rails, underside 15 mm above the floor (8.8 mm above the board top); RAM tops estimated ~11.4 mm above the floor | Internal height **31.5 mm** on a 2.0 mm floor (35.5 mm total with the 2.0 mm lid). **Measure** the tallest board-side parts under X 120–220, Y 76–146 | 🟡 |

---

## 2. Online Dimensions & Schematics Availability

### Can dimensions be sourced directly online?
1. **HP Official Service Documentation**:
   - HP publishes the *HP EliteBook 645 G9 Maintenance and Service Guide*. This guide includes step-by-step disassembly, screw types (Phillips M2.0×4.0, M2.0×2.5), and spare part numbers (e.g. system board spare part `N02377-601` / `N02378-601`).
   - HP **does not** publish 1:1 engineering drawings, 3D STEP files, or mechanical DXF board outlines in consumer or repair manuals.
2. **ODM Board Schematics & Boardviews**:
   - The EliteBook 645 G9 motherboard is manufactured by Compal or Quanta (board marking `DA0P9NMB8E0`).
   - While schematic circuit diagrams (PDFs) and Test Point boardviews (.cad / .fz) occasionally circulate on private technician repair forums (e.g. Badcaps, Vinafix) for component-level electrical repair, they rarely contain precise mechanical enclosure mounting coordinates or 3D step models.
3. **Component Standards (Exact Anchors)**:
   Because the board uses industry standards, the following dimensions are mathematically exact:
   - **2.5" Drive**: SFF-8201 standard (100.0 ± 0.2 mm length, 69.85 ± 0.25 mm width, 15.0 mm height, M3 side hole spacing 76.6 mm and 90.6 mm from front face).
   - **M.2 2280 NVMe SSD**: PCI-SIG M.2 specification (80.0 mm length × 22.0 mm width, M2 screw mounting notch).
   - **SODIMM DDR4**: JEDEC standard MO-269 (67.6 mm × 30.0 mm).
   - **External Ports**: Standard USB-A, USB-C, Full-size HDMI type A, and RJ-45 8P8C dimensions.
4. **Tape-Measure Photogrammetric Calibration**:
   The photos in `Reference Pics/Photos-1-001/` with the yellow metric tape measure provided millimeter-scale ground truth across both X and Y axes, resolving standoff and port centerlines to within ±1.0–1.5 mm.

---

## 3. Calibration & Verification Checklist

To guarantee a perfect fit without wasting filament or print time:

1. **Print Test Plates**:
   - Print [`stl/test_plate_main.stl`](../stl/test_plate_main.stl) (~25 min, ~18 g PETG).
   - Print [`stl/test_plate_left.stl`](../stl/test_plate_left.stl) (~15 min, ~12 g PETG).
2. **Dry Fit Motherboard & Daughterboard**:
   - Place the bare motherboard on `test_plate_main`. Verify that the 6 M2 standoff guide holes align with the board's mounting holes.
   - Place the daughterboard, fan, and SSD on `test_plate_left`. Check hole centers.
   - If any hole is off by >0.8 mm, measure the delta with calipers and adjust `main_board_holes` or `daughter_holes` in `elitebook_645_g9_htpc.scad`.
3. **Verify Underside Protrusions**:
   - Measure the height of the tallest surface-mount component on the underside (keyboard side) of the motherboard.
   - Default standoff height is `standoff_h = 5.0 mm` above the 2.0 mm floor. Ensure at least 1.5 mm air gap between the tallest underside component and the enclosure floor.
4. **Test Power Switch Wiring**:
   - Identify the `PWRBTN#` line on the motherboard keyboard connector.
   - Momentarily shorting `PWRBTN#` to ground (`GND`) triggers power-on / wake.
   - Connect leads to the 12 mm external chassis pushbutton.

---

## 4. 2.5" Drive Specifications (15 mm 4 TB HDD)

| Parameter | Specification | Notes |
| :--- | :--- | :--- |
| **Form Factor** | 2.5" SFF-8201 | Dedicated floor bay in former battery pocket |
| **Max Dimensions** | 100.0 mm (L) × 69.85 mm (W) × 15.0 mm (H) | Accommodates 15 mm drives (Seagate Barracuda 4TB/5TB) and standard 7 mm SSDs |
| **Vibration Isolation** | 2.0 mm silicone damping pads | Recessed bottom pad pocket prevents vibration transmission to TV/wall |
| **Mounting** | Side rail slots for 4× M3 screws | Elongated slots provide ±3 mm axial adjustment |
| **Connection** | Short SATA-to-USB 3.0 bridge cable | Blue cable channel guides wire along left wall directly to left USB-A port |
| **Power Consumption** | ~1.0 A peak spin-up @ 5 V | Standard USB 3.0 port provides 0.9 A; ensure using a low-resistance SATA bridge adapter |

---

## Change Log

| Date | Revision | Notes |
| :--- | :--- | :--- |
| 2026-10-24 | v1.0 | Initial theoretical estimates based on HP EliteBook 645 G9 QuickSpecs. |
| 2026-10-25 | v2.0 | Revised port locations, added dual-boot and VESA mounting. |
| 2026-10-25 | v3.0 | Overhauled coordinate frame based on physical teardown photos (`Reference Pics/Photos-1-001/`). Battery pocket converted to 15mm HDD bay; internal height lowered to 20mm; exported v3 STLs and test calibration plates. |
| 2026-10-28 | v5.1 | Calibrated standoff and port coordinates against 1:1 paper template overlay photos (`PXL_20261027_*`): corrected `FAN-1` to `[34.5, 95.0]`, `MB-5` to `[155.5, 35.5]`, `MB-6` to `[307.0, 22.5]`, `DB-2` to `[11.6, 27.0]`, `SSD` to `[33.0, 127.0]`, `fan_center` to `[84.5, 65.5]`, and right-side port centers (`28.5`, `48.0`, `69.0`, `88.5`, `101.5`). |
