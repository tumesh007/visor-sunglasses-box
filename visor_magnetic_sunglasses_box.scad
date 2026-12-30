// ============================================================================
// Magnetic Lidless Sun Visor Sunglasses Box (v1.3.3 — Captive Magnets + Name/Tagline)
// Designed for Bambu Lab A1 Mini (180x180mm) | Zero Supports | PETG Recommended
// ============================================================================
// Mechanical Architecture:
//   1. Visor-as-Cover: Open-top drop-down tub seals flush against a slim
//      skeletal frame so your car's sun visor acts as the dust cover.
//   2. Glue-Free Captive 5x3mm Magnetic Lock: Magnets are dropped in during
//      two Bambu Studio layer pauses and permanently sealed beneath 0.40mm
//      (2-layer) PETG skins on BOTH the frame and tub — completely invisible,
//      zero glue, and impossible to pull out.
//        - Pause 1 (Frame): Layer 19  (bridges at Z = 3.60mm)
//        - Pause 2 (Tub):   Layer 219 (bridges at Z = 43.60mm)
//        - Polarity rule:   Insert ALL 6 magnets with the SAME marked pole UP.
//   3. 3-Stage Mechanical Locking Clips: Twin side-printed C-jaws mounted via
//      side-loading (X-axis) dovetail rails at X = +/-52mm with full-height
//      stop walls, internal sawtooth ribs, and matched-taper (0.10) wedges.
//   4. All-Printed Snap-Pin Hinge (76-deg Drop-Stop): Full-height bored frame
//      ears + 7 interleaved knuckles accept a separately printed flat-bottomed
//      PETG snap pin (3.0mm shaft, 3.6mm teardrop bore, 151.3mm length).
// ============================================================================

/* [View & Export Mode] */
// "plate_all": Full A1 Mini print plate (nests clips only when visor_thick <= 5mm; pin printed separately)
// "plate_body": Tub + Frame only | "plate_clips": Clips + Wedges only | "pin_only": Printed snap hinge pin
// "assembly": Assembled preview (hinge faces windscreen, front pull ledge faces driver)
export_mode = "plate_all"; // [plate_all, plate_body, plate_clips, pin_only, assembly, tub_only, frame_only, clip_only, wedge_only]

/* [Assembly Preview Controls (assembly mode only)] */
open_angle     = 55;   // [0:5:75] Tub swing angle (degrees; drop-stop hits at ~76 deg)
wedge_lock_pct = 65;   // [0:5:100] Locking wedge engagement (%)
show_magnets   = true; // Show internal magnet polarity preview (use wireframe/X-ray to see inside)

/* [Sun Visor & Clip Parameters (Measure with Caliper)] */
visor_thick    = 4.0;  // [3.0:0.5:20.0] Visor thickness at clip zone (mm)
clip_width     = 24.0; // [18.0:1.0:28.0] Width of each visor clip (mm)
clip_depth     = 50.0; // [36.0:2.0:58.0] Clip throat depth onto visor (mm)
clip_x_offset  = 52.0; // Center X offset of twin dovetail clip rails (mm)
tooth_depth    = 0.8;  // [0.4:0.1:1.2] Internal angled sawtooth grip bite (mm)

/* [Sunglasses Tub Dimensions (mm)] */
box_len        = 164.0; // [145.0:1.0:172.0] Outer length (Interior = box_len - 4.8)
box_w          = 56.0;  // [48.0:1.0:64.0]  Outer width  (Interior = box_w - 4.8)
box_h          = 44.0;  // [36.0:1.0:52.0]  Outer height (Interior = box_h - 2.4)
wall           = 2.4;   // Shell wall thickness (6 perimeters @ 0.4mm nozzle)
corner_r       = 8.0;   // Outer rounded corner radius

