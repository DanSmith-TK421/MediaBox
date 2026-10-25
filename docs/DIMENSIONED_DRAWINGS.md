# 2D Dimensioned Engineering Drawings & Validation Guide

This document provides full mechanical dimensions, datum references, and a **1:1 scale paper template** to validate your physical hardware against the CAD model **before** ordering a 3D print.

---

## 1. Printable 1:1 Scale Paper Template

> 📄 **Direct File**: [`docs/1_TO_1_PRINTABLE_ALIGNMENT_TEMPLATE.svg`](1_TO_1_PRINTABLE_ALIGNMENT_TEMPLATE.svg)

### How to Validate Using Paper (Zero 3D Print Cost):
1. Open [`1_TO_1_PRINTABLE_ALIGNMENT_TEMPLATE.svg`](1_TO_1_PRINTABLE_ALIGNMENT_TEMPLATE.svg) in any web browser (Chrome, Edge, Firefox) or image viewer.
2. Press **Print (`Ctrl+P`)** and ensure:
   - **Scale**: Select **`100%`** or **`Actual Size`** (do **NOT** choose *"Fit to Page"*).
   - If printing on standard A4 paper, you can print the left and right halves using "Poster" mode or print A3 if available.
3. **Scale Verification Check**: Place a physical ruler over the **Calibration Bar** at the top. It **must measure exactly 100.0 mm**.
4. **Dry-Fit Motherboard**:
   - Lay the bare HP system board directly onto the printed sheet, aligning the PCB edges with the grey boundary lines.
   - Look through the screw holes in your PCB: every hole should center precisely over the **red crosshairs (`MB-1` through `MB-6`)**.
   - Lay the left daughterboard (`X85A-IO/B`) over the **blue crosshairs (`DB-1` and `DB-2`)**.
   - Lay the blower fan over the **green crosshairs (`FAN-1` through `FAN-3`)**.

---

## 2. Standoff & Mounting Hole Coordinate Table

All coordinates are in millimeters from the inside cavity datum:
- **Origin $(0,0)$**: Inside bottom-left corner of the enclosure cavity.
- **$+X$**: Towards the right wall (ports side).
- **$+Y$**: Towards the front wall (battery / power button side).
- **$Z=0$**: Top surface of the $3.0\text{ mm}$ enclosure floor.

| Ref ID | Description | $X$ (mm) | $Y$ (mm) | Height above Floor | Screw Spec |
| :--- | :--- | :---: | :---: | :---: | :--- |
| **MB-1** | Mainboard Front-Left (near NVMe) | **127.0** | **141.0** | $4.0\text{ mm}$ | M2 × 3.5 mm insert + M2×4 screw |
| **MB-2** | Mainboard Front-Center (left of battery plug) | **209.0** | **141.0** | $4.0\text{ mm}$ | M2 × 3.5 mm insert + M2×4 screw |
| **MB-3** | **Mainboard Center (Between DDR4 RAM slots)** | **216.0** | **92.0** | $4.0\text{ mm}$ | M2 × 3.5 mm insert + M2×4 screw |
| **MB-4** | Mainboard Front-Right (near WWAN slot) | **276.0** | **143.0** | $4.0\text{ mm}$ | M2 × 3.5 mm insert + M2×4 screw |
| **MB-5** | Mainboard Rear-Left (end of VRM strip) | **158.0** | **36.0** | $4.0\text{ mm}$ | M2 × 3.5 mm insert + M2×4 screw |
| **MB-6** | Mainboard Rear-Right (near Wi-Fi card) | **294.0** | **33.0** | $4.0\text{ mm}$ | M2 × 3.5 mm insert + M2×4 screw |
| **DB-1** | Daughterboard Front (near ribbon connector) | **9.5** | **131.0** | $4.0\text{ mm}$ | M2 × 3.5 mm insert + M2×4 screw |
| **DB-2** | Daughterboard Rear (behind RJ-45 jack) | **16.0** | **29.0** | $4.0\text{ mm}$ | M2 × 3.5 mm insert + M2×4 screw |
| **FAN-1**| Blower Fan Tab (Left, next to daughterboard) | **36.5** | **111.0** | $4.0\text{ mm}$ | M2 × 3.5 mm insert + M2×4 screw |
| **FAN-2**| Blower Fan Tab (Rear-Left, next to heatpipe) | **38.0** | **42.0** | $4.0\text{ mm}$ | M2 × 3.5 mm insert + M2×4 screw |
| **FAN-3**| Blower Fan Tab (Right, next to display socket) | **131.0** | **66.0** | $4.0\text{ mm}$ | M2 × 3.5 mm insert + M2×4 screw |
| **SSD**  | NVMe M.2 2280 Far-End Retention Post | **35.0** | **126.0** | $6.7\text{ mm}$ | M2 × 3.5 mm insert + M2×4 screw |
| **WWAN** | WWAN M.2-to-USB Adapter Far-End Post | **298.0** | **186.0** | $6.7\text{ mm}$ | M2 × 3.5 mm insert + M2×4 screw |

