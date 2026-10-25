# Build Guide

Work through the stages in order. Each stage ends with a **checkpoint**. Don't move on until it passes, because later stages depend on what you've confirmed earlier.

Related docs: [BOM.md](BOM.md) (parts) · [MEASUREMENTS.md](MEASUREMENTS.md) (assumptions to verify).

---

## Stage 0: Before taking anything apart

1. Boot Windows and note the BIOS version, RAM and SSD (for reference).
2. Enter BIOS (`F10`) **while the built-in screen still works** and set:
   - **Boot on AC attach / After power loss → On.** Lets a smart plug power the PC on.
   - **Wake on USB** from sleep, if offered. Lets the remote wake it.
   - **Secure Boot → Disabled** (only needed for the Linux/Android dual-boot).
   - **Fan always on while on AC → Disabled.**
   - Exact menu names vary. See [MEASUREMENTS.md §4](MEASUREMENTS.md).
3. Connect HDMI to the TV and check the **BIOS/boot screen appears on the TV**.
4. Look at the power adapter and charging port and **answer Q1** (USB-C or barrel).
5. **Android live-USB test (decides whether to dual-boot).** Write a community Android TV x86 / Bliss OS image to a USB stick, boot it in live mode (nothing gets installed), connect to the TV over HDMI and check:
   - [ ] Wi-Fi and Ethernet work
   - [ ] HDMI **audio** works (not just picture)
   - [ ] TiviMate installs and runs. Log in, check premium activation and the EPG
   - [ ] A live channel plays smoothly at 1080p, including any 4K/HEVC channels you use, for 15+ minutes
   - [ ] Your remote / air-mouse navigates properly
   - [ ] Sleep/wake behaves (or at least shutdown does)
   - Also try **Kodi + PVR IPTV Simple Client** on Windows with the same playlist as a fallback.

✅ **Checkpoint 0:** BIOS saved, HDMI output works at boot, power type known, Android test passed (→ dual-boot) or failed (→ Windows + Kodi, or keep the existing Google TV device for IPTV).

---

## Stage 1: Teardown & bench test

1. Unplug power. Remove the bottom cover, then **disconnect the battery first**.
2. Photograph every connector before unplugging it.
3. Remove, in this order: battery → display cable → keyboard/touchpad ribbons → speakers → daughterboard ribbon → board screws → board (with fan/heatsink still attached).
4. Keep the RTC battery connected. Keep Wi-Fi antenna leads if you can (or note the connector type for replacements).
5. **Bench test:** board on a non-conductive surface, no battery, no panel, HDMI to the TV, adapter plugged in.
   - Does it power on with AC attach alone? (**Q6**)
   - If it needs a button press, find the power-button pins (**Q5**): probe the keyboard ribbon with a multimeter while pressing the laptop's power key, before cutting anything.

✅ **Checkpoint 1:** Board boots to Windows on the TV with no battery or panel. You know how to trigger power-on.

---

## Stage 2: Measure (fills in the 🔴 rows)

1. Scan the board top-side down at **300 DPI** with a steel ruler in frame. Repeat with the daughterboard.
2. Answer **Q2, Q3, Q4** from the scan and the board itself.
3. Use calipers for: hole positions, port centre positions and heights, fan centre and height, fin stack, tallest components.
4. Record everything in [MEASUREMENTS.md](MEASUREMENTS.md) and send it over so the CAD can be updated.

✅ **Checkpoint 2:** All 🔴 rows have measured values, and the CAD parameters are updated and committed.

---

## Stage 3: Test prints

1. Print the **test plate** (`render_part = "test_plate"`, 1.2 mm, quick print).
2. Lay it over the board: every hole should line up with a mounting hole. A 2.5 mm drill bit or screw should pass straight through into the PCB hole.
3. Adjust `board_standoffs` and reprint until it matches.
4. (Optional) Print a 20 mm-tall strip of each wall to check port cutouts against real plugs.

✅ **Checkpoint 3:** Test plate matches the board. Port cutouts fit your actual cables.

---

## Stage 4: Print the enclosure

1. Settings: PETG, 0.20 mm layers, 4 walls, 25 % gyroid infill, base printed upright, **lid printed upside down** (already flipped in the STL).
2. Print base, lid and drive shelf.
3. Fit the heat-set inserts: M2.5 into the board standoffs, M3 into the lid corners and drive pillars. Press in slowly with the iron and let them cool before loading.

✅ **Checkpoint 4:** Inserts are flush and square. Lid fits without forcing.

---

## Stage 5: Assembly

1. Fit the power button through the front wall and tighten its nut. Solder the two wires (heat-shrink each joint).
2. Mount the board on its standoffs. **Don't overtighten** (M2.5 into brass, just snug).
3. Mount the daughterboard and reconnect its ribbon.
4. Reconnect: fan, RTC battery (into its clip), Wi-Fi antennas, power button lead.
5. Mount the drive to the shelf (M3 screws + anti-vibration grommets), plug in the SATA-USB adapter, bolt the shelf onto its pillars, and route the USB cable out through the notch into the left USB-A port.
6. Tie down every loose wire with the floor anchors. **Nothing may reach the fan blades.**
7. **Lid off, first power-on:** check the fan spins, it boots, and the drive is detected.

✅ **Checkpoint 5:** Boots in the enclosure, fan clear, drive visible in Windows.

---

## Stage 6: Thermal soak test

1. Fit the lid. Play 4K video or run a CPU stress test for 30–60 minutes.
2. Watch CPU temperature (e.g. HWiNFO) and drive temperature (CrystalDiskInfo).
   - CPU: should stay below throttling (it should behave about as well as it did in the laptop).
   - HDD: aim for **< 50 °C**.
3. If temperatures run high, enlarge the vents in the CAD (the grille sizes are parameters).

✅ **Checkpoint 6:** Stable temperatures after an hour.

---

## Stage 7: Mount & software

1. Mount to the TV's VESA holes with M4 screws of the right length.
2. Set up the software (Windows HTPC first. The Android/Google TV dual-boot is optional and experimental; see README Phase 2).
3. Set the HDD to spin down when idle, to cut noise and wear.

✅ **Done.** Commit any CAD changes and note them in the MEASUREMENTS change log.