/* [Personalised Debossed Name & Tagline (Zero Supports)] */
// Debossed 0.40mm into tub exterior (2 layers @ 0.20mm; leaves 2.0mm solid PETG)
// Keep tagline >= 6.0mm tall for crisp 0.4mm nozzle printing on textured PEI
cover_text         = "TUMESH"; // Main name / title (leave "" to disable)
cover_tagline      = "";       // Optional 2nd line tagline (e.g. "DRIVE SAFE", "" = single-line name)
cover_text_face    = "bottom"; // [bottom, front, both, none] bottom=underside belly (Z=0), front=driver wall
cover_text_size    = 14.0;     // [8.0:0.5:20.0] Main name height (mm; front auto-caps at 10.5mm when 2 lines)
cover_tagline_size = 6.5;      // [6.0:0.5:10.0] Tagline height (mm; >= 6.0mm recommended for 0.4mm nozzle)
cover_line_gap     = 4.0;      // [2.0:0.5:8.0]  Vertical spacing between name and tagline (mm)
cover_text_depth   = 0.40;     // [0.20:0.20:0.80] Recess depth (keep <= 0.6mm for clean bridges)
cover_text_font    = "Liberation Sans:style=Bold";
cover_tagline_font = "Liberation Sans:style=Bold"; // Bold stays readable at 6-7mm on textured PEI

/* [5x3mm Neodymium Magnet Lock (Captive Print-Pause Embedded)] */
magnet_pairs   = 3;     // [2, 3] Symmetric pairs (3 recommended when embedded for >1 kgf holding force)
mag_embed      = true;  // true=sealed inside print via layer pause (no glue/invisible); false=open glue pockets
mag_skin       = 0.40;  // [0.40:0.20:0.80] Sealed plastic skin over mating face (0.40mm = 2 layers @ 0.20mm)
mag_d          = 5.0;   // Nominal magnet diameter (mm)
mag_h          = 3.0;   // Nominal magnet height (mm)
mag_d_clear    = 0.15;  // Snug press-fit bore clearance (keeps magnets from jumping to A1 Mini hotend!)
mag_h_clear    = 0.20;  // Vertical nozzle clearance above magnet (0.20mm = 1 exact layer @ 0.20mm)

/* [Hinge & Dovetail Tolerances (mm)] */
pin_d          = 3.6;   // Hinge bore diameter for printed 3.0mm snap pin
hinge_gap      = 0.35;  // Axial clearance between alternating knuckles
dt_clear       = 0.25;  // Dovetail slide-fit clearance per side
wedge_clear    = 0.22;  // Sliding wedge clearance

/* [Hidden Derived Constants] */
$fn            = 48;
frame_h        = 7.0;                // Skeletal frame thickness
hinge_r        = frame_h / 2;        // 3.5mm coaxial barrel radius
hinge_offset   = hinge_r + 1.1;      // 4.6mm from hinge axis (Y=0) to rear outer wall
mag_boss_ext   = 8.8;                // Front outward magnet boss ledge depth
mag_y          = hinge_offset + box_w + mag_boss_ext / 2; // 65.0mm identical Y for ALL magnets
mag_cav_d      = mag_d + mag_d_clear; // 5.15mm default snug bore
mag_cav_h      = mag_h + mag_h_clear; // 3.20mm exact 16-layer cavity height
dt_narrow      = 10.0;               // Male dovetail base width (along Y)
dt_h           = 3.0;                // Male dovetail height (45-deg flare -> wide = 16.0mm)
dt_wide        = dt_narrow + 2 * dt_h;
knuckle_n      = 7;                  // Odd: 4 on tub (outer), 3 on frame (inner)
knuckle_l      = 18.0;               // Length per knuckle
clip_y_start   = hinge_offset + 3.0; // Rear bend Y position of clips on frame

// Matched-taper wedge clamp (0.10 slope = 5.71 deg, self-holding friction)
base_t         = 6.0;                // Lower jaw thickness (houses female dovetail)
upper_t        = 6.5;                // Upper jaw thickness
taper          = 0.10;               // Matched roof & wedge slope
wedge_h0       = 2.0;                // Wedge leading tip height
wedge_in       = 20.0;               // Deepest wedge tip position from clip spine
bite_max       = 1.5;                // Max downward clamp travel below upper ceiling
roof0          = wedge_h0 + wedge_clear - bite_max - taper * wedge_in;

// Outboard 76-degree drop stop (rear tab on tub, full-height bored ear on frame)
stop_x_ctr     = 70.0;               // Outboard of 64.05mm knuckle, inboard of 74.0mm fillet
stop_w         = 6.0;

// Symmetric X coordinates for magnet pairs
mag_xs = (magnet_pairs == 3) ? [-56, 0, 56] : [-52, 52];

// ----------------------------------------------------------------------------
// Helper Modules (Shared with tolerance_test_coupon.scad)
// ----------------------------------------------------------------------------
module rrect2d(w, h, r) {
    offset(r = r) offset(delta = -r)
        square([w, h], center = true);
}

