// =============================================================================
// Ultra-Minimalist Makita 18V LXT Tool Holder / Wall & Ceiling Bracket
// =============================================================================
// Exact rail geometry measured directly from the user-supplied working model:
//   `Makita Tool Holder.stl` (146.83 cm^3 / ~182 g PLA)
//
// Exact reference rail cross-section (relative to flat rail floor Z=46.30):
//   - Outer lip-to-lip width : 59.60 mm  (X = +/- 29.80 mm)
//   - Stem neck outer width  : 53.60 mm  (X = +/- 26.80 mm -> 3.00 mm lip/side)
//   - Slot height under lip  :  7.40 mm  (Z = 46.30 .. 53.70 mm)
//   - Retention lip thick    :  3.40 mm  (Z = 53.70 .. 57.10 mm)
//   - Working rail length    : ~45.7 mm  (ours uses 50.0 mm for sturdy hold)
//
// This minimalist redesign cuts out 84% of the plastic (~23.6 cm^3 vs 146.8 cm^3)
// with ZERO supports, wide flat rear-stop bed contact, 3 triangle countersunk
// screw holes (hidden heads), and a debossed "Makita 18V" wall signature.
// =============================================================================

/* [Print & Export Settings] */
// true  = ready-to-print orientation (rear stop flat on Z=0, NO supports)
// false = mounted preview orientation (flat base on Z=0)
print_orientation = true;

// Smoothness for circular holes & chamfers
$fn = 48;

/* [Main Dimensions (mm)] */
// Overall bracket length along the slide direction (ref working rail = 45.7 mm)
length       = 50.0;

// Flat mounting base plate (64 mm wide gives clean lip clearance & flat print base)
base_w       = 64.0;
base_thick   = 5.0;   // Thick enough to fully hide #8 / 4 mm flat-head screw
corner_r     = 2.0;   // Soft outer bottom corner chamfer

// Exact Makita 18V LXT tool-holder rail dimensions from `Makita Tool Holder.stl`
rail_outer_w = 59.6;  // Tip-to-tip width across outward lips (2 * 29.80)
rail_stem_w  = 53.6;  // Outer width of stem neck under lips (2 * 26.80)
rail_wall_t  = 5.0;   // Solid stem wall thickness (strong + open 43.6 mm center)
neck_h       = 7.4;   // Vertical slot gap under lip (53.70 - 46.30 = 7.40 mm)
lip_h        = 3.4;   // Vertical thickness of retention lip (57.10 - 53.70 = 3.40 mm)
lip_chamfer  = 0.7;   // Small chamfer on top outer lip corner for smooth sliding

// Minimal entry lead-in taper at the open front end (helps one-handed loading)
lead_in_len  = 3.0;
lead_in_in   = 0.8;   // Narrow each side by 0.8 mm at the very tip

// Rear end-stop plate — rises 8 mm above deck so the part has a wide, rock-solid
// flat bottom footprint (64 x 13 mm) on the build plate when printed upright!
stop_thick   = 3.5;
stop_extra_h = 8.0;

/* [Screw Holes (3 countersunk cone grooves in triangle pattern)] */
// Pattern: "triangle" (default 3-hole), "inline" (3-hole), or "2screw"
screw_pattern    = "triangle";
screw_end_offset = 11.0; // Distance from front/rear edges for inline/2screw
// Triangle layout (2 upper holes near entry for anti-torque + 1 lower center)
tri_top_x        = 12.0; // Half-width between the 2 upper holes (24 mm span)
tri_top_y        = 38.0; // Y position of the 2 upper holes
tri_bot_y        = 12.5; // Y position of the lower center hole

// Sized for standard #8 / 4.0 mm flat-head wood or drywall screws
screw_shaft_d    = 4.4;  // Clearance hole for screw shank
screw_head_d     = 9.0;  // Top cone diameter (hides screw head cleanly)
screw_recess     = 0.5;  // Extra straight pocket above cone so head sits below deck
screw_cone_h     = (screw_head_d - screw_shaft_d) / 2;

/* [Wall-Facing Signature] */
label_enable     = true;
label_text       = "Makita 18V";
label_font       = "Liberation Sans:style=Bold";
label_size       = 4.5;
label_depth      = 0.7;  // Debossed into deck (zero supports, never snags tool)
label_y          = 25.5; // Centered cleanly between triangle holes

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
        translate([0, 0, -eps])
            linear_extrude(height = base_thick + 2 * eps, convexity = 10)
                teardrop_circle(screw_shaft_d);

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
                translate([0, 0, -(length - lead_in_len)])
                    linear_extrude(height = length - lead_in_len, convexity = 10)
                        holder_profile(0);

                hull() {
                    translate([0, 0, -(length - lead_in_len)])
                        linear_extrude(height = 0.01, convexity = 10)
                            holder_profile(0);
                    translate([0, 0, -length])
                        linear_extrude(height = 0.01, convexity = 10)
                            holder_profile(lead_in_in);
                }
            }

            // Wide flat rear end-stop bar (gives 64 x 13 mm flat bed contact!)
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
    // Rear end-stop face (Y = 0) lies flat on Z = 0, slide axis goes up +Z.
    // Wide 64 x 13 mm flat contact patch, ZERO supports!
    rotate([90, 0, 0])
        makita_holder_mounted();
} else {
    makita_holder_mounted();
}
