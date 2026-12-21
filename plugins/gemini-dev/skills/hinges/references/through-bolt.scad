// Print two leaves flat, then assemble with a smooth-shank through-bolt.

/* [Output] */
output = "plate"; // [plate, leaf_a, leaf_b, assembled]
swing_angle = 0; // [0:180]

/* [Fit] */
pin_diameter = 4.00;
radial_clearance = 0.20;
layer_height = 0.20;
bridge_headroom = 0.10;
axial_gap = 0.20;

/* [Hidden] */
bore_radius = pin_diameter / 2 + radial_clearance;
barrel_radius = bore_radius + layer_height / 2 + bridge_headroom + 2.4;
axis_height = barrel_radius - 0.5;
outer_knuckle_length = 6;
center_knuckle_length = 9;
stack_length = 2 * outer_knuckle_length + center_knuckle_length + 2 * axial_gap;
leaf_thickness = 3;
leaf_width = 13;
leaf_start = barrel_radius + 0.6;
plate_offset = barrel_radius + 2.5;

// In the sketch, X is across the bore and Y maps to build Z.
module bridged_bore_profile(pin_d, radial_gap, layer_h, headroom) {
    r = pin_d / 2 + radial_gap;
    roof_z = r + layer_h / 2 + headroom;
    roof_half_span = (sqrt(2) - 1) * r - headroom;
    assert(pin_d > 0 && radial_gap >= 0 && layer_h > 0 && headroom >= 0,
           "Use a positive pin diameter and layer height, and nonnegative clearance.");
    assert(roof_half_span > 0, "Reduce bridge headroom to keep a flat roof.");

    hull() {
        for (z = [-layer_h / 2, layer_h / 2])
            translate([0, z]) circle(r = r, $fn = 96);
        polygon([[-roof_half_span, roof_z], [0, 0], [roof_half_span, roof_z]]);
    }
}

module knuckle(start_x, length) {
    tangent = barrel_radius / sqrt(2);
    foot = 2 * tangent - axis_height;
    crown = [
        for (angle = [-45:360 / 96:225])
            [barrel_radius * cos(angle), axis_height + barrel_radius * sin(angle)]
    ];

    translate([start_x, 0, 0])
        rotate([90, 0, 90])
            linear_extrude(height = length, convexity = 4)
                difference() {
                    union() {
                        // Round crown with a bed-connected, 45-degree foot.
                        polygon(concat([[-foot, 0], [foot, 0]], crown));
                        square([leaf_start + 0.8, leaf_thickness]);
                    }
                    translate([0, axis_height])
                        bridged_bore_profile(pin_diameter, radial_clearance,
                                             layer_height, bridge_headroom);
                }
}

module hinge_leaf(outer_knuckles) {
    scale([1, outer_knuckles ? -1 : 1, 1])
        union() {
            translate([0, leaf_start, 0])
                cube([stack_length, leaf_width, leaf_thickness]);
            if (outer_knuckles) {
                knuckle(0, outer_knuckle_length);
                knuckle(stack_length - outer_knuckle_length, outer_knuckle_length);
            } else {
                knuckle(outer_knuckle_length + axial_gap, center_knuckle_length);
            }
        }
}

module swing_leaf(angle) {
    translate([0, 0, axis_height])
        rotate([angle, 0, 0])
            translate([0, 0, -axis_height])
                hinge_leaf(false);
}

assert(axial_gap > 0, "Use a positive gap between adjacent knuckles.");
assert(output == "plate" || output == "leaf_a" || output == "leaf_b" || output == "assembled",
       "Choose plate, leaf_a, leaf_b or assembled.");

if (output == "plate") {
    translate([0, -plate_offset, 0]) hinge_leaf(true);
    translate([0, plate_offset, 0]) hinge_leaf(false);
} else if (output == "assembled") {
    color("steelblue") hinge_leaf(true);
    color("orange") swing_leaf(swing_angle);
} else {
    hinge_leaf(output == "leaf_a");
}
