# HP EliteBook 645 G9 Headless TV PC Mod

Converts an **HP EliteBook 645 G9** (AMD Ryzen 5000U) into a slim, VESA-mounted media PC behind a TV, in a custom 3D-printed enclosure with a single internal 2.5" drive for media.

---

## ⚠️ Design status

| Area | Status |
| :-- | :-- |
| Enclosure concept (layout, vents, VESA, lid, inserts) | ✅ Sound |
| Board dimensions, hole positions, port positions | 🔴 **Estimated, not measured.** Must be checked against the real board before printing anything except the test plate |
| Power input (barrel vs USB-C) | 🔴 **Unconfirmed.** HP QuickSpecs list USB-C power as standard |
| Single 15 mm 2.5" drive bay | 🟡 Planned, not yet modelled |
| Android TV / "Google TV" on x86 | 🔴 Experimental. No official build exists |

Full list of assumptions and how to check each one: **[docs/MEASUREMENTS.md](docs/MEASUREMENTS.md)**

---

## Documentation

| Doc | Use it for |
| :-- | :-- |
| [docs/BUILD_GUIDE.md](docs/BUILD_GUIDE.md) | Step-by-step build with checkpoints (BIOS → teardown → measure → test print → print → assemble → thermal test → mount) |
| [docs/BOM.md](docs/BOM.md) | Parts, fasteners, tools, filament: what you have and what to buy |
| [docs/MEASUREMENTS.md](docs/MEASUREMENTS.md) | Every assumption with a confidence level and a blank "Measured" column |

## Project files

| File | Purpose |
| :-- | :-- |
| [elitebook_645_g9_htpc.scad](elitebook_645_g9_htpc.scad) | Parametric OpenSCAD model. `render_part`: `assembly`, `open_view`, `internals`, `base`, `lid`, `test_plate` |
| [Open_in_OpenSCAD.bat](Open_in_OpenSCAD.bat) | Opens the model in the portable OpenSCAD install |
| [stl/](stl/) | Exported STLs (regenerate after changing parameters) |
| [elitebook_645_g9_htpc.py](elitebook_645_g9_htpc.py) | Optional `build123d` script for STEP export (needs Python; not kept in sync with the SCAD) |

> [!NOTE]
> The portable OpenSCAD used so far lives in the assistant's scratch folder. For long-term use, install OpenSCAD properly (openscad.org) and update the path in `Open_in_OpenSCAD.bat`.

---

## Confirmed specs (HP QuickSpecs)

- Ports: 3× USB-A 5 Gbps (1 charging), 1× USB-C 10 Gbps (USB PD + DisplayPort 1.4), **HDMI 2.0**, RJ-45, 3.5 mm combo jack
- Power: HP USB-C adapter, 45 W or 65 W (barrel jack not confirmed for this model)
- Laptop dimensions: 321.9 × 213.9 × 19.9 mm
- RAM: 2× DDR4 SODIMM · Storage: M.2 2280 NVMe (+ optional WWAN M.2 slot)

## Software plan (summary)

1. **Windows 11** for general use and DRM streaming services (Netflix, Prime, Disney+ in HD via Windows apps/Edge).
2. **Android TV-style dual-boot for TiviMate (IPTV), to be validated by a live-USB test before teardown.** Official Google TV / Android TV OS is only licensed to certified TV devices, so this means a community x86 build (e.g. Bliss OS or a LineageOS TV x86 build), with rEFInd as a remote-friendly boot menu.
   - Plain IPTV (M3U / Xtream) normally carries **no Widevine DRM**, so TiviMate shouldn't be quality-limited. The real risks are hardware support (Wi-Fi, HDMI audio, sleep, remote), ARM-to-x86 app translation, and video decode performance.
   - DRM apps on these builds get **Widevine L3 on an uncertified device**: typically **SD/480p** or blocked. Use Windows for those.
3. The 4 TB drive connects internally over USB 3.0 (5 Gbps, plenty for media: a 4K remux needs well under 100 Mbit/s).
