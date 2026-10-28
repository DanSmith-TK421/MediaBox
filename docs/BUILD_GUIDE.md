# Build & Assembly Guide (Print-to-Order Workflow)

This guide takes you step-by-step from donor laptop preparation to ordering 3D-printed parts, recovering costs via parts resale, and assembling your headless **"DANDROID TV"** HTPC. Because you are ordering the enclosure from an online 3D printing bureau (e.g. JLCPCB, Craftcloud), this guide prioritizes **pre-order validation using 2D paper templates** to guarantee a first-time perfect fit without wasting money.

Related docs:
- **[BOM.md](BOM.md)** — Complete purchasing parts list with search terms and hardware specs.
- **[DIMENSIONED_DRAWINGS.md](DIMENSIONED_DRAWINGS.md)** — Coordinate tables, port dimensions, and hole centerlines.
- **[1_TO_1_PRINTABLE_ALIGNMENT_TEMPLATE.svg](1_TO_1_PRINTABLE_ALIGNMENT_TEMPLATE.svg)** — 1:1 scale printable 2D paper alignment template.

---

## Stage 0: Pre-Flight Verification & BIOS Setup (Before Disassembly)

Perform these steps **while the donor laptop's screen and keyboard are still intact and before taking out a single screw**:

### 1. Verify BIOS Access & Security Locks
If the donor laptop's original history is uncertain (e.g., enterprise decommission), confirm it is not locked:
- **BIOS Administrator Password**: Press `F10` on cold boot. Ensure you can enter setup and edit settings without being challenged for an admin password.
- **Absolute / Computrace Persistence**: In the BIOS Security tab, check the Absolute Persistence status. Ensure it is either inactive, disabled, or not enrolled.
- **BitLocker / Drive Encryption**: In Windows, check if BitLocker drive encryption is enabled. Suspend or turn off BitLocker, or ensure you have backed up the recovery key before changing boot modes or swapping enclosures.

### 2. Generate Battery Health Report (For Maximum Resale Value)
Before disconnecting the battery, document its health for your eBay listing:
1. Open Windows Command Prompt or PowerShell as Administrator.
2. Run:
   ```cmd
   powercfg /batteryreport
   ```
3. Open the output HTML file (`battery-report.html`), take a clear screenshot of the **Design Capacity**, **Full Charge Capacity**, and **Cycle Count**. Including this in your battery listing allows you to sell the OEM battery quickly for **£20–£35**.

### 3. Configure BIOS for Headless Operation
Inside BIOS (`F10`):
- **Boot on AC Attach / After Power Loss → Enabled:** ⭐ **Key Feature:** Allows the PC to automatically power on whenever mains AC power is applied. (Enables controlling your TV PC via a smart plug or TV master-slave power strip, eliminating the need to wire a physical chassis power button!).
- **Wake on USB → Enabled:** Allows your 2.4 GHz air-mouse remote to wake the PC from sleep.
- **Secure Boot → Disabled:** Required if setting up the dual-boot Android TV x86 / Bliss OS environment.
- **Fan Always On on AC → Disabled:** Keeps the blower fan whisper-quiet or completely off during idle/light media streaming.

