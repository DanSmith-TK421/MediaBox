# Build Guide

Work through the stages in order. Each stage ends with a **checkpoint**. Don't move on until it passes, because later stages depend on what you've confirmed earlier.

Related docs: [BOM.md](BOM.md) (parts & upgrades) · [MEASUREMENTS.md](MEASUREMENTS.md) (calibration log).

---

## Stage 0: Before taking anything apart

1. Boot Windows and note the BIOS version, RAM and SSD (for reference).
2. Enter BIOS (`F10`) **while the built-in screen still works** and set:
   - **Boot on AC attach / After power loss → On.** Lets a smart plug power the PC on automatically.
   - **Wake on USB → Enabled.** Lets your 2.4 GHz air-mouse remote wake the PC from sleep.
   - **Secure Boot → Disabled** (required if installing the Android TV x86 / Bliss OS dual-boot).
   - **Fan always on while on AC → Disabled** (keeps the box whisper-quiet at idle).
3. Connect HDMI to the TV and check that the **BIOS/boot screen appears on the TV**.
4. **Android TV live-USB test (decides whether to dual-boot):** Write a community Android TV x86 / Bliss OS image to a USB stick, boot it in live mode (nothing gets installed yet), connect to the TV over HDMI and check:
   - [ ] Wi-Fi and Ethernet work
   - [ ] HDMI **audio** works (not just picture)
   - [ ] TiviMate installs and runs; verify Premium activation and EPG loading
   - [ ] Live 1080p / 4K HEVC streams play smoothly for 15+ minutes
   - [ ] Your **2.4 GHz USB air-mouse remote** navigates smoothly
   - *Fallback*: Also test **Kodi + PVR IPTV Simple Client** in Windows with the same playlist.

✅ **Checkpoint 0:** BIOS saved, HDMI output works at boot, Android live-USB verified.

---

## Stage 1: Teardown, Thermal Refresh & Component Salvage

