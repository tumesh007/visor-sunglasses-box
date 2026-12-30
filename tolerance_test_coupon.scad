// ============================================================================
// Tolerance Test Coupon (v1.3.3) — Bambu Lab A1 Mini (PETG, ~15 min)
// Reuses the exact visor_clip(), locking_wedge(), teardrop_bore(), and
// male_dovetail_rail() modules from visor_magnetic_sunglasses_box.scad.
// Keep this file in the same folder as visor_magnetic_sunglasses_box.scad.
// ============================================================================
include <visor_magnetic_sunglasses_box.scad>

export_mode = "none"; // Suppress full box plate; render coupon blocks only
visor_thick = 4.0;    // Set to your caliper-measured sun visor thickness (mm)
clip_width  = 10.0;   // Narrow 10mm test slice of clip + wedge

// 1. Snug Press-Fit Magnet Bore Gauge (5.05 / 5.15 / 5.25 mm, 3.20mm deep)
//    Pick the hole that requires firm thumb pressure so the A1 Mini toolhead
//    cannot lift the magnet during bridging! Bottom 1.6mm holes let you push
//    the test magnet back out so it is not wasted.
difference() {
    cube([58, 16, 7]);
    for (i = [0 : 2]) {
        d = 5.05 + i * 0.10;
        translate([11 + i * 18, 11, 7 - mag_cav_h])
            cylinder(d = d, h = mag_cav_h + 0.5);
        translate([11 + i * 18, 11, -0.5])
            cylinder(d = 1.6, h = 8);
        translate([11 + i * 18, 4, 6.4])
            linear_extrude(height = 1.0)
                text(str(d), size = 3.0, halign = "center", valign = "center");
    }
}

// 2. Separate Snap-Pin Hinge Bore Block (3.4 / 3.6 / 3.8 mm; Y=[-14..-4])
//    Completely clear of magnet bores (4.0mm gap); teardrop tips point strictly +Z.
translate([0, -14, 0])
    difference() {
        cube([36, 10, 7]);
        for (i = [0 : 2])
            translate([6 + i * 12, 5, 3.5])
                rotate([0, 0, 90]) rotate([0, 90, 0]) rotate([0, 0, 90])
                    teardrop_bore(3.4 + i * 0.20, 14);
    }

// 3. Shared Male Dovetail Rail Test Strip (X=[64..82], Y=[0..22])
translate([64, 0, 0]) {
    cube([18, 22, 4]);
    translate([9, 0, 3.95])
        rotate([90, 0, 180])
            male_dovetail_rail(22);
}

// 4. Shared 10mm Test Slice of 3-Stage Visor Clip + Matching Locking Wedge
translate([0, 28, 0])
    visor_clip();
translate([0, 28 + base_t + visor_thick + 0.8 + upper_t + 8.0, 0])
    locking_wedge();
