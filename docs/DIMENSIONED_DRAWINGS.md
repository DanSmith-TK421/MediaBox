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
   - The daughterboard (`X85A-IO/B`) goes over the **blue crosshairs (`DB-1`, `DB-2`)**, and the fan and SSD screw positions are the **green crosshairs**.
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
| **MB-5** | Mainboard Rear-Left (end of VRM strip) | **155.5** | **35.5** | $5.0\text{ mm}$ | M2 × 3.5 mm insert + M2×4 screw |
| **MB-6** | Mainboard Rear-Right (on right port bracket near hinge) | **307.0** | **22.5** | $5.0\text{ mm}$ | M2 × 3.5 mm insert + M2×4 screw |
| **DB-1** | Daughterboard Front (near ribbon connector) | **9.5** | **131.0** | $5.0\text{ mm}$ | M2 × 3.5 mm insert + M2×4 screw |
| **DB-2** | Daughterboard Rear (behind RJ-45 jack) | **11.6** | **27.0** | $5.0\text{ mm}$ | M2 × 3.5 mm insert + M2×4 screw |
| **FAN-1**| Blower Fan Tab (Front-Left `M2x4 2∇`, next to daughterboard) | **34.5** | **95.0** | $5.0\text{ mm}$ | M2 × 3.5 mm insert + M2×4 screw |
| **FAN-2**| Blower Fan Tab (Rear-Left `M2x4 1∇`, next to heatpipe) | **38.5** | **42.0** | $5.0\text{ mm}$ | M2 × 3.5 mm insert + M2×4 screw |
| **FAN-3**| Blower Fan Tab (Right `M2x4 3∇`, next to fan header) | **131.0** | **65.6** | $5.0\text{ mm}$ | M2 × 3.5 mm insert + M2×4 screw |
| **SSD**  | NVMe M.2 2280 Far-End Retention Post | **33.0** | **127.0** | $7.7\text{ mm}$ | M2 × 3.5 mm insert + M2×4 screw |

---

## 3. External Wall Port Cutout Dimensions

### Right Wall (Mainboard I/O Edge)
Measured from rear hinge ($Y=0$) towards the front ($+Y$):

```
Rear (Hinge) ────────────────────────────────────────────────────────────────────────► Front
[ 23.5..33.5 mm ]  [ 40.7..55.3 mm ]  [ 61.7..76.3 mm ]  [ 80.4..96.6 mm ]  [ 97.0..106.0 mm ]
  USB-C PD / DP      USB-A #1           USB-A #2           HDMI 2.0          DC-In / Audio
 (Center: 28.5)    (Center: 48.0)     (Center: 69.0)     (Center: 88.5)     (Center: 101.5)
 Size: 10.0×4.6 mm Size: 14.6×7.2 mm  Size: 14.6×7.2 mm  Size: 16.2×7.0 mm  Size: 9.0×9.0 mm
```

### Left Wall (Daughterboard I/O Edge)
Measured from rear hinge ($Y=0$) towards the front ($+Y$):

```
Rear (Hinge) ────────────────────────────────────────────────────────► Front
   [ 33..50 mm ]                       [ 59..73 mm ]
RJ-45 Drop-Jaw Gigabit Ethernet          USB-A 3.0 (5 Gbps)
     (Center: 41.5 mm)                   (Center: 66.0 mm)
     Size: 17.0 × 16.0 mm (open-top)     Size: 14.6 × 7.2 mm
```

---

## 4. Front Wall & Underside Features

