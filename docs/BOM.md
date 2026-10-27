# Bill of Materials

Status key: **Have** = already owned · **Buy** = needs sourcing · **Free (Reuse)** = salvaged from the donor laptop.

---

## 1. Core Hardware & Salvaged Parts

| Part | Qty | Status | Spec / notes |
| :--- | :--- | :--- | :--- |
| **HP EliteBook 645 G9** | 1 | Have | System board, blower fan, heatsink, DDR4 SODIMMs, M.2 NVMe SSD, Wi-Fi 6E module |
| **Power Adapter** | 1 | Have | **Dual Power Support**: Use either an original HP 45W/65W 4.5 mm blue-tip AC barrel adapter (chassis features dedicated internal retention cradle & right-wall port) OR a standard 65W+ USB-C Power Delivery charger |
| **2.5" 4 TB HDD (15 mm)** | 1 | Have | Primary media storage (SFF-8201 SATA) |
| **2.5" SATA SSD (7 mm)** | 1 | Have | Spare / optional secondary OS drive (can sit in the middle front bay if desired) |
| **CR2032 RTC Battery** | 1 | Free (Reuse) | Keep connected to motherboard |
| **Original Stereo Speakers** | 2 | Free (Reuse) | Snap into the printed front-left and front-right speaker cradles inside the base |

> [!TIP]
> **Part-Out Strategy & Cost Offset (~£80–£110 net resale value):**
> If the donor laptop cannot be sold as an intact system (e.g. unknown origin, asset tags, or preference to reuse the Ryzen APU), parting out the undamaged cosmetic and peripheral assemblies easily offsets 100% of the 3D printing and auxiliary hardware costs:
> - **Complete Top Screen Assembly (~£45–£75)**: 14" FHD LCD + lid + hinges + bezel + factory antennas (keep 100% intact; do **not** dismantle the bezel—repair shops actively buy complete drop-in assemblies).
> - **Original HP RH03XL 51.3 Wh Battery (~£20–£35)**: (`M64307-2C1` / `TPN-DB0L`). Run `powercfg /batteryreport` before removal to screenshot cycle count and health for top dollar. Note: standalone Li-Ion batteries require a UN 3480 shipping label.
> - **Palmrest + Backlit Keyboard + Trackpad (`HSN-Q27C`) (~£20–£35)**: EliteBook keyboards are factory heat-staked into the palmrest, making this complete upper shell high in demand for liquid spill repairs.
> - **Bottom Cover & LTE / WWAN M.2 Card (~£10–£20)**: Aluminum base plate and M.2 cellular card (`21506W`).

---

## 2. Electronics, Adapters & Upgrades to Buy