// 45-degree teardrop bore: 2D tip points +Y_local, bore axis along Z_local.
// Rotate with:
//   rotate([0, 90, 0]) rotate([0, 0, 90])               -> bore along X, tip +Z
//   rotate([0, 0, 90]) rotate([0, 90, 0]) rotate([0, 0, 90]) -> bore along Y, tip +Z
module teardrop_bore(d, h) {
    r = d / 2;
    linear_extrude(height = h, center = true)
        union() {
            circle(r = r);
            polygon([
                [-r * 0.707, r * 0.707],
                [ r * 0.707, r * 0.707],
                [0, r * 1.414]
            ]);
        }
}

// Male dovetail rail cross-section extruded along rail_len (self-supporting 45-deg flare)
module male_dovetail_rail(rail_len) {
    linear_extrude(height = rail_len)
        polygon([
            [-dt_narrow / 2, 0],
            [ dt_narrow / 2, 0],
            [ dt_wide   / 2, dt_h + 0.05],
            [-dt_wide   / 2, dt_h + 0.05]
        ]);
}

// ----------------------------------------------------------------------------
// 1. DROP-DOWN SUNGLASSES TUB (Printed upright: bottom Z=0, open rim Z=box_h)
//    Captive magnet cavities (mag_embed=true): Z = [40.40 .. 43.60mm], sealed
//    by Layers 219-220 (0.40mm top skin). Pause at Layer 219 in Bambu Studio.
// ----------------------------------------------------------------------------
module sunglasses_tub() {
    cy       = hinge_offset + box_w / 2;
    total_hl = knuckle_n * knuckle_l + (knuckle_n - 1) * hinge_gap; // 128.10mm
    start_x  = -total_hl / 2;
    hz       = box_h + hinge_r; // 47.5mm coaxial hinge center Z