1. Unplug power. Remove the bottom cover, then **disconnect and remove the 51.3 Wh battery first**.
2. Photograph every connector before unplugging it.
3. **Remove the LTE / WWAN module (`21506W`):** Unclip its red/blue cellular antenna leads and unscrew the M2 screw. Set the LTE module aside for resale. This frees the **M.2 Key-B slot** on the front-right of the motherboard for your internal **M.2 Key-B to USB 3.0 (5V boost) adapter**.
4. **Keep the Display Assembly Intact for Resale:**
   - Unclip the two coaxial antenna leads from the Wi-Fi 6E card (`CE UK`), unplug the eDP display cable from the motherboard, and unbolt the left and right hinge brackets (`HSN-Q27C-4`).
   - Lift off the **entire top display assembly (lid + 14" LCD + bezel + webcam + hinges + factory antennas) in one untouched piece** so it can be sold as a complete OEM replacement assembly.
5. **Salvage the original stereo speakers:**
   - Unclip the left and right rectangular speaker modules along the front edge and keep their 4-pin plug connected to the motherboard.
6. **Refresh the CPU thermal paste:**
   - Loosen the captive heatsink screws in reverse-number order, lift the fan/heatsink assembly, clean off the factory paste with isopropyl alcohol, and apply **Honeywell PTM7950** or **Arctic MX-6** before re-securing the heatsink.
7. Remove the motherboard and left I/O daughterboard (`DAX85AP18C0`, keeping its flat ribbon cable attached). Keep the **palmrest / keyboard / trackpad / bottom cover** and **RH03XL battery** intact for resale.
8. **Bench test:** Snap your new **MHF4 internal Wi-Fi 6E antennas** onto the Wi-Fi card, place the board on a non-conductive surface with no battery and no LCD panel, plug in HDMI and 65W USB-C power, and verify it boots to the TV and detects your 2.5" 4 TB HDD via the **M.2 Key-B to USB 3.0 (5V boost) adapter**.

✅ **Checkpoint 1:** Screen assembly, battery, LTE module, and palmrest set aside intact for resale; fresh thermal paste applied; board boots on the TV and reads the 4 TB HDD via the WWAN USB 3.0 adapter.

---

## Stage 2: Calibration Test Prints

1. Print [`stl/test_plate_main.stl`](../stl/test_plate_main.stl) (~25 min) and [`stl/test_plate_left.stl`](../stl/test_plate_left.stl) (~15 min) in PETG.
2. Lay the mainboard over `test_plate_main` and the daughterboard + fan + SSD over `test_plate_left`.
3. Verify that an M2 screw passes cleanly through every standoff guide hole into the PCB holes.
4. If any hole needs a 1–2 mm tweak, measure the offset with calipers and update `main_board_holes` or `daughter_holes` in [`elitebook_645_g9_htpc.scad`](../elitebook_645_g9_htpc.scad).

✅ **Checkpoint 2:** Both test plates match the physical boards.

---

## Stage 3: Print Enclosure & Install Heat-Set Inserts

1. **Print Settings:** PETG or ASA, 0.20 mm layer height, **4 perimeters/walls**, 25% gyroid infill, 5 top/bottom solid shells.
2. Print [`stl/elitebook_645_g9_base.stl`](../stl/elitebook_645_g9_base.stl) upright and [`stl/elitebook_645_g9_lid.stl`](../stl/elitebook_645_g9_lid.stl) upside-down (already oriented in the STL).
3. Using a soldering iron at ~220–240 °C, press the **M2 brass heat-set inserts** into the board, daughterboard, fan, SSD, and WWAN standoffs, and the **M3 inserts** into the 4 corner lid pillars.

✅ **Checkpoint 3:** All brass inserts sit flush and square; lid lip seats cleanly into the base.

---

## Stage 4: Final Assembly

1. Mount the **12 mm momentary power button** in the front wall aperture and connect its two leads to the motherboard's power switch header/pads.
2. Secure the **mainboard**, **left daughterboard**, and **blower fan** onto their M2 standoffs.
3. Plug the **M.2 Key-B to USB 3.0 (5V boost) adapter** into the front-right WWAN slot and secure with an M2 screw.
4. Snap the **original left and right stereo speakers** into their printed front-corner cradles (`spk_left_box` and `spk_right_box`), and stick the two **new adhesive MHF4 internal Wi-Fi 6E / Bluetooth antennas** along the inside of the plastic front wall (away from metal shielding).
5. Place the **2.5" 15 mm 4 TB HDD** onto 2 mm silicone pads in the front-left drive bay (connector facing right toward the center bay) and secure with 4× M3 screws through the slotted side rails.
6. Plug the **SATA-to-USB 3.0 bridge** onto the right end of the 4 TB HDD and route its short USB 3.0 cable across the center zip-tie anchors **directly into the internal WWAN-to-USB 3.0 adapter** for maximum unshared 5 Gbps UASP bandwidth. Plug your **2.4 GHz air-mouse receiver** into one of the exterior USB-A ports.
7. Secure all cables to the floor anchors with mini zip-ties so nothing can touch the blower fan intake.

✅ **Checkpoint 4:** 100% internal wiring with zero external cable loops; RJ-45 and all USB/HDMI ports align with the side wall cutouts.

---

## Stage 5: Thermal Soak Test & TV Mounting / Standalone Placement

1. Fit the lid with 4× M3×12 mm screws.
2. Play a 4K HEVC stream or run a 45-minute soak test while checking temperatures in HWiNFO / CrystalDiskInfo (target CPU < 80 °C under load, HDD < 50 °C).
3. **Mounting / Placement:**
   - **Standalone Tabletop Mode:** Stick four 12 mm silicone rubber feet into the circular recesses on the underside of the base and place under the TV.
   - **VESA TV Mount Mode:** Bolt to your TV's VESA mount using M4 screws and washers through the 4 reinforced 8 mm gusseted VESA ears.
