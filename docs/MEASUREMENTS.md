# Design Assumptions & Measurement Log

**Read this before printing anything except the test plate.**

The CAD model is built on **estimates**. No public drawing, board view, or 3D model of the EliteBook 645 G9 system board could be found, so most dimensions below are plausible placeholders, not sourced data. Each row shows how much the value can currently be trusted and how to check it.

Confidence key:
- 🟢 **Sourced**: from HP QuickSpecs or a standard (e.g. SFF-8201 for 2.5" drives).
- 🟡 **Typical**: an industry-typical value, likely close but unverified for this board.
- 🔴 **Placeholder**: invented to make the model coherent. **Must be measured.**

Fill in the **Measured** column as you go, then update the matching parameter in [`elitebook_645_g9_htpc.scad`](../elitebook_645_g9_htpc.scad).

---

## 1. Facts to confirm before anything else

These decide the layout itself, not just dimensions.

| # | Question | Current assumption | Why it matters | Answer |
| :-- | :-- | :-- | :-- | :-- |
| Q1 | Does your unit have a **barrel DC-in jack**, or does it charge over **USB-C only**? | Barrel jack (corded) | HP QuickSpecs list USB-C power (45 W / 65 W) as standard. If there's no barrel jack, the DC cradle and its wall cutout get removed and power comes through the USB-C port. | |
| Q2 | Is the RJ-45 port on a **separate daughterboard** or soldered to the main board? Which side is it on? | Left-side daughterboard with USB-A | Changes the left wall, the standoffs and the ribbon routing. | |
| Q3 | Which ports are on which edge? | Right: 2× USB-A, HDMI, USB-C, audio, DC. Left: RJ-45, USB-A | QuickSpecs confirm the port **count** (3× USB-A, 1× USB-C, HDMI **2.0**, RJ-45, audio combo) but not the edge each one is on. | |
| Q4 | Is the second M.2 2242 (WWAN) slot **physically present** on your board? | Unknown | Optional extra storage. Many SKUs leave out the connector, and NVMe support in that slot is unconfirmed. | |
| Q5 | How does the power button connect: through the keyboard ribbon, or its own small cable? | Keyboard ribbon (`PWRBTN#`) | Decides how the external button gets wired. **Probe with a multimeter before cutting anything.** | |
| Q6 | Does the board POST with **no battery and no display panel** connected? | Assumed yes | Some HP boards refuse to power on without a battery. Test this **before** designing around a battery-free build. | |
| Q7 | Does the 4 TB drive have a **standard SATA connector**? | Assumed yes | Drives taken out of USB portable enclosures (notably some WD models) can have USB soldered directly to the drive's circuit board, with no SATA connector. | |

---

## 2. Board & component dimensions

Origin = inside bottom-left corner of the enclosure cavity. X runs left→right, Y front→rear, Z is height above the inner floor.

| Item | SCAD parameter | Value used | Confidence | How to measure | Measured |
| :-- | :-- | :-- | :-- | :-- | :-- |
| Board + daughterboard envelope (X × Y) | `inner_length`, `inner_width` | 265 × 155 mm | 🔴 | Ruler/calipers over the board with fan & heatsink attached, plus 2–3 mm clearance | |
| Main board mounting holes (6) | `board_standoffs[0..5]` | see SCAD | 🔴 | Flatbed scan at 300 DPI next to a ruler (README Phase 3), then confirm with the test plate | |
| Fan mounting tabs (2) | `board_standoffs[6..7]` | see SCAD | 🔴 | Same scan | |
| Daughterboard holes (2) | `board_standoffs[8..9]` | see SCAD | 🔴 | Same scan | |
| Height needed under the board | `mb_standoff_h` | 5.0 mm | 🟡 | Tallest part on the underside + 1.5 mm | |
| PCB thickness | (mockup only) | 1.6 mm | 🟡 | Calipers | |
| Fan centre & radius | `fan_center`, `fan_radius` | [85, 112], 28 mm | 🔴 | Scan | |
| Fan height above PCB | (shroud height) | 9.5 mm | 🔴 | Calipers. Sets the lid shroud length | |
| Heatsink fin stack position / width | `exhaust_x_start`, `exhaust_width` | 115 mm, 65 mm | 🔴 | Scan + calipers | |
| Fin stack height | `exhaust_height` | 14 mm | 🔴 | Calipers | |
| Tallest component on top of board | (sets `inner_height`) | ~14 mm above PCB | 🔴 | Calipers. Often the RJ-45 or heatsink | |
| Port cutouts: Y position & Z offset | `right_wall_ports`, `left_wall_ports` | see SCAD | 🔴 | Calipers from the board edge/corner hole to each port centre | |
| Port opening sizes | same | USB-A 15×8, HDMI 18×8.5, USB-C 11×5.5 … | 🟡 | Sizes include ~1 mm clearance for typical plugs. Check against your thickest cables | |
| M.2 SSD top height (sets the drive-shelf height) | (mezzanine design) | ~10.7 mm above floor | 🟡 | Calipers | |
| Power button bore | `pwr_btn_d` | 12.2 mm | 🟢 once switch bought | Measure the thread on the switch you buy | |

---

## 3. 2.5" drive (single 15 mm drive planned)

| Item | Value | Confidence | Notes |
| :-- | :-- | :-- | :-- |
| Footprint | 100.0 × 69.85 mm | 🟢 | SFF-8201 standard |
| Thickness | 15.0 mm | 🟢 | Measure yours. Some 4–5 TB drives are 15 mm, a few are thicker |
| Bottom mounting holes | 4× M3, standard pattern | 🟢 | SFF-8201 |
| SATA-to-USB adapter length past the drive | ~16–20 mm | 🟡 | Measure the adapter you use |
| Spin-up current | ~1 A @ 5 V (typical) | 🟡 | USB-A 5 Gbps ports are rated for 0.9 A. Usually fine for drives sold as bus-powered portables, but test it |

---

## 4. Software & firmware assumptions

| Item | Confidence | Notes |
| :-- | :-- | :-- |
| BIOS menu names (e.g. "Boot on AC attach", "After Power Loss") | 🟡 | Option names differ between HP BIOS versions. Look under *Advanced → Power Management* / *Built-In Device Options*. |
| Pre-boot screen shows on HDMI with no panel attached | 🟡 | That's why the guide says to set up the BIOS **before** removing the screen. |
| Android TV / "Google TV" on x86 | 🔴 | No official Google TV / Android TV OS for PCs (licensed to certified devices only). Community builds (Bliss OS, LineageOS TV x86) generally boot on Ryzen APUs. DRM apps get Widevine L3 → typically SD/480p or blocked. **IPTV in TiviMate is normally DRM-free, so not limited by this.** **Validate with a live USB before teardown** (BUILD_GUIDE Stage 0). |
| TiviMate premium on an uncertified Android build | 🟡 | Premium is bought/activated through the TiviMate Companion app (Google Play). Check that activation works during the live-USB test. |
| rEFInd boot menu working with a USB remote / air-mouse | 🟡 | Generally works. Depends on the remote. |

---

## Change log

| Date | Change | By |
| :-- | :-- | :-- |
| 2026-10-24 | Initial assumptions recorded. HDMI corrected to 2.0. Barrel jack flagged as unconfirmed (QuickSpecs list USB-C power). | — |