    difference() {
        union() {
            // Main outer box body
            translate([0, cy, 0])
                linear_extrude(height = box_h)
                    rrect2d(box_len, box_w, corner_r);

            // Front outward magnet rail + finger pull ledge (45-deg self-supporting taper underneath)
            hull() {
                translate([0, hinge_offset + box_w + mag_boss_ext/2 - 1.0, box_h - 5.5])
                    linear_extrude(height = 5.5)
                        rrect2d(box_len - 16, mag_boss_ext + 2.0, 4.0);
                translate([0, hinge_offset + box_w - 1.0, box_h - 5.5 - mag_boss_ext])
                    linear_extrude(height = 1.0)
                        rrect2d(box_len - 20, 2.0, 1.0);
            }

            // Rear interleaved hinge knuckles (even indices: 0, 2, 4, 6)
            for (i = [0 : knuckle_n - 1]) {
                if (i % 2 == 0) {
                    xc = start_x + i * (knuckle_l + hinge_gap) + knuckle_l / 2;
                    translate([xc, 0, hz])
                        rotate([0, 90, 0])
                            cylinder(r = hinge_r, h = knuckle_l, center = true);
                    // 45-degree self-supporting bracket tapering down rear wall (zero supports)
                    hull() {
                        translate([xc, 0, hz])
                            rotate([0, 90, 0])
                                cylinder(r = hinge_r - 0.1, h = knuckle_l, center = true);
                        translate([xc, hinge_offset + 0.6, box_h - 0.5])
                            cube([knuckle_l, 1.2, 1.0], center = true);
                        translate([xc, hinge_offset + 0.6, box_h - hinge_offset - 5.0])
                            cube([knuckle_l, 1.2, 1.0], center = true);
                    }
                }
            }

            // Outboard drop-stop tabs embedded 0.1mm into rear wall (45-deg underside, no supports)
            for (sx = [-1, 1])
                translate([sx * stop_x_ctr - stop_w/2, 0, hz])
                    rotate([90, 0, 90])
                        linear_extrude(height = stop_w)
                            polygon([
                                [2.0,                -6.0],
                                [hinge_offset + 0.1, -6.0],
                                [hinge_offset + 0.1, -6.0 - (hinge_offset - 1.9)]
                            ]);
        }

        // Hollow sunglasses cavity
        translate([0, cy, wall])
            linear_extrude(height = box_h + 4)
                rrect2d(box_len - 2 * wall, box_w - 2 * wall, corner_r - wall);

        // Front thumb-scoop notch (h = wall + 2 -> Y_max = 61.6mm, clears center magnet wall at 61.925mm)
        translate([0, hinge_offset + box_w - wall/2, box_h + 2])
            rotate([90, 0, 0])
                cylinder(r = 14, h = wall + 2, center = true);

        // Keep top rim flat above box_h everywhere except hinge barrels (Y > hinge_r + 0.5)
        translate([-box_len/2 - 2, hinge_r + 0.5, box_h])
            cube([box_len + 4, box_w + mag_boss_ext + 10, hinge_r * 2 + 4]);

        // Hinge pin bore through tub knuckles (bore along X, teardrop tip pointing strictly +Z)
        translate([0, 0, hz])
            rotate([0, 90, 0]) rotate([0, 0, 90])
                teardrop_bore(pin_d, total_hl + 6);

        // Personalised debossed Name + optional Tagline (recessed inward, zero supports)
        has_name = (cover_text != "");
        has_tag  = (cover_tagline != "");
        if ((has_name || has_tag) && (cover_text_face == "bottom" || cover_text_face == "both")) {
            // Mirrored on build plate (Z=0) so it reads left-to-right & upright from driver's seat when closed;
            // higher local Y sits higher in the driver's upward view, so Name is placed at +offset, Tagline at -offset.
            y_name_off = (has_name && has_tag) ?  (cover_line_gap + cover_tagline_size) / 2 : 0;
            y_tag_off  = (has_name && has_tag) ? -(cover_line_gap + cover_text_size)    / 2 : 0;
            if (has_name) {
                translate([0, cy + y_name_off, -0.05])
                    mirror([1, 0, 0])
                        linear_extrude(height = cover_text_depth + 0.05)
                            text(cover_text, size = cover_text_size, font = cover_text_font,
                                 halign = "center", valign = "center", spacing = 1.08);
            }
            if (has_tag) {
                translate([0, cy + y_tag_off, -0.05])
                    mirror([1, 0, 0])
                        linear_extrude(height = cover_text_depth + 0.05)
                            text(cover_tagline, size = cover_tagline_size, font = cover_tagline_font,
                                 halign = "center", valign = "center", spacing = 1.12);
            }
        }
        if ((has_name || has_tag) && (cover_text_face == "front" || cover_text_face == "both")) {
            // Driver-facing vertical wall below the magnet-ledge taper (Z = 0..29.7mm)
            front_flat_h = box_h - 5.5 - mag_boss_ext;
            front_n_sz   = min(cover_text_size, (has_name && has_tag) ? 10.5 : 12.0);
            front_t_sz   = min(cover_tagline_size, 6.0);
            front_gap    = min(cover_line_gap, 3.0);
            z_name_off   = (has_name && has_tag) ?  (front_gap + front_t_sz) / 2 : 0;
            z_tag_off    = (has_name && has_tag) ? -(front_gap + front_n_sz) / 2 : 0;
            if (has_name) {
                translate([0, hinge_offset + box_w - cover_text_depth, front_flat_h / 2 + z_name_off])
                    rotate([90, 0, 180])
                        linear_extrude(height = cover_text_depth + 0.05)
                            text(cover_text, size = front_n_sz, font = cover_text_font,
                                 halign = "center", valign = "center", spacing = 1.08);
            }
            if (has_tag) {
                translate([0, hinge_offset + box_w - cover_text_depth, front_flat_h / 2 + z_tag_off])
                    rotate([90, 0, 180])
                        linear_extrude(height = cover_text_depth + 0.05)
                            text(cover_tagline, size = front_t_sz, font = cover_tagline_font,
                                 halign = "center", valign = "center", spacing = 1.12);
            }
        }

        // Symmetric 5x3mm Magnet Cavities on Top Rim
        for (mx = mag_xs) {
            if (mag_embed) {
                // Fully enclosed captive cavity: Z = [40.40 .. 43.60mm], sealed by 0.40mm top skin
                // Pause at Layer 219 (0.20mm layers), drop magnet with marked pole UP, resume to seal!
                translate([mx, mag_y, box_h - mag_skin - mag_cav_h])
                    cylinder(d = mag_cav_d, h = mag_cav_h);
            } else {
                // Legacy open glue-in pocket + 1.6mm bottom knockout hole
                translate([mx, mag_y, box_h - mag_cav_h])
                    cylinder(d = mag_cav_d, h = mag_cav_h + 0.5);
                translate([mx, mag_y, box_h - 14])
                    cylinder(d = 1.6, h = 14);
            }
        }
    }
}

