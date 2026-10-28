# HP EliteBook 645 G9 Headless TV PC Mod

Converts an **HP EliteBook 645 G9** (AMD Ryzen 5000U APU) into an ultra-slim, VESA-mounted HTPC behind a TV, in a custom 3D-printable enclosure (**324 × 166 × 19.5 mm**) using high-speed internal **M.2 NVMe SSD** storage.

---

## 📷 Enclosure Previews & Interactive 3D Models (v5)

| Front View (Debossed DANDROID TV Logo) | Assembly View (Lid Translucent) |
| :---: | :---: |
| ![Front View](preview_front.png) | ![Assembly Preview](preview_assembly.png) |
| **Top-Down Internal Layout (Ultra-Slim Profile)** | **Right Wall Ports (HP 4.5mm DC + USBs + HDMI)** |
| ![Top-Down Layout](preview_open_top.png) | ![Right Ports View](preview_right_ports.png) |

> [!TIP]
> **Interactive 3D Viewer on GitHub:** Click any of the STL files below on GitHub to open GitHub's built-in interactive 3D model viewer (rotate, pan, and zoom in your browser):
> - 🧊 **[`stl/elitebook_645_g9_base.stl`](stl/elitebook_645_g9_base.stl)** — Enclosure Base Shell (with internal DC cradle & 100×100 VESA keyholes)
> - 🧊 **[`stl/elitebook_645_g9_lid.stl`](stl/elitebook_645_g9_lid.stl)** — Enclosure Lid with Hex Grilles & Fan Shroud
> - 🧊 **[`stl/test_plate_main.stl`](stl/test_plate_main.stl)** — 1.2 mm Mainboard Calibration Test Plate
> - 🧊 **[`stl/test_plate_left.stl`](stl/test_plate_left.stl)** — 1.2 mm Daughterboard / Fan / SSD Calibration Test Plate

---

## 🎯 Design Highlights

- **Ultra-Slim, Low-Cost Print (v5)**: By eliminating the bulky 2.5" mechanical HDD and utilizing internal M.2 NVMe SSD storage, enclosure height is cut nearly in half to **19.5 mm** (outside dimensions **324 × 166 × 19.5 mm**). Total material volume is just **~155 cm³** (down >60% from v3's 395 cm³ and 47% from v4's 291 cm³), slashing 3D print costs to an all-time low.
- **Clean Exterior (No Cable Loops)**: Right wall is solid and clean with zero pass-through notches or external adapter loops.
- **Dual Power Support**: Features a dedicated right-wall cutout and internal retention cradle for the original **HP 4.5 mm blue-tip DC-in barrel jack**, plus full compatibility with standard 65W+ **USB-C Power Delivery** chargers.
- **Dedicated Airflow Ducting**: Cold air is drawn directly into the blower fan and across the CPU/RAM via hex grilles in the lid, with positive-pressure exhaust venting through rear louvres aligned with the fin stack.
- **Fail-Safe Print-to-Order Calibration**: Includes a 1:1 scale printable 2D paper alignment template ([`docs/1_TO_1_PRINTABLE_ALIGNMENT_TEMPLATE.svg`](docs/1_TO_1_PRINTABLE_ALIGNMENT_TEMPLATE.svg)) to verify hole alignments on regular paper with zero financial risk before ordering the 3D print.
- **Invisible 100×100 mm VESA Keyholes**: 4 recessed M4 keyhole slots in the bottom plate allow tool-less slide-to-lock TV mounting with zero protruding external ears, preserving a sleek standalone AV console profile on tabletops.
- **Front-Left 12 mm Illuminated Power Button**: Features an aperture for a 12 mm stainless steel momentary push button with an LED status ring ($X = 52.0\text{ mm}$, $54\text{ mm}$ of clear internal depth), providing tactile power/sleep control and LED status when running **Bazzite HTPC OS**.
- **No-Solder Automation Option**: Supports hands-off operation via the motherboard's native "Boot on AC Attach" BIOS feature, allowing smart plugs or TV-switched outlets to power the PC without modifying motherboard traces.

---

## 💰 Project Economics & Part-Out Strategy

This project transforms an unsellable, damaged, or decommissioned laptop into a high-performance 6-core/12-thread media console:

* **Sunk Cost Repurposing**: Reusing the Ryzen 5000U APU, DDR4 SODIMMs, NVMe SSD, and Wi-Fi 6E module eliminates the £200–£350 cost of buying a standalone mini PC.
* **Cost-Neutral Build via Parts Resale**: Parting out undamaged cosmetic and peripheral assemblies on eBay recovers **~£80–£110**, easily covering 100% of the 3D printing and hardware costs:
  * **Complete Screen Assembly** (lid, LCD, hinges, bezel): **£45–£75** (keep intact as a drop-in repair assembly).
  * **Original HP RH03XL 51.3 Wh Battery**: **£20–£35** (run `powercfg /batteryreport` before teardown to document health).
  * **Palmrest + Keyboard + Base Cover**: **£25–£35** (sought after for spill repairs due to heat-staked keys).
