# IEEE-Standard Engineering & Manufacturing Report
## FREKDAL: Low-Cost Dual-Band (146 / 435 MHz) Corrugated Slow-Wave Cross-PCB Yagi-Uda Antenna with Integrated 10 W+ Diplexer

**Document Type:** Engineering Design & Manufacturing Release Specification  
**Applicable Standards:** IEEE Std 145-2013 (Antenna Terms), IEEE Std 149-2021 (Antenna Measurements), IPC-2221B / IPC-6012E Class 2 (Rigid PCB Design & Fabrication), RS-274X (Extended Gerber), Excellon Format 2 (NC Drill)  
**Branding / Silkscreen Policy:** `FREKDAL` exclusively (zero revision/version strings on silkscreen or copper)

---

## Abstract

This report documents the electromagnetic design, full-wave verification, and production-ready PCB manufacturing package for the **FREKDAL** handheld dual-band (146 MHz / 435 MHz) Yagi-Uda antenna. To overcome the prohibitive cost (\$150–\$230) and mechanical bulk of commercial dual-band amateur radio and LEO satellite handheld Yagi antennas, the FREKDAL architecture combines three physics-driven innovations on standard low-cost 1.6 mm FR-4 printed circuit boards: (1) **corrugated slow-wave (periodic comb-loaded) 146 MHz copper elements** that reduce physical wingspan by ~23% (from ~96.5 cm to 74.2 cm driven element) while preserving **92.54% radiation efficiency**; (2) a **90° orthogonal slot-and-tab Cross-PCB topology** that achieves **−77.9 dB / −74.4 dB inter-port isolation** and high mechanical bending stiffness; and (3) an **integrated 10 W+ 4-component Butterworth diplexer** ($f_c = 252\text{ MHz}$) feeding a single 50 Ω edge-launch SMA port. Full-wave time-domain simulations in CST Studio Suite 2025 using strictly realistic lossy materials (`FR4_lossy` and `Copper_annealed`, **zero PEC**) confirm $S_{11} = -20.31\text{ dB}$ (VSWR = 1.21) with **8.33 dBi directivity / 7.87 dBi realized gain** in the 146 MHz band, and $S_{22} = -26.37\text{ dB}$ (VSWR = 1.10, 18.0 MHz −10 dB bandwidth) with **6.34 dBi directivity / 5.88 dBi realized gain** in the 435 MHz band, at a projected 100-unit production BOM of **\$5.78 per antenna**.

---

## 1. System Architecture & Physical Dimensions

| Physical Parameter | Specification | Notes |
| :--- | :---: | :--- |
| **Assembled Overall Length (Boom)** | **99.5 cm** | Modular 3-section `+` cross-section FR-4 boom |
| **Disassembled / Packed Length** | **35.0 cm** | Fits inside a standard backpack |
| **Horizontal Wingspan (146 MHz)** | **79.4 cm** max | Reflector 79.4 cm, Driven 74.2 cm, Director 70.0 cm |
| **Vertical Height (435 MHz)** | **28.5 cm** max | Reflector 28.5 cm, Driven 26.3 cm, Directors 24.2–22.4 cm |
| **PCB Substrate** | **1.6 mm FR-4** | $\varepsilon_r = 4.3$, $\tan\delta = 0.025$ @ 435 MHz, Tg130–140 |
| **Conductor** | **35 µm (1 oz) Cu** | Annealed copper ($\sigma = 5.8\times 10^7\text{ S/m}$), Lead-Free HASL |
| **Estimated Total Mass** | **~320 g** | Handheld single-operator LEO satellite tracking |
| **RF Interface** | **Single 50 Ω SMA** | 1.6 mm PCB Edge-Launch Female + zip-tie strain relief |
| **Continuous Power Rating** | **≥ 10 W CW/FM** | Verified for 3:1 VSWR worst-case ($V_{\text{peak}} \approx 82\text{ V}$) |

---

## 2. Full-Wave Electromagnetic Verification (CST Studio Suite 2025)