// ----------------------------------------------------------------------------
// 2. SKELETAL VISOR FRAME (Printed flat: tub-mating face Z=0, visor side Z=frame_h)
//    Captive magnet cavities (mag_embed=true): Z = [0.40 .. 3.60mm], sitting on
//    0.40mm bed skin (Layers 1-2) and bridged at Layer 19 (Z = 3.60mm).
// ----------------------------------------------------------------------------
module skeletal_frame() {
    cy       = hinge_offset + box_w / 2;
    total_hl = knuckle_n * knuckle_l + (knuckle_n - 1) * hinge_gap; // 128.10mm
    start_x  = -total_hl / 2;
    hz       = hinge_r; // 3.5mm coaxial hinge center Z
    dt_y_ctr = clip_y_start + clip_depth / 2; // Exact Y matching clip female dovetail

    difference() {
        union() {
            // Outer skeletal perimeter + front magnet bar
            difference() {
                union() {
                    translate([0, cy, 0])
                        linear_extrude(height = frame_h)
                            rrect2d(box_len, box_w, corner_r);
                    translate([0, hinge_offset + box_w + mag_boss_ext/2 - 1.0, 0])
                        linear_extrude(height = frame_h)
                            rrect2d(box_len - 16, mag_boss_ext + 2.0, 4.0);
                }
                // Open visor window (sun visor itself directly seals/covers the tub)
                translate([0, cy, -1])
                    linear_extrude(height = frame_h + 2)
                        rrect2d(box_len - 2 * 7.5, box_w - 2 * 6.5, max(2.0, corner_r - 5.0));
            }

            // Twin transverse clip-mounting crossbars + X-aligned Male Dovetail Rails
            for (sx = [-1, 1]) {
                translate([sx * clip_x_offset, cy, frame_h / 2])
                    cube([clip_width + 2.0, box_w - 2.0, frame_h], center = true);

                translate([sx * clip_x_offset - clip_width/2, dt_y_ctr, frame_h - 0.05])
                    rotate([90, 0, 90])
                        male_dovetail_rail(clip_width);

                // Full-height inner positive stop wall (Z=0..frame_h+dt_h, prints flat on bed)
                stop_x = sx * (clip_x_offset - clip_width/2 - 1.1);
                translate([stop_x, dt_y_ctr, (frame_h + dt_h) / 2])
                    cube([2.0, dt_wide, frame_h + dt_h], center = true);
            }

            // Rear interleaved hinge knuckles (odd indices: 1, 3, 5)
            for (i = [0 : knuckle_n - 1]) {
                if (i % 2 == 1) {
                    xc = start_x + i * (knuckle_l + hinge_gap) + knuckle_l / 2;
                    translate([xc, 0, hz])
                        rotate([0, 90, 0])
                            cylinder(r = hinge_r, h = knuckle_l, center = true);
                    translate([xc, hinge_offset / 2, frame_h / 2])
                        cube([knuckle_l, hinge_offset + 2.0, frame_h], center = true);
                }
            }

            // Outboard drop-stop & pin-support ears at full frame height (Z=0..frame_h)
            for (sx = [-1, 1])
                translate([sx * stop_x_ctr - stop_w/2, -7.0, 0])
                    cube([stop_w, 7.0 + hinge_offset + 1.0, frame_h]);
        }

        // Hinge pin bore through BOTH ears and frame knuckles (bore along X, tip +Z)
        translate([0, 0, hz])
            rotate([0, 90, 0]) rotate([0, 0, 90])
                teardrop_bore(pin_d, 2 * stop_x_ctr + stop_w + 4);

        // Clearance cutout for tub's even knuckles so frame sits cleanly coaxial
        for (i = [0 : knuckle_n - 1]) {
            if (i % 2 == 0) {
                xc = start_x + i * (knuckle_l + hinge_gap) + knuckle_l / 2;
                translate([xc, 0, hz])
                    rotate([0, 90, 0])
                        cylinder(r = hinge_r + 0.5, h = knuckle_l + 2 * hinge_gap, center = true);
            }
        }

        // Symmetric 5x3mm Magnet Cavities on Tub-Mating Face
        for (mx = mag_xs) {
            if (mag_embed) {
                // Fully enclosed captive cavity: Z = [0.40 .. 3.60mm], sitting on 0.40mm bed skin
                // Pause at Layer 19 (0.20mm layers), drop magnet with marked pole UP, resume to seal!
                translate([mx, mag_y, mag_skin])
                    cylinder(d = mag_cav_d, h = mag_cav_h);
            } else {
                // Legacy open glue-in pocket + 1.6mm top knockout hole
                translate([mx, mag_y, -0.1])
                    cylinder(d = mag_cav_d, h = mag_cav_h + 0.1);
                translate([mx, mag_y, -0.5])
                    cylinder(d = 1.6, h = frame_h + 2);
            }
        }
    }
}

