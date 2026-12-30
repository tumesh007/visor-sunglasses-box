# Complete Print, Layer-Pause, Magnet Polarity & Assembly Guide (v1.3.3)

**Project:** Magnetic Lidless Sun Visor Sunglasses Box (`v1.3.3`)  
**Target Printer:** Bambu Lab A1 Mini (`180 × 180 × 180 mm`)  
**Required Material:** **PETG** (do **not** use PLA — parked car cabins exceed `60 °C`)  
**Supports:** **NONE** | **Glue:** **NONE** | **Metal Hinge Hardware:** **NONE**

---

## 1. Bill of Materials & Tools
* **6 × `5 × 3 mm` Neodymium disc magnets** (N35 minimum; N42/N52 recommended — `0.80 mm` combined PETG skin retains `~46.5%` of contact pull, delivering `~1.11 kgf` for N35 or `~1.60 kgf` for N52 across 3 pairs, vs. `~250 gf` dynamic load over a 5G speed bump).
* **PETG spool** (~85–100 g total across Coupon + Plate 1 + Plate 2).
* **Permanent marker (Sharpie)** for magnet polarity marking.
* **Non-magnetic pressing tool** (fingernail, plastic pen cap, or wooden skewer — **never** a steel screwdriver near magnets on the build plate).
* **Optional:** `1 mm` self-adhesive felt or velvet tape for the interior tub floor (stops frames rattling or scratching lenses), plus a standard **PVA glue stick** (only as an emergency fallback if a magnet pocket is slightly loose during a pause).

---

## 2. Phase 1 — Calibrate with `tolerance_test_coupon.scad` First (~15 min)

**Why you cannot skip this step:**  
The Bambu Lab A1 Mini hotend clip and hardened steel nozzles are **ferromagnetic**. If a `5 × 3 mm` magnet drops loosely into its cavity, the toolhead sweeping `0.20 mm` overhead can lift the magnet out and crash the print. Once bridged over, a loose or flipped magnet is permanently sealed inside PETG.

1. Measure your sun visor's thickness (`visor_thick`) **50 mm in from the front edge** (where the clip jaw bottoms out — thin edge `3–5 mm`, padded core `12–16 mm`).
2. Open `tolerance_test_coupon.scad` in OpenSCAD (keep it in the same folder as `visor_magnetic_sunglasses_box.scad`), set `visor_thick` to your caliper reading, render (`F6`), and export STL.
3. Slice in Bambu Studio with **`0.20 mm Standard @BBL A1M` (PETG)** — ensure **both Layer Height and Initial Layer Height are `0.20 mm`**, `3` walls, `20% Gyroid`, **Supports OFF**.
4. Test all 4 features on the printed coupon:
   * **Magnet Press-Fit (`5.05 / 5.15 / 5.25 mm`):** Press a `5 × 3 mm` magnet into each hole. Pick the bore requiring **firm thumb pressure** so inverting and tapping the block will not dislodge the magnet. Use a `1.5 mm` hex key through the bottom knockout hole to push your test magnet back out. Set `mag_d_clear` (`0.05`, `0.15`, or `0.25`) in `visor_magnetic_sunglasses_box.scad`.
   * **Snap-Pin Hinge Bore (`3.4 / 3.6 / 3.8 mm`):** Test with your printed `pin_only` snap pin (or print `pin_only` right after the coupon). Pick the bore where the `Ø3.0 mm` shaft pivots freely without rattle (`pin_d = 3.6` default), and inspect the `0.954 mm` top wall above the `+Z` teardrop tip for clean bridging and stiffness.
   * **Dovetail Rail Strip:** Slide the `10 mm` clip slice onto the male dovetail strip — it should slide smoothly with light friction (adjust `dt_clear`, default `0.25 mm`).
   * **Visor Clip + Locking Wedge Slice:** Test directly on your car's sun visor. Slide the clip on and push the wedge until snug; confirm it clamps firmly before the thumb stop hits the upper jaw end.

---

## 3. Phase 2 — Export & Slice on Bambu Studio (2 Plates)

