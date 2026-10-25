# Bill of Materials

Status key: **Have** = already owned · **Buy** = needs sourcing · **Decide** = depends on user preference.

---

## 1. Core Hardware

| Part | Qty | Status | Spec / notes |
| :--- | :--- | :--- | :--- |
| **HP EliteBook 645 G9** | 1 | Have | System board, blower fan, heatsink, DDR4 SODIMMs, M.2 NVMe SSD, Wi-Fi 6E module |
| **Power Adapter** | 1 | Have | USB-C 65W Power Delivery (HP original or quality USB-PD brick) |
| **2.5" 4 TB HDD (15 mm)** | 1 | Have | Primary media storage (SFF-8201 SATA) |
| **2.5" SATA SSD (7 mm)** | 1 | Have | Spare / alternate drive (fits the same floor bay with 8 mm spacer if swapped) |
| **CR2032 RTC Battery** | 1 | Have | Motherboard coin cell / harness |

---

## 2. Electronics & Cabling

| Part | Qty | Status | Spec / notes | Search terms |
| :--- | :--- | :--- | :--- | :--- |
| **SATA-to-USB 3.0 Bridge** | 1 | Buy | Compact plug-on board with UASP (ASMedia ASM1153E or JMicron JMS578). Low clearance past drive connector (≤15 mm). | "SATA to USB 3.0 adapter board UASP 2.5" |
| **Short USB-A Cable** | 1 | Buy | 15–20 cm USB 3.0 cable (preferably with right-angle connector) to loop from front-left drive bay out to left daughterboard USB-A port | "USB 3.0 right angle cable 20cm" |
| **12 mm Momentary Push Button** | 1 | Buy | Normally-open momentary metal push button, M12 thread, flush head. Optional LED ring (5V/3.3V). | "12mm momentary push button switch metal flat" |
| **Silicone Hookup Wire** | ~30 cm | Have/Buy | 26–28 AWG flexible silicone wire for power switch solder connections | "28 AWG silicone wire" |
| **Silicone Anti-Vibration Pads** | 4 | Have/Buy | 2.0 mm thick silicone or sorbothane pads under the 2.5" drive | "silicone anti vibration sheet 2mm" |
| **Wi-Fi Antennas (Optional)** | 2 | Decide | Flexible adhesive PCB antennas if laptop lid antennas cannot be cleanly extracted. Connector: IPEX MHF4. | "MHF4 adhesive PCB antenna wifi 6E" |

---

## 3. Fasteners & Threaded Inserts

| Part | Qty | Spec | Purpose |
| :--- | :--- | :--- | :--- |
| **Brass Heat-Set Inserts M2** | 10 (+4 spare) | M2 × 3.5 mm long × 3.2 mm OD | Mainboard (6), daughterboard (2), fan (2) |
| **Brass Heat-Set Inserts M3** | 4 (+2 spare) | M3 × 4–5 mm long × 4.5 mm OD | Enclosure lid corner retention pillars |
| **M2 Pan-Head Machine Screws** | 10 | M2 × 4–5 mm | Securing motherboard and daughterboard to standoffs |
| **M3 Button / Socket Head Screws** | 4 | M3 × 12 mm | Securing enclosure lid to base |
| **M3 Machine Screws (Drive)** | 4 | M3 × 5 mm | Securing 2.5" HDD to slotted side rails |
| **M4 Machine Screws (VESA)** | 4 | M4 × 12–16 mm (match TV depth) | Mounting enclosure to TV VESA pattern (100×100) |
| **Mini Zip-Ties** | 6–8 | 2.5 × 100 mm | Securing internal wiring to floor anchors |

---

## 4. 3D Printing Specifications

| Item | Specification |
| :--- | :--- |
| **Material** | **PETG** or **ASA/ABS** (Avoid standard PLA: ambient heat near the exhaust fin stack and TV back can soften PLA). |
| **Print Parameters** | Layer height: 0.20 mm · Perimeters/Walls: 4 (≥1.6 mm) · Infill: 25% Gyroid or Grid · Top/Bottom solid layers: 5. |
| **Enclosure Footprint** | External dimensions: **324 mm × 220 mm × 26 mm** (324 × 240 mm including VESA tabs). |
| **Build Volume Check** | Fits directly on 300×300 mm or 350×350 mm print beds (Voron 2.4/Trident 300/350, K1 Max, Neptune 4 Plus/Max, Artillery Sidewinder, CR-10). For standard 256×256 mm beds (Bambu X1/P1, Prusa MK4), a 2-piece split variant with alignment dovetails can be generated. |
| **Calibration Prints** | [`stl/test_plate_main.stl`](../stl/test_plate_main.stl) (~18 g) and [`stl/test_plate_left.stl`](../stl/test_plate_left.stl) (~12 g). Always print these first! |