// ----------------------------------------------------------------------------
// 3. PRINTED SNAP HINGE PIN (Printed separately via export_mode = "pin_only")
// ----------------------------------------------------------------------------
module hinge_pin() {
    L = 2 * stop_x_ctr + stop_w + 0.3; // 146.3mm clear span across both ears (+0.3mm play)
    translate([0, 0, 1.2])
        difference() {
            union() {
                translate([-2, 0, 0]) rotate([0, 90, 0])
                    cylinder(d = 6, h = 2);                          // head (X=-2..0)
                translate([-0.02, 0, 0]) rotate([0, 90, 0])
                    cylinder(d = 3.0, h = L + 0.04);                 // shaft (0.02mm buried overlap)
                translate([L, 0, 0]) rotate([0, 90, 0])
                    cylinder(d1 = 4.2, d2 = 2.6, h = 3);             // snap tip (X=L..L+3)
            }
            translate([L - 8, -0.5, -5]) cube([12, 1.0, 10]);        // flex slot
            translate([-10, -10, -11.2]) cube([L + 30, 20, 10]);     // flat print base at Z=0
        }
}

// ----------------------------------------------------------------------------
// 4. 3-STAGE LOCKING VISOR CLIP (Printed on side: Z = 0..clip_width)
// ----------------------------------------------------------------------------
module visor_clip_2d() {
    jaw_gap = visor_thick + 0.8;
    ceil_y  = base_t + jaw_gap;
    x0      = -roof0 / taper;

    difference() {
        union() {
            square([clip_depth, base_t]);
            square([5.0, ceil_y + upper_t]);
            translate([0, ceil_y])
                square([clip_depth, upper_t]);
            for (tx = [12 : 6 : clip_depth - 8]) {
                polygon([
                    [tx,       base_t - 0.1],
                    [tx + 3.6, base_t - 0.1],
                    [tx + 0.8, base_t + tooth_depth]
                ]);
            }
        }

        translate([clip_depth / 2, 0])
            polygon([
                [-(dt_narrow/2 + dt_clear), -0.1],
                [ (dt_narrow/2 + dt_clear), -0.1],
                [ (dt_wide/2   + dt_clear), dt_h + dt_clear],
                [-(dt_wide/2   + dt_clear), dt_h + dt_clear]
            ]);

        polygon([
            [x0,             ceil_y - 0.1],
            [clip_depth + 1, ceil_y - 0.1],
            [clip_depth + 1, ceil_y + roof0 + taper * (clip_depth + 1)],
            [x0,             ceil_y]
        ]);
    }
}

module visor_clip() {
    ceil_y = base_t + visor_thick + 0.8;
    x0     = -roof0 / taper;
    union() {
        linear_extrude(height = clip_width)
            visor_clip_2d();
        translate([x0 - 0.2, ceil_y, 0])
            cube([clip_depth - x0 + 0.2, upper_t, 1.2]);
    }
}

// ----------------------------------------------------------------------------
// 5. SLIDING SERRATED LOCKING WEDGE (Printed on side: Z = 0..clip_width - 1.6)
// ----------------------------------------------------------------------------
module locking_wedge() {
    w_len = clip_depth - wedge_in; // 30.0mm active wedge length

    linear_extrude(height = clip_width - 1.6) {
        union() {
            polygon([
                [0,     0],
                [w_len, 0],
                [w_len, wedge_h0 + taper * w_len],
                [0,     wedge_h0]
            ]);
            translate([w_len, 1.5])
                square([4.0, 6.5]);
            translate([w_len - 0.2, 1.5])
                square([0.4, 3.0]);
            for (tx = [2 : 5 : w_len - 5]) {
                polygon([
                    [tx,       0.1],
                    [tx + 3.2, 0.1],
                    [tx + 2.5, -tooth_depth]
                ]);
            }
        }
    }
}

