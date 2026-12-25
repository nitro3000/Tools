// =============================================================================
// Ultra-Minimalist Makita 18V LXT Tool Holder (BL1850B Reverse-Engineered)
// =============================================================================
// Rail profile reverse-engineered directly from the female BL1850B cavity of:
//   `Makita Battery Holder Minimal V3.0.STL`
//
// Measured battery-holder female cavity (relative to floor Y_rel = 9.00 mm):
//   - Outer groove width : 61.70 mm (+/- 30.85)  -> tool/battery lip ~60.6 mm
//   - Inner lip opening  : 54.80 mm (+/- 27.40)  -> tool/battery neck ~53.8 mm
//   - Holder lip thick   :  5.55 mm (18.40..23.95) -> slot gap (neck_h) = 6.0 mm
//   - Groove height      :  9.40 mm ( 9.00..18.40) -> lip_h = 5.5 mm (strong)
//
// Prints UPRIGHT on the wide flat rear end-stop face (62 x 16.5 mm bed contact)
// with ZERO supports and 45-degree teardrop tops on all 3 screw holes.
// =============================================================================

/* [Print & Export Settings] */
// true  = ready-to-print orientation (rear stop flat on Z=0, NO supports)
// false = mounted preview orientation (flat wall/ceiling back on Z=0)
print_orientation = true;

// Smoothness for circular holes & chamfers
$fn = 48;

/* [Main Dimensions (mm)] */
// Overall bracket length along slide direction (compact & sturdy)
length       = 50.0;

// Flat mounting base plate (wide enough for crisp rail seating)
base_w       = 62.0;
base_thick   = 5.0;   // Hides #8 / 4.0 mm flat-head screw completely below deck
corner_r     = 1.5;   // Subtle chamfer on outer bottom wall-contact corners

// Reverse-engineered BL1850B male rail dimensions (matches Minimal V3.0 cavity
// with ~0.5 mm smooth sliding clearance per side!)
rail_outer_w = 60.6;  // Tip-to-tip width across outward lips (inside 61.70 mm)
rail_stem_w  = 53.8;  // Outer width of stem neck under lips (inside 54.80 mm)
rail_wall_t  = 4.6;   // Solid stem wall thickness (open center = 44.6 mm!)
neck_h       = 6.0;   // Vertical slot gap under lip (clears 5.55 mm tool rail)
lip_h        = 5.5;   // Vertical thickness of retention lip (fits 9.40 mm groove)
lip_chamfer  = 0.8;   // Clean chamfer on top outer lip corner for smooth entry

// Rear end-stop plate — full rail height for a massive 62 x 16.5 mm flat
// footprint on the build plate (zero wobble on bed-slinger printers!)
stop_thick   = 3.5;
stop_extra_h = neck_h + lip_h;

/* [Screw Holes (3 countersunk cone grooves in triangle pattern)] */
// Pattern: "triangle" (default 3-hole), "inline" (3-hole), or "2screw"
screw_pattern    = "triangle";
screw_end_offset = 11.0;
// Triangle layout (2 upper holes near entry for anti-torque + 1 lower center)
tri_top_x        = 12.0; // 24 mm horizontal span
tri_top_y        = 38.0;
tri_bot_y        = 12.5;

// Sized for standard #8 / 4.0 mm flat-head wood or drywall screws
screw_shaft_d    = 4.4;  // Shank clearance
screw_head_d     = 9.0;  // Countersink cone outer diameter
screw_recess     = 0.5;  // Extra recess so screw head sits below deck
screw_cone_h     = (screw_head_d - screw_shaft_d) / 2;

/* [Wall-Facing Signature] */
label_enable     = true;
label_text       = "Makita 18V";
label_font       = "Liberation Sans:style=Bold";
label_size       = 4.5;
label_depth      = 0.5;  // Shallow 0.5 mm deboss (zero droop / clean vertical wall)
label_y          = 25.5; // Centered between the triangle screw holes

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
module holder_profile() {
    bx  = base_w / 2;
    ro  = rail_outer_x;
    rs  = rail_stem_x;
    ri  = rail_inner_x;
    lc  = min(lip_chamfer, lip_h * 0.4);
    cr  = min(corner_r, base_thick * 0.4);

    polygon(points = [
        // Base plate bottom with subtle outer corner chamfers
        [-bx + cr, 0],
        [ bx - cr, 0],
        [ bx,      cr],
        [ bx,      z_deck],

        // Right rail stem & outward retention lip (BL1850B male profile)
        [ rs,      z_deck],
        [ rs,      z_lip_bot],
        [ ro,      z_lip_bot],
        [ ro,      z_lip_top - lc],
        [ ro - lc, z_lip_top],
        [ ri,      z_lip_top],
        [ ri,      z_deck],

        // Wide open center channel (zero wasted material!)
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

// 2D teardrop circle (45-degree roof pointing toward +Y local -> +Z print up)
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

// Single countersunk screw hole with 45-degree teardrop roof (ZERO supports!)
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

// Shallow debossed "Makita 18V" signature on the front wall-facing deck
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

// Full bracket in mounted orientation:
//   X = width (centered at 0)
//   Y = slide direction (0 = rear end stop / bottom, length = open entry / top)
//   Z = height above wall/ceiling surface (0 = mounting face)
module makita_holder_mounted() {
    difference() {
        union() {
            // Pure constant-profile extrusion -> ZERO overhangs anywhere!
            rotate([90, 0, 0])
                translate([0, 0, -length])
                    linear_extrude(height = length, convexity = 10)
                        holder_profile();

            // Full-height flat rear end-stop bar (62 x 16.5 mm bed footprint!)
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
    // Rear end-stop face (Y = 0) lies flat on build plate Z = 0.
    // Slide axis runs straight up along +Z (0 .. 50 mm). ZERO overhangs!
    rotate([90, 0, 0])
        makita_holder_mounted();
} else {
    makita_holder_mounted();
}