---

## 3. External Wall Port Cutout Dimensions

### Right Wall (Mainboard I/O Edge)
Measured from rear hinge ($Y=0$) towards the front ($+Y$):

```
Rear (Hinge) ────────────────────────────────────────────────────────────────────────► Front
[ 18..26 mm ]      [ 42..56 mm ]      [ 63..77 mm ]      [ 85..95 mm ]      [ 100..116 mm ]
  HP 4.5mm DC-In     USB-A #1           USB-A #2           USB-C              HDMI 2.0
 (Center: 22.0)    (Center: 49.0)     (Center: 70.0)     (Center: 90.0)     (Center: 108.0)
 Size: 9.0×9.0 mm  Size: 14.6×7.2 mm  Size: 14.6×7.2 mm  Size: 10.0×4.6 mm  Size: 16.2×7.0 mm
```

### Left Wall (Daughterboard I/O Edge)
Measured from rear hinge ($Y=0$) towards the front ($+Y$):

```
Rear (Hinge) ────────────────────────────────────────────────────────► Front
   [ 33..50 mm ]                       [ 59..73 mm ]
RJ-45 Drop-Jaw Gigabit Ethernet          USB-A 3.0 (5 Gbps)
     (Center: 41.5 mm)                   (Center: 66.0 mm)
     Size: 17.0 × 14.0 mm                Size: 14.6 × 7.2 mm
```

---

## 4. Front Wall & VESA Mount Dimensions

* **Front Wall**:
  * Power Button Aperture: **$X = 292.0\text{ mm}$**, $Z = 12.5\text{ mm}$ above bottom face, $\varnothing 12.2\text{ mm}$ bore for M12 stainless illuminated button (near front-right corner, cleanly avoiding all components).
  * Debossed Front Emblem: Centered at $X = 120.0\text{ mm}$, featuring the custom "DANDROID TV" logotype and dual-antenna TV emblem.
  * Sleek Solid Fascia: Front vertical intake slots removed for an executive, dust-resistant front profile (intake drawn through top lid hex grilles).
* **VESA Mounting**:
  * **Integrated Underside VESA $100 \times 100\text{ mm}$ Keyholes**:
    * 4× M4 keyhole slots recessed directly into the base floor:
      * $X$-coordinates: $145.0\text{ mm}$ and $245.0\text{ mm}$ ($100.0\text{ mm}$ spacing)
      * $Y$-coordinates: $60.0\text{ mm}$ and $160.0\text{ mm}$ ($100.0\text{ mm}$ spacing)
      * Entry hole $\varnothing 9.2\text{ mm}$ allows M4 pan head to insert; $8.0\text{ mm}$ slide slot along $+Y$ locks the unit onto the TV bolts under downward gravity.
      * Internal $14.0\text{ mm}$ diameter floor boss with captive $10.0\text{ mm}$ pocket protects all electronics.
    * Allows completely invisible mounting behind a TV with zero protruding external ears, preserving a sleek standalone media console profile on tabletops.
  * **Optional Perimeter Ears**: Toggleable via `include_vesa_ears = true` in CAD for external perimeter flange mounting if required.