### Plate 1 (`export_mode = "plate_all"` — Main Enclosure)
* **For `visor_thick <= 5.0 mm`:** `"plate_all"` fits all **6 parts** (Tub, Skeletal Frame, 2 Clips nested inside the frame window, 2 Locking Wedges) inside `164.0 × 168.0 mm` (within the A1 Mini's `176 × 176 mm` safe bed).
* **For `visor_thick > 5.0 mm`:** Export `"plate_body"` (Tub + Frame) and `"plate_clips"` (2 Clips + 2 Wedges) separately.
* **Customizing Name & Tagline:** Set `cover_text` (e.g. `"TUMESH"`, `13–14 mm`) and optional `cover_tagline` (e.g. `"DRIVE SAFE"`, keep `cover_tagline_size >= 6.0 mm` in bold so strokes stay `>= 1.0 mm` wide for a `0.4 mm` nozzle on textured PEI). Both lines auto-center cleanly inside the `148 × 40 mm` flat bottom (`Z = 0`) or `148 × 29.7 mm` front wall. Set both to `""` (or pick `Thin_Visor_4mm_3Pairs_Blank`) for a plain exterior.
* **Slicer Profile (`0.20 mm Standard @BBL A1M`, PETG):**
  * **Layer Height:** `0.20 mm` **AND Initial Layer Height:** `0.20 mm` *(mandatory for exact pause layers)*
  * **Wall Loops:** `3` | **Infill:** `20% Gyroid` | **Supports:** **OFF**
  * **Brim:** Optional `3 mm` **outer-only** brim on the Tub if your textured PEI sheet lifts PETG corners (keep inner brims off so the debossed text stays crisp).
  * **Bridge Speed:** Keep default slow PETG bridge speed (`30–50 mm/s`).

### Adding the Two Mandatory Layer Pauses (`M400 U1`)
Because the **Skeletal Frame** prints with its mating face **DOWN (`Z = 0`)** and the **Sunglasses Tub** prints with its mating face **UP (`Z = 44 mm`)**, `plate_all` requires **two separate pauses**:

| Pause | Target Part | Internal Cavity Span | Pause Layer (`0.20 mm`) | Exact Visual Check in Bambu Studio Preview |
| :--- | :--- | :--- | :--- | :--- |
| **Pause 1** | **Skeletal Frame** | `Z = 0.40 → 3.60 mm` (Layers 3–18) | **Layer 19** (`Z = 3.80 mm`) | Layer 18 shows 3 open round holes in the Frame; **Layer 19** is the first layer that bridges solid plastic across them. |
| **Pause 2** | **Sunglasses Tub** | `Z = 40.40 → 43.60 mm` (Layers 203–218) | **Layer 219** (`Z = 43.80 mm`) | Layer 218 shows 3 open round holes in the Tub front rim; **Layer 219** is the first layer that bridges solid plastic across them. |

**Exact Click Sequence in Bambu Studio:**
1. Click **Slice plate** and switch to the **Preview** tab.
2. Drag the right-hand vertical layer slider to **Layer 19** — visually confirm Layer 18 is open and Layer 19 covers the 3 Frame holes.
3. **Right-click the `+` icon** on the slider handle → click **Add Pause**.
4. Drag the slider to **Layer 219** — visually confirm Layer 218 is open and Layer 219 covers the 3 Tub holes.
5. **Right-click the `+` icon** → click **Add Pause**.
6. Click **Slice plate** again (confirm two pause markers appear on the layer bar) and print.
   * *Note for non-0.20 mm layer heights:* Ignore numbers `19` and `219`; always right-click **Add Pause** on the **first layer that draws bridge lines over each set of 3 magnet holes** in Preview.

### Plate 2 (`export_mode = "pin_only"` — Printed Snap Hinge Pin)
* Print separately (`151.3 × 6.0 × 4.2 mm`), flat on its shaved base (`Z = 0`).
* **Slicer Settings:** PETG, `0.20 mm` layers (or `0.16 mm` for smoother shaft), **`4` walls / `100%` infill**, slow outer wall speed (`40–60 mm/s`), optional `3 mm` brim for adhesion.

---

## 4. Phase 3 — Foolproof Magnet Polarity & Pause Insertion Protocol

**The Golden Rule:**  
Neither the Frame nor the Tub is flipped upside down between the build plate and your sun visor. On the build plate, the Frame's mating face is DOWN (`Z = 0`) and the Tub's mating face is UP (`Z = 44 mm`). When closed on the visor, the Frame sits directly ON TOP of the Tub — mating face still DOWN, Tub mating face still UP.  
**Therefore, ALL 6 MAGNETS MUST BE INSERTED WITH THE EXACT SAME POLE FACING UP.**

```text
  PRE-PRINT PREP (1 Single Tower of 6 Magnets):
     ┌───────┐  <- Mark TOP face with a Sharpie DOT ("UP")
     │  N ↑  │  #1 ──► Frame Left   (Pause 1, Layer 19)  [DOT UP]
     │  S ↓  │
     ├───────┤  <- Slide #1 off sideways (DO NOT FLIP!), dot #2 top
     │  N ↑  │  #2 ──► Frame Center (Pause 1, Layer 19)  [DOT UP]
     │  S ↓  │
     ├───────┤
     │  N ↑  │  #3 ──► Frame Right  (Pause 1, Layer 19)  [DOT UP]
     │  S ↓  │
     ═══════   (Keep #4, #5, #6 stacked undisturbed until Pause 2!)
     │  N ↑  │  #4 ──► Tub Left     (Pause 2, Layer 219) [DOT UP]
     │  S ↓  │
     ├───────┤
     │  N ↑  │  #5 ──► Tub Center   (Pause 2, Layer 219) [DOT UP]
     │  S ↓  │
     ├───────┤
     │  N ↑  │  #6 ──► Tub Right    (Pause 2, Layer 219) [DOT UP]
     │  S ↓  │
     └───────┘

  CLOSED ON VISOR (Frame directly on top of Tub):
     Frame (Z=0.40..3.40):   [ DOT / N ↑ ]  (bottom pole = S ↓)
        0.40 mm sealed Frame PETG skin
     ═════════════════════════  mating seam
        0.40 mm sealed Tub   PETG skin
     Tub   (Z=40.60..43.60): [ DOT / N ↑ ]  (top pole    = N ↑)
     ==> S ↓ meets N ↑  ===>  STRONG ATTRACTION!
```

### Live Pause Checklist
1. **Before pressing Print:** Stack all 6 magnets into one single tower. Slide them off sideways one by one (never flipping) to mark the **TOP** face of every magnet with a Sharpie dot, then restack with all 6 dots facing UP.
2. **At Pause 1 (Layer 19 — Frame):**
   * Wait until the toolhead parks completely.
   * Press Magnets #1, #2, #3 firmly into the 3 Frame holes with **Sharpie dots UP**.
   * Use a fingernail or plastic pen cap to verify every magnet sits **`~0.20 mm` BELOW** the top surface of Layer 18.
   * *(If a pocket feels slightly loose, rub a tiny smear of PVA glue stick on the magnet's side rim — never use wet liquid superglue.)*
   * Do not bump the PEI plate. Tap **Resume**.
3. **At Pause 2 (Layer 219 — Tub):**
   * **Zero-Mistake Live Polarity Test:** Before inserting #4, hold Magnet #4 (**dot UP**) a few millimeters above the already-finished Frame on the same build plate (`X = -56, 0, +56`) without touching the plate. It MUST strongly **ATTRACT downward** toward the Frame's sealed magnet. If it repels, you flipped the stack — flip it back before inserting!
   * Press Magnets #4, #5, #6 firmly into the 3 Tub rim holes with **Sharpie dots UP**.
   * Confirm each magnet sits **`~0.20 mm` BELOW** Layer 218, then tap **Resume** so Layers 219–220 seal them permanently inside.

---

## 5. Phase 4 — Post-Print Assembly & Car Visor Installation

1. **Clean the printed parts:** Remove any optional outer brim; lightly deburr the flat bottom edge of the `pin_only` snap pin if any elephant's foot is present.
2. **Optional interior lining:** Apply `1 mm` self-adhesive felt or velvet tape across the inside floor of the tub so lenses and frames do not rattle over rough roads.
3. **Mesh the hinge knuckles:** Place the 4 tub knuckles coaxially between the 3 frame knuckles and the two outboard full-height frame ears.
4. **Insert the printed snap pin:** Align the flat bottom of the snap pin with the bore and push it steadily through the first ear, all 7 knuckles, and the second ear until the split `Ø4.2 mm` snap tip clicks past the far ear.
   * *To disassemble later:* Gently pinch the two slotted snap-tip prongs together and push the pin back out toward the head end.
5. **Attach the twin clips:** Slide each 3-stage clip from the **outside** onto the frame's X-aligned male dovetail rails (`X = ±52 mm`) until seated firmly against the full-height inner stop walls.
6. **Mount onto your sun visor (Orientation Matters!):**
   * Slide the clips onto the **front (driver-facing) edge** of the sun visor so the **hinge faces the windscreen** and the **magnetic pull ledge faces the driver**.
   * In this orientation, the front ledge extends **`~12 mm` past the clip spine** so you can hook one finger under it to swing the tub downward (`~76°` positive drop-stop), and the debossed `"TUMESH"` name on the underside reads left-to-right and right-side-up when looking up from the driver's seat.
   * Push both **locking wedges** firmly into the upper clip slots until snug (travel stops positively when the thumb tab meets the upper jaw end; `52°` ratchet teeth resist backing out).

---

## 6. Troubleshooting Quick Reference
| Symptom | Cause | Fix |
| :--- | :--- | :--- |
| Magnet jumps toward nozzle at Layer 19 / 219 | Bore too loose for A1 Mini ferromagnetic hotend | Tighten `mag_d_clear` (`0.05` or `0.10`) based on coupon test, or dab PVA glue stick on magnet rim during pause |
| Snap pin binds midway through 7 knuckles | Elephant's foot on pin base or Z-seam inside bore | Lightly sand flat base of pin; set seam position to `Aligned` or `Back` in Bambu Studio; test `3.6 / 3.8 mm` coupon bore |
| Top wall over hinge bore cracks (`0.954 mm`) | Under-extrusion or forced pin insertion | Print PETG at `240–250 °C` with low part cooling (`20–30%`) for maximum layer adhesion; never force a binding pin |
| Visor clip slips slightly on very smooth vinyl | Wedge not fully seated or visor thinner than set | Push wedge all the way to `20 mm` stop, or reduce `visor_thick` by `0.5 mm` and reprint `plate_clips` |