| Part | Qty | Status | Spec / notes | Search terms |
| :--- | :--- | :--- | :--- | :--- |
| **WWAN (M.2 Key-B) to USB 3.0 Female Adapter (with 5V Boost)** | 1 | Buy (Optional) | Plugs into the vacated LTE (`21506W`) M.2 Key-B slot on the front-right of the motherboard and provides a dedicated 5 Gbps internal USB 3.0 Type-A female port with 3.3V→5V boost power. *(Alternative: route a short flat USB 3.0 ribbon cable externally to the side port).* | `"ADT-Link R54SF"`, `"M.2 Key B to USB 3.0 female adapter 5V boost"`, `"NGFF B-Key Male to USB 3.0 Female laptop WWAN"` |
| **SATA-to-USB 3.0 Bridge Adapter** | 1 | Buy | Compact plug-on board or short 15–20 cm cable with UASP (ASMedia ASM1153E or JMicron JMS578). Plugs directly into the internal WWAN-to-USB 3.0 port for maximum unshared HDD bandwidth. | `"SATA to USB 3.0 adapter UASP 2.5 short cable"` |
| **Internal Wi-Fi 6E / Bluetooth Antennas (IPEX MHF4)** | 1 pair | Buy | Pair of self-adhesive internal PCB/foil antennas with **MHF4 (IPEX Gen 4)** micro-coax snap connectors (~20–30 cm leads) for the M.2 2230 Wi-Fi 6E card. Keeps your original laptop screen assembly 100% intact for resale. | `"MHF4 internal wifi 6E antenna pair adhesive"`, `"IPEX4 M.2 NGFF wifi bluetooth internal antenna"` |
| **2.4 GHz USB Air-Mouse / Google-TV Style Remote** | 1 | Buy | Gives you a sofa D-pad for TiviMate/Android TV, gyro pointer for Windows, and works in the rEFInd boot menu before any OS loads. Plugs into one of the external USB-A ports. | `"G20S Pro BT air mouse remote"`, `"WeChip W1 2.4GHz air mouse"` |
| **Thermal Interface Material** | 1 | Buy | Fresh thermal compound or phase-change pad applied to the Ryzen APU while the board is out to drop temps 5–10 °C and keep the fan silent behind the TV. | `"Honeywell PTM7950 pad"` or `"Arctic MX-6 2g"` |
| **12 mm Momentary Push Button with LED Ring** | 1 | Buy (Optional) | **APIELE / Ulincos / DaierTek 12 mm Stainless Steel Momentary Push Button (Flush Flat Head, 3V–6V LED Ring, IP65)**. Pinout: 4-pin or 5-pin (2 switch pins `NO`+`C` connect to motherboard `PWRBTN#` + `GND`; 2 LED pins `+`/`-` connect to 3.3V/5V + `GND`). *(Optional: You can skip this and wire nothing by setting "Boot on AC Attach" in BIOS and using a smart plug).* | `"12mm momentary push button switch led ring 3v 5v stainless flat"` or `"APIELE 12mm momentary push button 5V LED"` |
| **Silicone Hookup Wire** | ~30 cm | Have/Buy | 26–28 AWG flexible silicone wire for power switch & LED connections (if using physical switch) | `"28 AWG silicone wire"` |
| **Silicone Anti-Vibration Pads** | 4 | Have/Buy | 2.0 mm thick silicone or sorbothane pads under the 2.5" drive | `"silicone anti vibration sheet 2mm"` |
| **Stick-on Rubber Feet (12 mm)** | 4 | Have/Buy | Fits into the 4 underside floor recesses for standalone tabletop use | `"12mm self adhesive silicone rubber feet"` |

---

## 3. Fasteners & Threaded Inserts

| Part | Qty | Spec | Purpose |
| :--- | :--- | :--- | :--- |
| **Brass Heat-Set Inserts M2** | 10 (+4 spare) | M2 × 3.5 mm long × 3.2 mm OD | Mainboard (6), daughterboard (2), fan (2), SSD (1), WWAN adapter (1) |
| **Brass Heat-Set Inserts M3** | 4 (+2 spare) | M3 × 4–5 mm long × 4.5 mm OD | Enclosure lid corner retention pillars |
| **M2 Pan-Head Machine Screws** | 10 | M2 × 4–5 mm | Securing motherboard, daughterboard, SSD, and WWAN adapter (or reuse original HP M2 screws) |
| **M3 Button / Socket Head Screws** | 4 | M3 × 12 mm | Securing enclosure lid to base |
| **M3 Machine Screws (Drive)** | 4 | M3 × 5 mm | Securing 2.5" HDD to slotted side rails |
| **M4 Machine Screws + Washers (VESA)** | 4 | M4 × 14–18 mm | Mounting via the reinforced 8 mm gusseted VESA ears |
| **Mini Zip-Ties** | 6–8 | 2.5 × 100 mm | Securing internal USB cable and speaker/antenna leads to floor anchors |

---

## 4. 3D Printing Specifications

| Item | Specification |
| :--- | :--- |
| **Material** | **PETG** or **ASA/ABS** (Avoid standard PLA: ambient heat near the exhaust fin stack and TV back can soften PLA). |
| **Print Parameters** | Layer height: 0.20 mm · Perimeters/Walls: 4 (≥1.6 mm) · Infill: 25% Gyroid or Grid · Top/Bottom solid layers: 5. |
| **Enclosure Footprint** | External dimensions: **324 mm × 220 mm × 25.5 mm** (324 × 242 mm including reinforced VESA ears; set `include_vesa_ears = false` in SCAD for a flush ear-less tabletop version). |
| **Calibration Prints** | [`stl/test_plate_main.stl`](../stl/test_plate_main.stl) (~18 g) and [`stl/test_plate_left.stl`](../stl/test_plate_left.stl) (~12 g). Always print these first! |
