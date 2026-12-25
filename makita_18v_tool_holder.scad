// =============================================================================
// Ultra-Minimalist Makita 18V LXT Tool Holder / Wall & Ceiling Bracket
// =============================================================================
// Design goals:
//   - Lightest, fastest possible print (~21 cm^3, ~22-25 g PLA/PETG)
//   - ZERO supports required (prints upright on the rear end-stop face)
//   - Essential geometry ONLY (no brass connector slots, no complex latch)
//   - Open center channel for direct screwdriver access & max weight savings
//   - 3 inline countersunk (cone-groove) screw holes with teardrop roofs so
//     screw heads sit completely flush / hidden below the base deck
//   - Works on walls, under shelves, and ceilings
//
// Fit note:
//   Dimensions target the standard Makita 18V LXT rail channel (~62.2 mm outer
//   channel, ~58.1 mm inner opening on BL1815/BL1830/BL1850/BL1860 tools).
//   If your printer/filament fits tight or loose, tweak `rail_outer_w` and
//   `rail_stem_w` below and re-export.
// =============================================================================

/* [Print & Export Settings] */
// true  = ready-to-print orientation (rear stop flat on Z=0, NO supports)
// false = mounted preview orientation (flat base on Z=0)
print_orientation = true;

// Smoothness for circular holes & chamfers
$fn = 48;

/* [Main Dimensions (mm)] */
// Overall bracket length along the slide direction
length       = 52.0;

// Flat mounting base plate (wide enough for both rails, narrower than 75mm pack)
base_w       = 62.0;
base_thick   = 5.0;   // Thick enough to fully hide #8 / 4 mm flat-head screw
corner_r     = 2.0;   // Soft outer bottom corner chamfer/bevel

// Makita 18V LXT slide rails — exact fit matched to NEW 3.0 Makita Tool Holder Bracket.STL:
//   outer lip-to-lip = 60.70 mm, stem neck = 53.80 mm, lip overhang = 3.45 mm/side,
//   vertical slot gap = 4.00 mm (reference measured 3.96 mm)
rail_outer_w = 60.7;  // Tip-to-tip width across outward lips
rail_stem_w  = 53.8;  // Outer width of stem neck under lips
rail_wall_t  = 3.8;   // Stem wall thickness (reference uses ~3.4 mm; 3.8 mm adds strength)
neck_h       = 4.0;   // Vertical slot gap under the lip for the tool's inward rail
lip_h        = 4.0;   // Vertical thickness of the retention lip
lip_chamfer  = 0.7;   // Small chamfer on top outer lip corner for smooth sliding

// Minimal entry lead-in taper at the open front end (helps one-handed loading)
lead_in_len  = 3.0;
lead_in_in   = 0.8;   // Narrow each side by 0.8 mm at the very tip

// Rear end-stop plate (keeps tool from sliding through on walls & adds huge
// first-layer bed adhesion when printing upright!)
stop_thick   = 3.0;
stop_extra_h = 3.0;   // Rises 3 mm above base deck

/* [Screw Holes (3 countersunk cone grooves in triangle pattern)] */
// Pattern: "triangle" (default 3-hole), "inline" (3-hole), or "2screw"
screw_pattern    = "triangle";
screw_end_offset = 11.0; // Distance from front/rear edges for inline/2screw
// Triangle layout (2 upper holes near entry for anti-torque + 1 lower center)
tri_top_x        = 12.5; // Half-width between the 2 upper holes (25 mm span)
tri_top_y        = 39.0; // Y position of the 2 upper holes
tri_bot_y        = 12.0; // Y position of the lower center hole

// Sized for standard #8 / 4.0 mm flat-head wood or drywall screws
screw_shaft_d    = 4.4;  // Clearance hole for screw shank
screw_head_d     = 9.0;  // Top cone diameter (hides screw head cleanly)
screw_recess     = 0.5;  // Extra straight pocket above cone so head sits below deck
// Depth of the 90-degree cone section: (head - shaft) / 2 = 2.3 mm
screw_cone_h     = (screw_head_d - screw_shaft_d) / 2;

/* [Wall-Facing Signature] */
label_enable     = true;
label_text       = "Makita 18V";
label_font       = "Liberation Sans:style=Bold";
label_size       = 5.4;
label_depth      = 0.7;  // Debossed into deck (zero supports, never snags tool)
label_y          = 26.0; // Centered cleanly between triangle holes

// -----------------------------------------------------------------------------
// Derived geometry
// -----------------------------------------------------------------------------
rail_inner_x = rail_stem_w / 2 - rail_wall_t;
rail_stem_x  = rail_stem_w / 2;
rail_outer_x = rail_outer_w / 2;
z_deck       = base_thick;
z_lip_bot    = base_thick + neck_h;
z_lip_top    = base_thick + neck_h + lip_h;

eps = 0.02;

// 2D cross-section of the bracket in the X-Z plane (extruded along Y = length)
module holder_profile(inward_shrink = 0) {
    bx  = base_w / 2;
    ro  = rail_outer_x - inward_shrink;
    rs  = rail_stem_x  - inward_shrink * 0.5;
    ri  = rail_inner_x;
    lc  = min(lip_chamfer, lip_h * 0.4);
    cr  = min(corner_r, base_thick * 0.45);

