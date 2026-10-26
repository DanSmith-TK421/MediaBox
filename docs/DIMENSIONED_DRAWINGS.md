# 2D Dimensioned Engineering Drawings & Validation Guide

This document provides full mechanical dimensions, datum references, and a **1:1 scale paper template** to validate your physical hardware against the CAD model **before** ordering a 3D print.

---

## 1. Printable 1:1 Scale Paper Template

> 📄 **Print these** (generated from the `.scad` by [`tools/make_alignment_template.py`](../tools/make_alignment_template.py)):
> - [`ALIGNMENT_TEMPLATE_A4_TILED.pdf`](ALIGNMENT_TEMPLATE_A4_TILED.pdf): 4 × A4 landscape sheets to tape together, plus a check sheet
> - [`ALIGNMENT_TEMPLATE_A3.pdf`](ALIGNMENT_TEMPLATE_A3.pdf): 1 × A3 landscape sheet, plus a check sheet
> - [`1_TO_1_PRINTABLE_ALIGNMENT_TEMPLATE.svg`](1_TO_1_PRINTABLE_ALIGNMENT_TEMPLATE.svg): the same drawing for on-screen viewing
>
> After changing any hardware position in the `.scad`, run `python tools/make_alignment_template.py` and reprint.

### How to Validate Using Paper (Zero 3D Print Cost):
1. Open a PDF and print it at **`Actual size`** / **`100%`** (do **NOT** choose *"Fit to page"*).
2. **Scale Verification Check**: The 100 mm calibration bar (A3) or the 50 mm bar on each A4 sheet must measure exactly right.
3. **A4 only**: Trim each sheet along its magenta *CUT* edge, overlay it on its neighbour so the magenta targets and grid line up, and tape.
4. **Dry-Fit**: The drawing uses the same view as photo `PXL_20261025_100633829.jpg`: hinge edge at the bottom, RJ-45 daughterboard on the left. Lay the bare boards components-up (keyboard side on the paper).
   - Every main board hole should sit over a **red crosshair (`MB-1` to `MB-6`)**, and the board edge should follow the dashed navy outline.
   - The daughterboard (`X85A-IO/B`) goes over the **blue crosshairs (`DB-1`, `DB-2`)**, and the fan, SSD and WWAN screw positions are the **green crosshairs**.
   - Record any offsets on the check sheet (last page of each PDF).

---

## 2. Standoff & Mounting Hole Coordinate Table

All coordinates are in millimeters in the `.scad` **laptop frame**:
- **Origin $(0,0)$**: The laptop's left-rear outer corner (left outer edge, hinge edge). The enclosure's inner cavity corner is at $(2, 2)$ and its outer corner at $(-1, -1)$.
- **$+X$**: Towards the right wall (ports side).
- **$+Y$**: Towards the front wall (battery / power button side).
- **$Z=0$**: Top surface of the $2.0\text{ mm}$ enclosure floor. The board's underside sits $7.0\text{ mm}$ above the outside bottom.

| Ref ID | Description | $X$ (mm) | $Y$ (mm) | Height above Floor | Screw Spec |
| :--- | :--- | :---: | :---: | :---: | :--- |
| **MB-1** | Mainboard Front-Left (near NVMe) | **127.0** | **141.0** | $5.0\text{ mm}$ | M2 × 3.5 mm insert + M2×4 screw |
| **MB-2** | Mainboard Front-Center (left of battery plug) | **209.0** | **141.0** | $5.0\text{ mm}$ | M2 × 3.5 mm insert + M2×4 screw |
| **MB-3** | **Mainboard Center (Between DDR4 RAM slots)** | **216.0** | **92.0** | $5.0\text{ mm}$ | M2 × 3.5 mm insert + M2×4 screw |
| **MB-4** | Mainboard Front-Right (near WWAN slot) | **276.0** | **143.0** | $5.0\text{ mm}$ | M2 × 3.5 mm insert + M2×4 screw |
| **MB-5** | Mainboard Rear-Left (end of VRM strip) | **158.0** | **36.0** | $5.0\text{ mm}$ | M2 × 3.5 mm insert + M2×4 screw |
| **MB-6** | Mainboard Rear-Right (near Wi-Fi card) | **294.0** | **33.0** | $5.0\text{ mm}$ | M2 × 3.5 mm insert + M2×4 screw |
| **DB-1** | Daughterboard Front (near ribbon connector) | **9.5** | **131.0** | $5.0\text{ mm}$ | M2 × 3.5 mm insert + M2×4 screw |
| **DB-2** | Daughterboard Rear (behind RJ-45 jack) | **16.0** | **29.0** | $5.0\text{ mm}$ | M2 × 3.5 mm insert + M2×4 screw |
| **FAN-1**| Blower Fan Tab (Left, next to daughterboard) | **36.5** | **111.0** | $5.0\text{ mm}$ | M2 × 3.5 mm insert + M2×4 screw |
| **FAN-2**| Blower Fan Tab (Rear-Left, next to heatpipe) | **38.0** | **42.0** | $5.0\text{ mm}$ | M2 × 3.5 mm insert + M2×4 screw |
| **FAN-3**| Blower Fan Tab (Right, next to display socket) | **131.0** | **66.0** | $5.0\text{ mm}$ | M2 × 3.5 mm insert + M2×4 screw |
| **SSD**  | NVMe M.2 2280 Far-End Retention Post | **35.0** | **126.0** | $7.7\text{ mm}$ | M2 × 3.5 mm insert + M2×4 screw |
| **WWAN** | WWAN M.2-to-USB Adapter Far-End Post | **298.0** | **186.0** | $7.7\text{ mm}$ | M2 × 3.5 mm insert + M2×4 screw |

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
  * Debossed Front Logo: the droid-head TV emblem (17 mm tall) and the "DANDROID TV" wordmark (O drawn as a play button) at the opposite end of the front face from the power button, at the button's height and the same gap to the end of the face. The emblem and wordmark are also on the lid, by the front edge.
  * Sleek Solid Fascia: Front vertical intake slots removed for an executive, dust-resistant front profile (intake drawn through top lid hex grilles).
* **VESA Mounting**:
  * **Integrated Underside VESA $100 \times 100\text{ mm}$ Keyholes**:
    * 4× M4 keyhole slots recessed directly into the base floor:
      * $X$-coordinates: $144.0\text{ mm}$ and $244.0\text{ mm}$ ($100.0\text{ mm}$ spacing)
      * $Y$-coordinates: $59.0\text{ mm}$ and $159.0\text{ mm}$ ($100.0\text{ mm}$ spacing)
      * Entry hole $\varnothing 9.2\text{ mm}$ allows M4 pan head to insert; $8.0\text{ mm}$ slide slot along $+Y$ locks the unit onto the TV bolts under downward gravity.
      * The screw heads rest on top of the $2.0\text{ mm}$ floor inside the case, so set the TV screws to protrude about $2.5\text{ mm}$. The two keyholes at $Y = 59$ sit under the main board, leaving about $1.9\text{ mm}$ between an M4 pan head and the board.
    * Allows completely invisible mounting behind a TV with zero protruding external ears, preserving a sleek standalone media console profile on tabletops.
  * **Optional Perimeter Ears**: Toggleable via `include_vesa_ears = true` in CAD for external perimeter flange mounting if required.