* **Pre-Flight Lock Check**: Always verify the BIOS is free of administrator passwords, Computrace/Absolute persistence, and BitLocker before disassembly.

---

## 🚦 Design Status

| Area | Status | Notes |
| :--- | :--- | :--- |
| **Enclosure Structure** | ✅ Verified | Ultra-slim v5 base & lid modeled in OpenSCAD (19.5 mm total height, ~155 cm³ material). |
| **Internal Storage** | ✅ Verified | High-speed M.2 2280 NVMe SSD on motherboard. Optional bulk external storage via rear USB ports. |
| **Power Delivery** | ✅ Confirmed | Dual-power options: HP 4.5 mm DC barrel jack (with internal solid backstop) or 65W+ USB-C Power Delivery. |
| **Hole & Port Alignment** | ✅ Calibrated | Calibrated from teardown photos; verify with 1:1 paper template before ordering print. |
| **HTPC Operating System** | ✅ Configured | **Bazzite HTPC OS** (Steam Big Picture Gamepad UI, instant suspend/wake, HDR support, Kodi/Plex/Jellyfin flatpaks). |

---

## 📚 Project Documentation

- **[docs/BUILD_GUIDE.md](docs/BUILD_GUIDE.md)**: End-to-end print-to-order guide (Pre-flight BIOS/locks & battery report → Paper template validation → Online 3D print ordering → Teardown & resale preservation → Assembly).
- **[docs/BOM.md](docs/BOM.md)**: Comprehensive bill of materials with search terms, fasteners, resale breakdown, and hardware upgrades.
- **[docs/DIMENSIONED_DRAWINGS.md](docs/DIMENSIONED_DRAWINGS.md)**: Engineering coordinate tables, port dimensions, and hole centerlines.
- **[docs/1_TO_1_PRINTABLE_ALIGNMENT_TEMPLATE.svg](docs/1_TO_1_PRINTABLE_ALIGNMENT_TEMPLATE.svg)**: 1:1 printable 2D template with 100 mm calibration scale bar.

---

## 📁 Repository Structure

```
├── README.md                      # Project overview and current status
├── elitebook_645_g9_htpc.scad     # Parametric OpenSCAD CAD source (v3)
├── Open_in_OpenSCAD.bat           # Quick launcher (portable OpenSCAD 2021.01 in %LOCALAPPDATA%\Programs)
├── tools/
│   └── make_alignment_template.py # Regenerates the 1:1 templates from the .scad (stdlib Python)
├── docs/
│   ├── ALIGNMENT_TEMPLATE_A4_TILED.pdf         # 1:1 template, 4 x A4 sheets to tape + check sheet
│   ├── ALIGNMENT_TEMPLATE_A3.pdf               # 1:1 template, 1 x A3 sheet + check sheet
│   ├── 1_TO_1_PRINTABLE_ALIGNMENT_TEMPLATE.svg # 1:1 scale printable 2D paper dry-fit template
│   ├── BOM.md                                  # Bill of materials and hardware sourcing
│   ├── BUILD_GUIDE.md                          # Print-to-order guide and assembly checklist
│   ├── DIMENSIONED_DRAWINGS.md                 # Engineering coordinate tables and port specs
│   └── MEASUREMENTS.md                         # Hardware assumptions and measurement log
├── stl/
│   ├── test_plate_main.stl        # 1.2mm calibration frame for mainboard
│   ├── test_plate_left.stl        # 1.2mm calibration frame for daughterboard/fan/SSD
│   ├── elitebook_645_g9_base.stl  # Enclosure base shell with 2.5" bay & standoffs
│   └── elitebook_645_g9_lid.stl   # Enclosure lid with fan/CPU/drive hex grilles
└── Reference Pics/                # Teardown reference photos
```

---

## 💻 Software Strategy

1. **Windows 11**:
   - Primary OS for general PC use, local file management, and Widevine L1 certified DRM video playback (Netflix, Prime, Disney+ in full HD/4K).
2. **Android TV / TiviMate Dual-Boot**:
   - Community x86 build (e.g., Bliss OS or LineageOS TV x86) with rEFInd bootloader.
   - Standard IPTV (M3U / Xtream codes) in TiviMate does not require Widevine DRM, so streaming operates without resolution throttling.
   - Always run the non-destructive **Stage 0 Live-USB test** (detailed in `BUILD_GUIDE.md`) before tearing down the laptop chassis.