### 4. Test External Display & Bazzite HTPC OS USB
- **HDMI Video & Audio**: Connect an HDMI cable from the laptop to your TV. Ensure 4K picture and multi-channel audio pass cleanly to the TV.
- **Bazzite HTPC OS USB Test**: Flash **Bazzite** (AMD HTPC / Deck Edition from [bazzite.gg](https://bazzite.gg)) to a USB drive using BalenaEtcher or Rufus. Boot into the live environment on your TV to verify Steam Gamepad UI, audio over HDMI, and Wi-Fi streaming. Bazzite gives you an instant-on console experience with seamless controller support and working suspend/resume.

✅ **Checkpoint 0:** BIOS unlocked and configured; battery report saved; HDMI video/audio verified on the TV.

---

## Stage 1: Pre-Order Hardware Fitment Check (Using Paper Template)

Before submitting the CAD models to a print service, validate the physical hardware against our calibrated layout using a regular home or office 2D paper printer.

1. **Print the 2D Template:**
   - A4 printer: print [`ALIGNMENT_TEMPLATE_A4_TILED.pdf`](ALIGNMENT_TEMPLATE_A4_TILED.pdf) (4 sheets + check sheet). Trim along the magenta *CUT* edges and tape the sheets together so the magenta targets line up.
   - A3 printer: print [`ALIGNMENT_TEMPLATE_A3.pdf`](ALIGNMENT_TEMPLATE_A3.pdf).
   - Always print at **100% scale ("Actual size" — do NOT select "Fit to page")**.
2. **Verify Scale:**
   - Measure the **100 mm calibration bar** (A3) or the **50 mm check bar** on each A4 sheet with a ruler.
3. **Dry-Fit Donor Components:**
   - The template matches the teardown photo view: hinge edge at the bottom, RJ-45 on the left. Lay the boards components-up.
   - Lay the bare motherboard over the **red crosshairs (`MB-1` through `MB-6`)**. Check that the PCB mounting holes line up with the printed crosshairs, and record any offsets on the check sheet.
   - Lay the left daughterboard (`X85A-IO/B`) over the **blue crosshairs (`DB-1` and `DB-2`)**.
   - Lay the blower fan over the **green crosshairs (`FAN-1` through `FAN-3`)**.
   - Check the right wall port openings (DC-in, USB-A, USB-C, HDMI) against the motherboard connectors.

✅ **Checkpoint 1:** Hardware matches the 1:1 paper template. You can now order your 3D print with 100% confidence.

---

## Stage 2: Ordering the 3D-Printed Enclosure

Upload the two enclosure STLs to an online print-on-demand service:

### 1. Files to Upload
- Base Shell: [`stl/elitebook_645_g9_base.stl`](../stl/elitebook_645_g9_base.stl) (~817 KB)
- Top Lid: [`stl/elitebook_645_g9_lid.stl`](../stl/elitebook_645_g9_lid.stl) (~517 KB)

### 2. Recommended Print-to-Order Services
- **[JLCPCB 3D Printing](https://jlcpcb.com/3d-printing):** Typically the lowest cost (~£15–£25 total for both parts), fast turnaround, industrial SLS/MJF equipment.
- **[Craftcloud3D](https://craftcloud3d.com):** Price comparison engine that searches dozens of UK and European 3D print bureaus for the best local price and lead time.
- **Treatstock** or **PCBWay 3D**.

### 3. Material & Process Recommendations
| Process / Material | Recommendation | Why / Notes |
| :--- | :--- | :--- |
| **SLS / MJF Nylon (PA12)** | ⭐ **Top Pick (Best Quality)** | Professional matte black finish, isotropic strength, heat-deflection up to 95–100 °C (won't warp behind TV or near exhaust), precise tolerances. |
| **FDM PETG** | ⭐ **Top Pick (Budget Friendly)** | Sturdy, good heat resistance (~75 °C). If using an FDM service, specify: **4 perimeters/walls, 25% gyroid or grid infill, 0.20 mm layer height**. |
| **FDM ASA / ABS** | Great Alternative | UV and heat resistant (~95 °C), clean matte look. |
| **Standard PLA** | ❌ **Do NOT use** | PLA begins softening at 50–55 °C and will warp under laptop exhaust temperatures behind a warm TV. |

✅ **Checkpoint 2:** 3D print order submitted in Black Nylon PA12 or PETG.

---

## Stage 3: Ordering Electronics, Fasteners & Upgrades

While the enclosure is being printed, order the auxiliary hardware specified in **[BOM.md](BOM.md)**:

- [ ] **SATA-to-USB 3.0 Bridge Cable (UASP):** Short 15–20 cm cable (ASMedia ASM1153E or JMS578 chipset) connecting the 4 TB HDD to the USB adapter.
- [ ] **12 mm Momentary Push Button with LED Ring (Optional):** Stainless steel flat head button. *(Can be skipped if using the "Boot on AC Attach" smart-plug strategy).*
- [ ] **Pair of MHF4 Internal Wi-Fi 6E Antennas:** Self-adhesive PCB/foil antennas with micro-coax MHF4 leads (allows keeping original laptop screen intact for resale).
- [ ] **Brass Heat-Set Threaded Inserts:**
  - 10× M2 × 3.5 mm (mainboard, daughterboard, fan, SSD)
  - 4× M3 × 4–5 mm (lid corner retention pillars)
- [ ] **Machine Screws:**
  - 10× M2 × 4 mm pan-head screws (for mounting boards)
  - 4× M3 × 5 mm screws (for securing HDD through side rails)
  - 4× M3 × 12 mm countersunk/button screws (for securing top lid)
- [ ] **Thermal Paste / Pad:** Honeywell PTM7950 phase-change pad or Arctic MX-6 paste.
- [ ] **Vibration & Standalone Pads:**
  - 4× 2.0 mm thick silicone anti-vibration pads (for HDD base)
  - 4× 12 mm stick-on silicone rubber feet (for underside recesses)
- [ ] **Air-Mouse Remote:** G20S Pro or similar 2.4 GHz USB RF remote with sofa D-pad and gyro.

✅ **Checkpoint 3:** All BOM upgrade parts and fasteners ordered.

---

## Stage 4: Donor Teardown & Part-Out Resale Strategy

Disassemble the HP EliteBook 645 G9 donor laptop with care. Parting out the cosmetic and peripheral sub-assemblies can recover **£80–£110**, rendering the entire mod cost-neutral:

1. **Disconnect the Battery First:**
   - Remove the bottom chassis cover (`HSN-Q27C`).
   - Unplug the battery cable from the motherboard before touching any other component.
   - Remove the battery screws, lift out the **RH03XL 51.3 Wh battery**, and set it aside for resale (~£20–£35 value on eBay; ship with UN 3480 lithium-ion label).
2. **Remove the LTE / WWAN Module (`21506W`):**
   - Unclip the cellular antenna leads, remove the M2 retaining screw, and slide the card out for resale (~£10–£20).
3. **Preserve the Complete Top Screen Assembly (~£45–£75 value):**
   - Unclip the two Wi-Fi antenna leads from the M.2 2230 Wi-Fi 6E card.
   - Unplug the eDP display ribbon cable from the motherboard.
   - Remove the left and right hinge mounting screws.
   - **Lift off the entire 14" display assembly (LCD, lid, bezel, webcam, hinges) in one piece.**
   - **Do NOT open or peel the plastic screen bezel.** Repair shops pay a premium for complete drop-in assemblies because replacing bare LCD panels is prone to bezel breakage. It is also dramatically easier and safer to ship inside its original clamshell.
4. **Preserve Palmrest + Keyboard Assembly (~£20–£35 value):**
   - The EliteBook keyboard is factory heat-staked/riveted into the aluminum palmrest. Technicians replace the whole upper shell for drink spills; keep this assembly clean and scratch-free.
5. **Salvage Original Speakers & DC Power Jack:**
   - Unclip the left and right rectangular speaker modules from the front edge and unplug them. v4 doesn't use them (audio goes out over HDMI), so sell them or keep them as spares.
   - Unscrew the rear-right corner bracket and extract the **HP 4.5 mm blue-tip DC-in barrel jack harness**.
6. **Thermal Interface Refresh:**
   - Loosen the heatsink captive screws in reverse-number order (4→3→2→1).
   - Clean the factory thermal paste off the AMD Ryzen APU and copper cold plate using 99% isopropyl alcohol.
   - Apply **Honeywell PTM7950** (recommended for maintenance-free longevity) or Arctic MX-6. Re-tighten the heatsink screws evenly.
7. **Remove Motherboard & Daughterboard:**
   - Lift out the mainboard and left I/O daughterboard (`DAX85AP18C0`), keeping the flat FFC ribbon cable connected between them.

✅ **Checkpoint 4:** Donor parts salvaged; screen, battery, and palmrest safely packed for resale; APU thermal paste refreshed.

---

## Stage 5: Enclosure Preparation (Installing Heat-Set Inserts)

When your 3D-printed parts arrive:

1. **Clean Any Residual Powder / Brim:**
   - Inspect the port cutouts on the right and left walls. Ensure openings are clean and free of support material or loose nylon powder.
2. **Install M2 Brass Inserts:**
   - Set a soldering iron to **220–240 °C** (for PETG) or **260–280 °C** (for Nylon).
   - Place an M2 insert over each printed standoff (6 on mainboard, 2 on daughterboard, 3 on fan, 1 on SSD).
   - Gently press with the iron tip until the insert sits flush with the top of the standoff. Allow plastic to cool completely before screwing into them.
3. **Install M3 Brass Inserts:**
   - Press 4× M3 inserts into the 4 corner lid mounting pillars in the base.

✅ **Checkpoint 5:** All 14 threaded brass inserts installed flush and perpendicular.

---

## Stage 6: Final Internal Assembly & Cable Management

1. **Install DC-in Barrel Jack:**
   - Seat the salvaged HP 4.5 mm DC barrel jack into the printed **`dc_jack_cradle`** on the right wall ($Y = 22.0\text{ mm}$).
   - Verify that the rear of the jack rests flush against the solid 3D-printed backing wall.
   - Route the red/black power leads through the cradle's front wire slot and plug into the motherboard DC header.
2. **Install Mainboard, Daughterboard & Fan:**
   - Lower the motherboards onto their M2 standoffs.
   - Fasten with M2 × 4 mm screws (do not over-torque; finger-tight plus 1/4 turn).
3. **Install Internal Storage & Drive Connection:**
   - Turn the lid upside down. Set the **15 mm 4 TB HDD** label-side down between the two lid rails, SATA end towards the lid's right-hand edge (the port side), and fasten through the slotted rails with 4× M3 × 5 mm screws.
   - Plug the SATA-to-USB 3.0 cable into the drive. The cable is connected after the lid goes on (Stage 7).
4. **Install Antennas & Power Control:**
   - The original speakers are not used in v4 (audio goes out over HDMI).
   - Peel and stick the two **MHF4 Wi-Fi 6E antennas** along the inside face of the front wall (plastic transmits RF freely). Snap the micro-coaxial leads onto the Wi-Fi card.
   - *Power Switch & LED Status*: Mount the 12 mm stainless momentary push button into the front-left wall aperture ($X = 52.0\text{ mm}$, $Z = 8.5\text{ mm}$ above floor). The 54 mm cavity behind this location easily houses the switch body and harness. Wire switch pins (`NO` + `C`) to motherboard `PWRBTN#` + `GND`. Wire LED pins (`+` / `-`) to a switched 5V USB rail (VBUS + `GND`). In Bazzite HTPC OS, a short press smoothly suspends/resumes the system, while a long press (4 sec) forces power-down. The LED ring illuminates when Bazzite is running and turns off in standby sleep.
   - *Alternative Automation (Smart Plug / Headless)*: In BIOS, "Boot on AC Attach" can also remain enabled so attaching mains power auto-boots the console.
5. **Secure Wiring:**
   - Secure all cables using mini zip-ties through the printed floor anchors, ensuring no loose leads can touch the fan blades.

✅ **Checkpoint 6:** Complete hardware installed; all wiring internal; side ports aligned with chassis cutouts.

---

## Stage 7: Lid Installation & Deployment

1. **Attach the Lid:**
   - Lower the top lid (with the drive hanging from it) onto the base shell. Ensure the internal fan shroud lip seals cleanly over the blower fan.
   - Lay the drive's USB cable into the open-top slot in the right wall (between the DC jack and the rear USB-A port), then plug its 90° USB-A plug into the rear USB-A port. To open the box later, unplug it first and lift the lid straight up.
   - Secure the lid using 4× M3 × 12 mm screws in the corner countersinks.
2. **Tabletop Setup (Standalone Media Console):**
   - Press four 12 mm self-adhesive silicone rubber feet into the pre-modeled circular recesses on the underside of the base.
   - Place the unit on your TV stand or AV cabinet shelf.
3. **TV Mounting (VESA 100×100 mm Keyhole Mount):**
   - Thread four standard M4 VESA screws into the 100×100 mm holes on the back of your TV, leaving the heads protruding approximately 2.5 mm (the 2.0 mm floor plus 0.5 mm of play).
   - Lift the DANDROID TV enclosure, align the 4 large entry keyholes over the screw heads, and slide the unit down 8 mm to lock securely in place.
4. **Power & Peripheral Hookup:**
   - Connect HDMI to your TV.
   - Plug in either your original HP 4.5 mm blue-tip AC adapter or a 65W+ USB-C PD charger.
   - Plug the 2.4 GHz USB dongle for your air-mouse remote into any available USB-A port.
   - Power on the unit and enjoy your ultra-slim TV PC!

✅ **Checkpoint 7:** System running cool and whisper-quiet on or behind your TV.