* **Front Wall & Power Controls**:
  * **12 mm Illuminated Power Button (Front-Left)**: $\varnothing 12.2\text{ mm}$ circular aperture at $X = 52.0\text{ mm}$, centered vertically at $Z = 8.5\text{ mm}$ above the inner floor ($10.5\text{ mm}$ above the outside bottom, centered in the $19.5\text{ mm}$ front wall). Positioned in front of the blower fan module, providing **$54\text{ mm}$ of clear internal depth** behind the wall to effortlessly fit standard 12 mm metal push buttons with LED rings (20–25 mm body length) and pre-wired socket harnesses without touching motherboard components.
  * **Centered "DANDROID TV" Badge**: Centered horizontally on the front face ($X = 162.0\text{ mm}$), featuring the debossed droid-head TV emblem and "DANDROID TV" wordmark (with play-button "O"), sitting $65\text{ mm}$ to the right of the power button for clean, symmetrical console aesthetics.
  * **Bazzite HTPC OS Power Integration**: Seamlessly integrates with Bazzite OS—short press triggers system suspend/sleep, long press forces power-off, and the LED ring illuminates when active and sleeps in standby. Optional BIOS "Boot on AC Attach" can also be used in conjunction.


* **Top Lid Engineering (Reinforced 2.4 mm Solid Plate with Targeted Breathing)**:
  * **Solid 2.4 mm Wall Thickness (JLCPCB DFM Compliant)**: Full 2.4 mm solid thickness throughout, eliminating thin-wall warnings (>1.2 mm safe threshold) and preventing warpage during SLA/SLS curing.
  * **Primary Active Fan Intake**: $\varnothing 48.0\text{ mm}$ round hex-pattern intake centered over the blower fan impeller ($X=84.5\text{ mm}, Y=65.5\text{ mm}$), mating to an internal drop shroud that seals fresh ambient air straight into the centrifugal blower.
  * **Dual Dedicated Breathing Slots**:
    * **NVMe SSD Slot**: Clean 2-row hex slot (\times 18\text{ mm}$) directly above the M.2 2280 SSD (=36..118\text{ mm}, Y=118..136\text{ mm}$).
    * **DDR4 SODIMM RAM Slot**: Matching clean hex slot (\times 22\text{ mm}$) directly over the dual DDR4 RAM sticks (=148..284\text{ mm}, Y=92..114\text{ mm}$).
  * **Debossed Clean Brand Lockup**: $46.0\text{ mm}$ wide vector brand lockup (droid-head TV emblem + "DANDROID TV" wordmark) centered on the solid right panel ($X = 220\text{ mm}, Y = 52\text{ mm}$), debossed 0.5 mm deep (1.9 mm solid base underneath, JLCPCB DFM compliant). Oriented so the bottom of the text faces the front of the case for natural viewing when approaching the TV console.
* **Underside Floor & Mounting**:
  * **100% Solid Floor**: Bottom floor is completely solid (no floor hex cutouts) to eliminate dust ingress, prevent table debris from reaching motherboard traces, and ensure flawless first-layer bed adhesion during printing.
  * **4× Recessed Rubber Foot Pockets**: $\varnothing 14.0\text{ mm} \times 0.8\text{ mm}$ deep round recesses located at all 4 corners for standard adhesive silicone rubber feet, keeping the chassis elevated and vibration-damped.
  * **Integrated Underside VESA $100 \times 100\text{ mm}$ Keyholes**:
    * 4× M4 keyhole slots recessed directly into the base floor:
      * $X$-coordinates: $144.0\text{ mm}$ and $244.0\text{ mm}$ ($100.0\text{ mm}$ spacing)
      * $Y$-coordinates: $33.0\text{ mm}$ and $133.0\text{ mm}$ ($100.0\text{ mm}$ spacing)
      * Entry hole $\varnothing 9.2\text{ mm}$ allows M4 pan head to insert; $8.0\text{ mm}$ slide slot along $+Y$ locks the unit onto the TV bolts under downward gravity.
      * The screw heads rest on top of the $2.0\text{ mm}$ floor inside the case, so set the TV screws to protrude about $2.5\text{ mm}$. All four keyholes sit under the main board, leaving about $1.9\text{ mm}$ between an M4 pan head and the board.
    * Allows completely invisible mounting behind a TV with zero protruding external ears, preserving a sleek standalone media console profile on tabletops.
  * **Optional Perimeter Ears**: Toggleable via `include_vesa_ears = true` in CAD for external perimeter flange mounting if required.
