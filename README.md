# HP EliteBook 645 G9 Headless TV PC Mod

Converts an **HP EliteBook 645 G9** (AMD Ryzen 5000U APU) into an ultra-slim, VESA-mounted HTPC behind a TV, in a custom 3D-printable enclosure housing an internal **2.5" 15 mm 4 TB HDD** for media storage.

---

## 📷 Enclosure Previews & Interactive 3D Models (v3.3)

| Front-Right View (Debossed DANDROID TV Logo & Illuminated Button) | Assembly View (Lid Translucent) |
| :---: | :---: |
| ![Front View](preview_front.png) | ![Assembly Preview](preview_assembly.png) |
| **Top-Down Internal Layout (WWAN-to-HDD Routing)** | **Open Chassis Isometric View** |
| ![Top-Down Layout](preview_open_top.png) | ![Open Layout Preview](preview_open_iso.png) |

> [!TIP]
> **Interactive 3D Viewer on GitHub:** Click any of the STL files below on GitHub to open GitHub's built-in interactive 3D model viewer (rotate, pan, and zoom in your browser):
> - 🧊 **[`stl/elitebook_645_g9_base.stl`](stl/elitebook_645_g9_base.stl)** — Enclosure Base Shell
> - 🧊 **[`stl/elitebook_645_g9_lid.stl`](stl/elitebook_645_g9_lid.stl)** — Enclosure Lid with Hex Grilles & Fan Shroud
> - 🧊 **[`stl/test_plate_main.stl`](stl/test_plate_main.stl)** — 1.2 mm Mainboard Calibration Test Plate
> - 🧊 **[`stl/test_plate_left.stl`](stl/test_plate_left.stl)** — 1.2 mm Daughterboard / Fan / SSD Calibration Test Plate

---

## 🎯 Design Highlights

- **Ultra-Slim Profile**: By removing the internal 51.3 Wh battery, the 15 mm 4 TB drive sits directly on the floor in the front cavity on 2 mm vibration-damping silicone pads. This eliminates the need for an elevated mezzanine shelf and keeps the internal height at only **20 mm** (~26 mm total enclosure height).
- **Photo-Calibrated Layout**: Hardware placement, heatsink exhaust louvres, and side ports have been dimensionally calibrated against real teardown photos (`Reference Pics/Photos-1-001/`) with an in-frame metric rule.
- **Dedicated Airflow Ducting**: Cold air is drawn directly into the blower fan and across the CPU/RAM via hex grilles in the lid, with positive-pressure exhaust venting through rear louvres aligned with the fin stack.
- **Fail-Safe Calibration Workflow**: Includes two printable 1.2 mm test plates ([`stl/test_plate_main.stl`](stl/test_plate_main.stl) and [`stl/test_plate_left.stl`](stl/test_plate_left.stl)) so hole alignments can be verified in 20 minutes before printing the full enclosure.
- **VESA 100×100 Mounting**: Integrated mounting tabs for attachment directly behind your TV or monitor.

---

## 🚦 Design Status

| Area | Status | Notes |
| :--- | :--- | :--- |
| **Enclosure Structure** | ✅ Verified | Base, lid, threaded inserts, VESA tabs, and hex grilles fully modeled in OpenSCAD v3. |
| **Internal 2.5" Drive Bay** | ✅ Verified | 15 mm HDD bay integrated into former battery bay with side rail screw slots and cable exit channel. |
| **Power Delivery** | ✅ Confirmed | Powered via rear-most USB-C port (45W / 65W PD). No barrel jack required. |
| **Hole & Port Alignment** | 🟡 Calibrated | Calibrated from teardown photos; verify with test plates before full print. |
| **Dual-Boot Software Plan** | 🟡 Outlined | Windows 11 (DRM streaming/general use) + Android TV x86 / TiviMate (DRM-free IPTV). |

---

## 📚 Project Documentation

- **[docs/BUILD_GUIDE.md](docs/BUILD_GUIDE.md)**: 8-stage assembly checklist (Stage 0 Live-USB test → BIOS setup → Teardown → Test plate print → Enclosure print → Final assembly).
- **[docs/BOM.md](docs/BOM.md)**: Comprehensive bill of materials (screws, heat-set inserts, cables, push button, print specs).
- **[docs/MEASUREMENTS.md](docs/MEASUREMENTS.md)**: Technical measurement log, component standards reference, and calibration instructions.

---

## 📁 Repository Structure

```
├── README.md                      # Project overview and current status
├── elitebook_645_g9_htpc.scad     # Parametric OpenSCAD CAD source (v3)
├── Open_in_OpenSCAD.bat           # Quick launcher for OpenSCAD
├── docs/
│   ├── BOM.md                     # Bill of materials and hardware sourcing
│   ├── BUILD_GUIDE.md             # Assembly and configuration instructions
│   └── MEASUREMENTS.md            # Hardware assumptions and measurement log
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
