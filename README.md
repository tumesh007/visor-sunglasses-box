# Magnetic Lidless Sun Visor Sunglasses Box (v1.3.3)

Parametric OpenSCAD car sun-visor sunglasses enclosure engineered for the **Bambu Lab A1 Mini (`180 × 180 mm`)** in **PETG**, with **zero supports**, **zero glue**, **completely hidden captive `5 × 3 mm` neodymium magnets** sealed inside the print via layer pauses, **printed PETG snap hinge pin**, and **3-stage matched-taper wedge clips**.

> **Status:** CAD geometry & CSG verified; **awaiting first physical PETG test print**. Run `tolerance_test_coupon.scad` before printing the full plate.

**Interactive 3D Viewer & Customizer:** Open `index.html` locally or via GitHub Pages at `https://tumesh007.github.io/visor-sunglasses-box/`.

![CAD Blueprint](assembly_and_dimensions.svg)

## Key Features
* **Visor-as-Cover:** Open-top drop-down tub (`159.2 × 51.2 × 41.6 mm` interior) closes flush against a slim skeletal frame so the sun visor itself covers the sunglasses.
* **Glue-Free Captive `5 × 3 mm` Magnetic Lock (`mag_embed = true`):** All 6 magnets sit permanently enclosed behind **`0.40 mm` (2-layer) PETG skins** on both the frame (`Z = 0.40..3.60 mm`) and tub (`Z = 40.40..43.60 mm`). Zero glue, completely invisible exterior, and impossible for a magnet to pull out. *(Set `mag_embed = false` if you ever want open glue-in pockets.)*
* **3-Stage Mechanical Locking Visor Clips:** Side-printed C-jaws mounted on X-aligned dovetail rails (`X = ±52 mm`) with full-height inner stop walls, internal sawtooth grip ribs, and `0.10`-taper sliding locking wedges (`45 → 20 mm` travel, positive end stop, `52°` back-out ratchet teeth).
* **All-Printed Snap Hinge Pin (`76°` Drop-Stop):** Full-height bored frame ears + 7 interleaved knuckles accept a separately printed `151.3 mm` flat-bottomed PETG snap pin (`Ø3.0 mm` shaft, `Ø3.6 mm` `+Z` teardrop bore, slotted `Ø4.2 → 2.6 mm` snap tip).
* **Personalised Debossed Name & Optional Tagline:** `cover_text = "TUMESH"` plus optional 2nd line `cover_tagline` (`cover_tagline_size = 6.5 mm`, `cover_line_gap = 4.0 mm`), recessed `0.40 mm` into the tub bottom face (`Z = 0`, mirrored so it reads upright from the driver's seat) or front driver-facing wall (`cover_text_face = "bottom" / "front" / "both" / "none"`).

## Repository Contents
| File | Purpose |
| :--- | :--- |
| `visor_magnetic_sunglasses_box.scad` | Main parametric OpenSCAD model (`v1.3.3`) |
| `visor_magnetic_sunglasses_box.json` | OpenSCAD Customizer presets (`3 / 4 / 5 mm` nested plates, `14 mm` split plates, `Printed_Snap_Pin_Only`, blank & personalised) |
| `tolerance_test_coupon.scad` | ~15-minute A1 Mini PETG coupon (`5.05 / 5.15 / 5.25 mm` press-fit magnet bores, `3.4 / 3.6 / 3.8 mm` hinge bores, dovetail, 10 mm clip + wedge) |
| `verify.py` | Automated OpenSCAD + Trimesh/Manifold3D acceptance suite (verifies captive voids, sealed `0.40 mm` skins, swing, drop-stop, wedge, and snap pin) |
| `assembly_and_dimensions.svg` | 4-panel vector CAD blueprint |
| `PRINT_AND_ASSEMBLY_GUIDE.md` | Standalone step-by-step print, layer-pause, magnet polarity & assembly guide |
| `index.html` | Interactive Three.js 3D CAD viewer & parameter customizer (GitHub Pages ready; downloads tuned `.scad`) |

## Bill of Materials
* **6 × `5 × 3 mm` Neodymium disc magnets** (N35 or stronger; N42/N52 recommended because `0.80 mm` total plastic skin reduces peak contact pull by ~53% while still leaving `~1.1–1.6 kgf` holding force across 3 pairs)
* **Optional:** `1 mm` self-adhesive felt/velvet tape inside the tub floor to prevent rattle and lens scratches
* **Zero glue & zero metal hinge hardware**

---

## Step-by-Step Print-Pause Guide (Bambu Studio — Bambu Lab A1 Mini)

### 1. Calibrate Magnet Press-Fit First (CRITICAL for A1 Mini)
The A1 Mini quick-swap hotend latch and hardened nozzles contain **ferromagnetic steel**. If a magnet sits loosely in its pocket, the toolhead passing `0.20 mm` above it can **pull the magnet out of the hole** and crash the print.
1. Print `tolerance_test_coupon.scad` in PETG (`0.20 mm` layer height, `0.20 mm` initial layer).
2. Test a `5 × 3 mm` magnet in the **`5.05` / `5.15` / `5.25 mm`** holes and pick the diameter that requires **firm thumb pressure** so tapping the part upside-down will not dislodge the magnet. (Use a `1.5 mm` hex key through the bottom hole to push the test magnet back out.)
3. Update `mag_d_clear` (`0.05`, `0.15`, or `0.25`) in `visor_magnetic_sunglasses_box.scad` before exporting `plate_all`.

### 2. Slicer Settings (`0.20 mm Standard @BBL A1M`, PETG)
* **Layer Height:** `0.20 mm` **AND Initial Layer Height:** `0.20 mm` *(keeps layer math exact)*
* **Wall Loops:** `3` | **Infill:** `20% Gyroid` | **Supports:** **OFF**
* **Bridging Speed:** Keep default PETG slow bridge speed (`~30–50 mm/s`) so the first layer over each `Ø5.15 mm` pocket bridges cleanly without sagging.
* **Plate 2 (`export_mode = "pin_only"`):** Slice the `151.3 mm` snap pin separately (`4` walls / `100%` infill, slow outer walls, optional `3 mm` brim).

### 3. Adding the Two Layer Pauses in Bambu Studio (`plate_all`)
Because `skeletal_frame` has its mating face on the build plate (`Z = 0`) and `sunglasses_tub` has its mating face at the top rim (`Z = 44 mm`), **`plate_all` requires TWO pauses**:

| Pause | Part | Cavity Z Span | First Bridging Layer (`0.20 mm`) | What You Should Visually See in Bambu Studio Preview |
| :--- | :--- | :--- | :--- | :--- |
| **Pause 1** | **Skeletal Frame** | `0.40 → 3.60 mm` | **Layer 19** (`Z = 3.80 mm`) | Drag the vertical layer slider to the **first layer that draws solid plastic across the 3 round holes in the Frame** (Layer 19). Layer 18 shows 3 open holes; Layer 19 covers them. |
| **Pause 2** | **Sunglasses Tub** | `40.40 → 43.60 mm` | **Layer 219** (`Z = 43.80 mm`) | Drag the vertical layer slider to the **first layer that draws solid plastic across the 3 round holes in the Tub front rim** (Layer 219). Layer 218 shows 3 open holes; Layer 219 covers them. |

**How to insert each pause in Bambu Studio:**
1. Slice the plate and open the **Preview** tab.
2. Drag the right vertical layer slider to **Layer 19** (verify Layer 18 is open and Layer 19 bridges over the 3 Frame holes).
3. **Right-click the `+` icon** on the layer slider handle → select **Add Pause**.
4. Repeat at **Layer 219** (verify Layer 218 is open and Layer 219 bridges over the 3 Tub holes) → **Right-click `+` → Add Pause**.
5. Re-slice (Bambu Studio inserts `M400 U1` **before** Layer 19 and **before** Layer 219) and send to the A1 Mini.

> **Using a different layer height (e.g. `0.16 mm`)?** Ignore the layer numbers above and follow the visual rule: always right-click **Add Pause** on the **first layer that closes/bridges over each set of 3 magnet holes** in the Preview tab.

---

## Foolproof Magnet Polarity / Direction Guide

**Why polarity is counter-intuitive (and why this rule never fails):**
Neither the Frame nor the Tub is flipped upside-down when assembled:
* On the print bed, the **Frame's mating face is DOWN (`Z = 0`)** and the **Tub's mating face is UP (`Z = 44 mm`)**.
* When closed on your sun visor, the **Frame sits directly ON TOP of the Tub** — the Frame's mating face is STILL DOWN and the Tub's mating face is STILL UP.
* Therefore, **ALL 6 MAGNETS MUST BE INSERTED WITH THE EXACT SAME POLE FACING UP!**

```text
  PRE-PRINT PREP (1 Single 6-Magnet Stack):
     ┌───────┐  <- Draw a Sharpie DOT on top face ("UP")
     │  N ↑  │  Magnet #1 ──► Frame Left   (Pause 1, Layer 19)  [DOT UP]
     │  S ↓  │
     ├───────┤  <- Slide #1 off sideways (DO NOT FLIP!), draw DOT on #2 top
     │  N ↑  │  Magnet #2 ──► Frame Center (Pause 1, Layer 19)  [DOT UP]
     │  S ↓  │
     ├───────┤
     │  N ↑  │  Magnet #3 ──► Frame Right  (Pause 1, Layer 19)  [DOT UP]
     │  S ↓  │
     ═══════   (Keep remaining 3 magnets stacked undisturbed until Pause 2!)
     │  N ↑  │  Magnet #4 ──► Tub Left     (Pause 2, Layer 219) [DOT UP]
     │  S ↓  │
     ├───────┤
     │  N ↑  │  Magnet #5 ──► Tub Center   (Pause 2, Layer 219) [DOT UP]
     │  S ↓  │
     ├───────┤
     │  N ↑  │  Magnet #6 ──► Tub Right    (Pause 2, Layer 219) [DOT UP]
     │  S ↓  │
     └───────┘

  WHEN CLOSED ON VISOR (Frame sits on top of Tub):
     Frame (Z=0.40..3.40):   [ DOT / N ↑ ]  (bottom face = S ↓)
        0.40 mm Frame PETG skin
     ─────────────────────────  mating seam
        0.40 mm Tub   PETG skin
     Tub   (Z=40.60..43.60): [ DOT / N ↑ ]  (top face    = N ↑)
     ==> S ↓ meets N ↑  ===>  STRONG ATTRACTION!
```

### Insertion Checklist During Each Pause
1. **Before printing:** Stack all 6 magnets into **one single tower**. Slide each magnet off sideways (never flipping it) to draw a permanent-marker dot on its **TOP** face, then restack all 6 dots facing UP.
2. **At Pause 1 (Layer 19 — Frame):** Wait for the toolhead to park. Press Magnets #1, #2, #3 firmly into the 3 Frame cavities with the **Sharpie dot facing UP**. Use a **plastic tool or fingernail** (never a steel screwdriver!) to confirm every magnet sits **~0.20 mm BELOW** the top printed layer. Do not bump the build plate. Tap **Resume**.
3. **At Pause 2 (Layer 219 — Tub):** Press Magnets #4, #5, #6 firmly into the 3 Tub cavities with the **Sharpie dot facing UP**.
   * **Live Sanity Test before resuming Pause 2:** Hold Magnet #4 directly above the already-completed Frame's top surface (at `X = -56, 0, +56` on the bed) with its **dot facing UP** — it MUST strongly **ATTRACT** down toward the Frame's sealed magnet! If it repels, you flipped the magnet.
   * Confirm all 3 Tub magnets sit flush/recessed `0.20 mm` below Layer 218, then tap **Resume** so Layers 219–220 permanently seal them inside.
4. **If a pocket feels loose during a pause:** Wipe a tiny smear of PVA glue stick (NOT liquid superglue—fumes and wet drips ruin nozzles) on the magnet's rim before pressing it in so the A1 Mini toolhead cannot lift it.

---

## Post-Print Assembly & Mounting Direction
1. **Mesh the hinge knuckles:** Place the 4 tub knuckles coaxially between the 3 frame knuckles and the two outboard full-height frame ears.
2. **Insert the printed snap pin:** Push the separately printed `pin_only` snap pin (flat base aligned with the bore) through the first ear, all 7 knuckles, and the second ear until the split `4.2 mm` tip clicks past the far ear. *(Squeeze the prongs to remove.)*
3. **Attach clips:** Slide the twin 3-stage clips from the outside onto the frame's X-aligned dovetail rails (`X = ±52 mm`) until they seat against the full-height inner stop walls.
4. **Mount on sun visor:** Slide the clips onto the **front (driver-facing) edge** of the sun visor so the **hinge faces the windscreen** and the **magnetic pull ledge faces the driver** (extending `~12 mm` past the clip spine for one-finger downward pull, stopping at `~76°`). Push both **locking wedges** firmly into the upper clip slots until snug.

## Automated Geometry Verification
```bash
python3 verify.py visor_magnetic_sunglasses_box.scad
```

## Known Open Items (v1.3.3)
* **Frame-to-visor side gap (`~6.8 mm`):** Pending approval for `v1.4` perimeter dust skirt.
* **Thin top wall over hinge bore (`0.954 mm`):** Verify on `tolerance_test_coupon.scad` before full-box print.

## License
MIT License — see [LICENSE](LICENSE).