// ----------------------------------------------------------------------------
// 6. MAGNET POLARITY VISUALIZATION (Assembly Mode Only)
// ----------------------------------------------------------------------------
module tub_magnet_preview() {
    if (show_magnets) {
        z_pos = mag_embed ? (box_h - mag_skin - mag_h) : (box_h - mag_h);
        for (mx = mag_xs) {
            color("crimson") // Red = Tub magnet (Marked pole UP -> attracts Frame South-down)
                translate([mx, mag_y, z_pos])
                    cylinder(d = mag_d, h = mag_h);
        }
    }
}

module frame_magnet_preview() {
    if (show_magnets) {
        z_pos = mag_embed ? mag_skin : 0.02;
        for (mx = mag_xs) {
            color("dodgerblue") // Blue = Frame magnet (Marked pole UP -> South faces DOWN toward Tub)
                translate([mx, mag_y, z_pos])
                    cylinder(d = mag_d, h = mag_h);
        }
    }
}

// ----------------------------------------------------------------------------
// 7. LAYOUT & EXPORT ROUTER (Verified for Bambu Lab A1 Mini 180x180mm Bed)
// ----------------------------------------------------------------------------
module a1_mini_bed_outline() {
    %translate([0, 0, -0.5])
        difference() {
            cube([180, 180, 0.4], center = true);
            cube([176, 176, 1.0], center = true);
        }
}

if (export_mode == "plate_all") {
    a1_mini_bed_outline();
    translate([0, -80, 0])
        sunglasses_tub();
    translate([0, 2, 0])
        skeletal_frame();
    if (visor_thick <= 5.0) {
        translate([-clip_depth/2, 15.0, 0])
            visor_clip();
        translate([-clip_depth/2, 15.0 + visor_thick + 16.5, 0])
            visor_clip();
    } else {
        echo("NOTE: visor_thick > 5.0mm — export 'plate_body' and 'plate_clips' separately on A1 Mini.");
    }
    translate([-52, 76.5, 0])
        locking_wedge();
    translate([8, 76.5, 0])
        locking_wedge();
}
else if (export_mode == "plate_body") {
    a1_mini_bed_outline();
    translate([0, -80, 0]) sunglasses_tub();
    translate([0,   2, 0]) skeletal_frame();
}
else if (export_mode == "plate_clips") {
    a1_mini_bed_outline();
    translate([-clip_depth/2, -38, 0]) visor_clip();
    translate([-clip_depth/2,   4, 0]) visor_clip();
    translate([-52, 46, 0]) locking_wedge();
    translate([  8, 46, 0]) locking_wedge();
}
else if (export_mode == "pin_only")   { translate([-73, 0, 0]) hinge_pin(); }
else if (export_mode == "tub_only")   { sunglasses_tub(); }
else if (export_mode == "frame_only") { skeletal_frame(); }
else if (export_mode == "clip_only")  { visor_clip(); }
else if (export_mode == "wedge_only") { locking_wedge(); }
else if (export_mode == "assembly") {
    for (sx = [-1, 1]) {
        color("#484f58")
            translate([sx * clip_x_offset - clip_width/2, clip_y_start, frame_h])
                rotate([90, 0, 90])
                    visor_clip();
        slide_y = wedge_in + (100 - wedge_lock_pct) * 0.25;
        wz      = roof0 + taper * slide_y - wedge_h0 - wedge_clear;
        color("#d97706")
            translate([sx * clip_x_offset - clip_width/2 + 1.4, clip_y_start + slide_y, frame_h + base_t + visor_thick + 0.8 + wz])
                rotate([90, 0, 90])
                    locking_wedge();
    }

    yc = clip_y_start + clip_depth / 2;
    translate([0, yc, 0]) rotate([0, 0, 180]) translate([0, -yc, 0]) {
        color("#30363d") skeletal_frame();
        frame_magnet_preview();

        translate([0, 0, hinge_r])
            rotate([-open_angle, 0, 0])
                translate([0, 0, -(box_h + hinge_r)]) {
                    color("#1f2428") sunglasses_tub();
                    tub_magnet_preview();
                }

        color("#94a3b8")
            translate([-73.15, 0, hinge_r - 1.2])
                hinge_pin();
    }

    %translate([0, clip_y_start + 60, frame_h + base_t + visor_thick/2])
        cube([220, 110, visor_thick], center = true);
}