All simulations were executed in CST Studio Suite 2025 (Time-Domain HF Solver, `expanded open` boundaries on all six faces, `0.12–0.48 GHz`) strictly **without Perfect Electric Conductor (PEC)** approximations. Source project: `PCB_Corrugated_SlowWave_CrossYagi_V2_FIXED.cst`.

| Metric (IEEE Std 145-2013) | Port 1 — 146 MHz Band (Corrugated Slow-Wave) | Port 2 — 435 MHz Band (90° Orthogonal OWA) |
| :--- | :---: | :---: |
| **Minimum Return Loss ($S_{11} / S_{22}$)** | **−20.31 dB** (VSWR = 1.21) @ 145.20 MHz | **−26.37 dB** (VSWR = 1.10) @ 440.04 MHz |
| **Center-Band Return Loss** | **−15.35 dB** (VSWR = 1.41) @ 146.00 MHz | **−12.60 dB** (VSWR = 1.61) @ 435.00 MHz |
| **−10 dB Impedance Bandwidth** | **5.5 MHz** (142.1 – 147.6 MHz) | **18.0 MHz** (433.0 – 451.0 MHz) |
| **Directivity** | **8.33 dBi** | **6.34 dBi** |
| **IEEE Gain** | **8.00 dBi** | **6.13 dBi** |
| **Realized Gain** | **7.87 dBi** | **5.88 dBi** |
| **Radiation Efficiency ($\eta_{\text{rad}}$)** | **92.54%** (−0.34 dB) | **95.26%** (−0.21 dB) |
| **Total Efficiency ($\eta_{\text{tot}}$)** | **89.84%** (−0.47 dB) | **89.91%** (−0.46 dB) |
| **Inter-Port Isolation ($S_{21}$)** | **−77.9 dB** @ 146.0 MHz | **−74.4 dB** @ 435.0 MHz |

### 2.1 Corrugated Slow-Wave Unit-Cell Parameters (146 MHz)
- **Central Spine Width (`w_spine`):** `6.0 mm`
- **Periodic Tooth Depth (`h_tooth`):** `18.0 mm` per side (total copper width `42.0 mm` on `46.0 mm` FR-4 strip)
- **Tooth Width / Slot Gap (`w_tooth` / `g_slot`):** `6.0 mm / 6.0 mm` (period `p_tooth = 12.0 mm`)
- **Printed Hairpin (Beta) Match:** `L_hp2m = 62.0 mm` (146 MHz), `L_hp70 = 29.5 mm` (435 MHz)

---

## 3. Gerber & PCB Manufacturing Specification (RS-274X / IPC-6012E Class 2)

The complete fabrication package is archived in `FREKDAL_Gerber_Package.zip` (14 files across two standard low-cost panels):

| Panel | Dimensions | Contents | Files Included |
| :--- | :---: | :--- | :--- |
| **Panel A** | `410 × 300 mm` | 6× 146 MHz Corrugated Slow-Wave half-elements (`R_2m L/R`, `DE_2m L/R`, `D1_2m L/R`) with M3 joint holes & solder fillet pads | `.gtl`, `.gbl`, `.gts`, `.gbs`, `.gto`, `.gko`, `.drl` |
| **Panel B** | `360 × 280 mm` | 6× 435 MHz full-length OWA elements (`R_70cm`, `DE_70cm` + 29.5 mm Hairpin, `D1–D4_70cm`) + 4× 340 mm modular boom strips (including SMA, 10 W+ Diplexer, zip-tie slots, and 1.75 mm dog-bone interlock slot) | `.gtl`, `.gbl`, `.gts`, `.gbs`, `.gto`, `.gko`, `.drl` |

### 3.1 Fabrication Notes for PCB Vendor (JLCPCB / PCBWay)
- **Layers:** 2-Layer Rigid PCB (`FR-4`, Tg130–140, `1.6 mm ± 10%`)
- **Copper Weight:** `1 oz (35 µm)` outer layers
- **Surface Finish:** Lead-Free HASL
- **Solder Mask / Silkscreen:** Green mask / White legend (`FREKDAL` only; **do not add vendor order numbers over RF traces**)
- **Slot & Relief Tolerances:** Interlocking slot width `1.75 mm` with `Ø1.80 mm` dog-bone corner relief for standard `Ø1.6 mm` routing bit.