    polygon(points = [
        // Base plate bottom with chamfered outer edges
        [-bx + cr, 0],
        [ bx - cr, 0],
        [ bx,      cr],
        [ bx,      z_deck],

        // Right rail stem & outward retention lip
        [ rs,      z_deck],
        [ rs,      z_lip_bot],
        [ ro,      z_lip_bot],
        [ ro,      z_lip_top - lc],
        [ ro - lc, z_lip_top],
        [ ri,      z_lip_top],
        [ ri,      z_deck],

        // Open center channel across deck (zero wasted material!)
        [-ri,      z_deck],

        // Left rail stem & outward retention lip (mirror)
        [-ri,      z_lip_top],
        [-ro + lc, z_lip_top],
        [-ro,      z_lip_top - lc],
        [-ro,      z_lip_bot],
        [-rs,      z_lip_bot],
        [-rs,      z_deck],

        // Back to left edge of base plate
        [-bx,      z_deck],
        [-bx,      cr]
    ]);
}

// 2D teardrop circle (45-degree roof pointing toward +Y in local coords,
// which becomes +Z upward when rotated for upright printing -> ZERO supports!)
module teardrop_circle(d) {
    r = d / 2;
    union() {
        circle(d = d);
        // 45-degree peaked roof pointing along +Y
        polygon(points = [
            [-r * cos(45), r * sin(45)],
            [ 0,           r * sqrt(2)],
            [ r * cos(45), r * sin(45)]
        ]);
    }
}

// Single countersunk screw hole with teardrop roof along +Y (print +Z)
module screw_hole_cs(x_pos, y_pos) {
    translate([x_pos, y_pos, 0]) {
        // Shaft clearance hole (through base plate)
        translate([0, 0, -eps])
            linear_extrude(height = base_thick + 2 * eps, convexity = 10)
                teardrop_circle(screw_shaft_d);

        // Conical countersink groove (hull between shaft teardrop & head teardrop)
        z_cone_bot = base_thick - screw_recess - screw_cone_h;
        z_cone_top = base_thick - screw_recess;

        hull() {
            translate([0, 0, z_cone_bot])
                linear_extrude(height = 0.01, convexity = 10)
                    teardrop_circle(screw_shaft_d);
            translate([0, 0, z_cone_top])
                linear_extrude(height = 0.01, convexity = 10)
                    teardrop_circle(screw_head_d);
        }

        // Shallow straight recess pocket so flat-head screw sits below the deck
        translate([0, 0, z_cone_top])
            linear_extrude(height = screw_recess + 2 * eps, convexity = 10)
                teardrop_circle(screw_head_d);
    }
}

// Debossed "Makita 18V" signature on the front deck (visible on wall mount)
module wall_signature() {
    translate([0, label_y, base_thick - label_depth])
        linear_extrude(height = label_depth + eps, convexity = 10)
            text(
                label_text,
                size   = label_size,
                font   = label_font,
                halign = "center",
                valign = "center"
            );
}

// Full bracket in local mounted orientation:
//   X = width (centered at 0)
//   Y = slide direction (0 = rear end stop / bottom, length = open entry / top)
//   Z = height above wall/ceiling surface (0 = mounting face)
module makita_holder_mounted() {
    difference() {
        union() {
            // Main extruded rail body (with tiny chamfered entry lead-in at front)
            rotate([90, 0, 0]) {
                // Main straight section from Y=0 to Y=(length - lead_in_len)
                translate([0, 0, -(length - lead_in_len)])
                    linear_extrude(height = length - lead_in_len, convexity = 10)
                        holder_profile(0);

                // Smooth tapered lead-in at open entry end (Y = length-lead_in_len .. length)
                hull() {
                    translate([0, 0, -(length - lead_in_len)])
                        linear_extrude(height = 0.01, convexity = 10)
                            holder_profile(0);
                    translate([0, 0, -length])
                        linear_extrude(height = 0.01, convexity = 10)
                            holder_profile(lead_in_in);
                }
            }

            // Minimal rear end-stop bar (bridges across back end at Y=0..stop_thick)
            translate([-base_w / 2 + corner_r, 0, base_thick - eps])
                cube([base_w - 2 * corner_r, stop_thick, stop_extra_h + eps]);
        }

        // Subtract countersunk screw holes
        hole_pts = (screw_pattern == "2screw")
            ? [[0, screw_end_offset], [0, length - screw_end_offset]]
            : (screw_pattern == "inline")
                ? [[0, screw_end_offset], [0, length / 2], [0, length - screw_end_offset]]
                : [[0, tri_bot_y], [-tri_top_x, tri_top_y], [tri_top_x, tri_top_y]];

        for (pt = hole_pts) {
            screw_hole_cs(pt[0], pt[1]);
        }

        // Subtract wall-facing "Makita 18V" signature
        if (label_enable) {
            wall_signature();
        }
    }
}

// Output in either ready-to-print upright orientation or mounted orientation
if (print_orientation) {
    // Rotate so rear end-stop face (Y = 0) lies flat on build plate Z = 0,
    // and slide axis extends straight up along +Z (0 .. +length).
    // Every overhang is 0 deg or 45 deg teardrop -> ZERO supports!
    rotate([90, 0, 0])
        makita_holder_mounted();
} else {
    makita_holder_mounted();
}
