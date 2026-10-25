# Bill of Materials

Status key: **Have** = already owned · **Buy** = needs sourcing · **Decide** = depends on an open question in [MEASUREMENTS.md](MEASUREMENTS.md).

No prices or shop links are included because they go stale. The **search terms** column gives wording that turns up the right part.

---

## 1. Core hardware

| Part | Qty | Status | Spec / notes |
| :-- | :-- | :-- | :-- |
| HP EliteBook 645 G9 (main board, fan/heatsink, RAM, NVMe SSD, Wi-Fi card) | 1 | Have | Donor laptop |
| Original HP power adapter | 1 | Have | **Check type (Q1):** USB-C (45/65 W) or barrel. A 65 W adapter is recommended. |
| 2.5" 4 TB HDD, 15 mm | 1 | Have | Media storage. Check it has a SATA connector (Q7). |
| 2.5" SATA SSD | 1 | Have | Spare. Fits the same bay with a spacer if ever needed. |
| CR2032 / RTC battery (existing) | 1 | Have | Reuse the board's own cell and lead |

## 2. Electronics to buy

| Part | Qty | Status | Spec / notes | Search terms |
| :-- | :-- | :-- | :-- | :-- |
| SATA-to-USB 3.0 adapter, short / board-style | 1 | Buy | UASP support. Compact plug-on board, **not** a cable with a big dongle. ASMedia or JMicron chipset. Shortest possible length past the drive (≤20 mm). | "SATA to USB 3.0 adapter board UASP 2.5" |
| Short USB-A cable, right-angle (drive → left USB-A port) | 1 | Buy | 10–20 cm. Right-angle plug keeps the loop tight against the case. Length and angle get confirmed after the board is measured. | "USB 3.0 right angle short cable 15cm" |
| 12 mm momentary push button | 1 | Buy | Normally-open, momentary, M12 thread, flat metal head. LED ring optional. If it has an LED, check its voltage. | "12mm momentary push button switch metal flat" |
| Thin hook-up wire (button) | ~30 cm | Have/Buy | 26–28 AWG silicone | "28 AWG silicone wire" |
| Wi-Fi antennas (if the laptop's own can't be reused) | 2 | Decide | Adhesive flexible PCB antennas. **Check the Wi-Fi card's connector type (MHF4 vs MHF1)** before buying. | "MHF4 adhesive PCB antenna wifi 6E" |
| Heat-shrink assortment | — | Have/Buy | For button wiring | |

## 3. Fasteners & inserts

| Part | Qty | Spec | Used for |
| :-- | :-- | :-- | :-- |
| Brass heat-set insert M2.5 | 10 (+5 spare) | M2.5 × 4 mm long × 3.5 mm OD | Board, fan and daughterboard standoffs |
| Brass heat-set insert M3 | 8 (+4 spare) | M3 × 5 mm long × 4.5 mm OD | 4× lid corners, 4× drive shelf pillars |
| M2.5 pan-head screws | 10 | M2.5 × 5 mm | Board mounting. **Reuse HP's original screws if they fit the inserts** |
| M3 socket cap screws | 4 | M3 × 12 mm | Lid |
| M3 screws (drive shelf → pillars) | 4 | M3 × 6 mm | Drive shelf |
| M3 flat-head screws (drive → shelf) | 4 | M3 × 4–5 mm, **UNC 6-32 if your drive uses it** | 2.5" drives use **M3**. 3.5" drives use 6-32. Check with one screw first. |
| Rubber grommets / anti-vibration washers | 4 | For M3 | Cuts HDD hum passing into the TV and wall |
| M4 screws for VESA | 4 | Length = TV insert depth + 3.6 mm floor + washer | Mount to TV. Check the depth of your TV's VESA inserts. |
| Micro zip-ties | 4–10 | 2.5 × 100 mm | Internal cable anchors |

## 4. Printing

| Item | Spec |
| :-- | :-- |
| Filament | **PETG** (easiest) or ASA/ABS. Avoid PLA: it softens near the heatsink and behind a warm TV. |
| Rough quantity | Base ~250–350 g, lid ~100 g, drive shelf ~30 g, test plate ~25 g (estimates) |
| Build plate needed | ≥ 272 × 182 mm with VESA ears (≥ 272 × 162 mm without). **Check your printer.** |
| Light pipe (optional) | Offcut of clear 1.75 mm filament |

## 5. Tools

- Soldering iron with a heat-set insert tip (or a conical tip)
- Multimeter (continuity mode) to find the power-button pins
- Calipers (digital, 0.01 mm)
- Flatbed scanner and a steel ruler
- Precision screwdrivers (Phillips #0/#1, Torx T5 if needed)
- Plastic spudger / pry tools for the laptop teardown
- Thermal paste (if repasting the CPU while it's apart)