---

## 4. Integrated 10 W+ Diplexer & Production Bill of Materials (BOM)

**Diplexer Topology:** 2nd-Order Singly-Terminated Butterworth ($f_c = 252\text{ MHz}$, $Z_0 = 50\ \Omega$, insertion loss $< 0.25\text{ dB}$).

| Ref / Item | Value / Description | Recommended Part (10 W+ RF Rated) | Package / Rating | Unit Cost (1 pc / 100 pcs) |
| :--- | :--- | :--- | :--- | :---: |
| **PCB Set** | Panel A + Panel B (1.6 mm FR-4, 2L, 1 oz, HASL) | JLCPCB / PCBWay Standard | 1.6 mm FR-4 | \$7.00* / \$4.00 |
| **L1** | 47 nH (LPF 146 MHz series) | Coilcraft `1008CS-470XGLC` / Murata `LQW2BAN47NJ00L` | 1008/0805 Wirewound, $Q \ge 60$, $I \ge 1.0\text{ A}$ | \$0.45 / \$0.11 |
| **L2** | 22 nH (HPF 435 MHz shunt) | Murata `LQW2BAN22NJ00L` / Coilcraft `1008CS-220XGLC` | 0805/1008 Wirewound, $Q \ge 65$, $I \ge 1.0\text{ A}$ | \$0.35 / \$0.09 |
| **C1** | 18 pF (LPF 146 MHz shunt) | Murata `GRM21A5C2E180JW01D` | 0805 C0G/NP0, **250 V DC**, ±5% | \$0.20 / \$0.04 |
| **C2** | 9.1 pF (HPF 435 MHz series) | Murata `GRM21A5C2E9R1DW01D` | 0805 C0G/NP0, **250 V DC**, ±0.5 pF | \$0.20 / \$0.04 |
| **J1** | 50 Ω Edge-Launch SMA Female | Standard 1.6 mm PCB Edge-Launch SMA | Brass/Gold, 50 Ω | \$1.50 / \$0.45 |
| **HW** | M3×8 SS Screws/Nuts + 2× Zip-Ties | Standard Stainless M3 Hardware | Mechanical | \$1.00 / \$0.25 |
| **Grip** | Slotted Ø32 mm PVC or 3D-Printed PETG Handle | Custom `+` Channel Grip | Ergonomic | \$2.50 / \$0.80 |
| **TOTAL** | **Complete Production-Ready Antenna** | — | — | **\$13.20** / **\$5.78** |

*\*Note: PCB vendors enforce a 5-panel MOQ (~\$35 initial prototype order yielding 5 complete antenna sets).*

---

## 5. Assembly & IEEE Std 149-2021 Acceptance Test Procedure

1. **Depaneling:** Separate strips along V-score lines; deburr mouse-bites with fine sandpaper and dry-fit the `1.75 mm` dog-bone slots.
2. **RF Assembly:** Solder `L1, L2, C1, C2` and Edge-Launch SMA `J1` onto the Feed Hub boom strip; verify DC continuity/isolation with a multimeter before powering.
3. **Boom & Element Interlock:** Join the 300 mm boom sections using splice plates and M3 hardware; interlock the 90° vertical 435 MHz plane and 146 MHz corrugated half-elements, then apply double-sided copper fillet solder at every element-to-boom joint.
4. **Strain Relief & Handle:** Secure the coaxial feedline through the two `5 × 2.5 mm` zip-tie slots behind `J1` and mount the PVC/PETG handle at the center of gravity.
5. **NanoVNA Acceptance Criteria (Open-Air, >2 m above ground):**
   - **144–148 MHz:** $|S_{11}| \le -12\text{ dB}$ (VSWR $\le 1.67$), dip $\le -15\text{ dB}$ near 146 MHz.
   - **430–440 MHz:** $|S_{11}| \le -11\text{ dB}$ (VSWR $\le 1.78$), dip $\le -15\text{ dB}$ near 435 MHz.
   - *(If FR-4 batch $\varepsilon_r$ shifts resonance by ±2%, trim 2–4 mm from the outer tips of `DE_2m` or `DE_70cm`.)*
