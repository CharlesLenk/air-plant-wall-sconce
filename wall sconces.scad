include <openscad-utilities/common.scad>

bar_d = 4.5;
width = 130;

circle_sconce(width);
translate([width + 10, 0, 0]) polygon_sconce(width);

module polygon_sconce(width, bar_d = bar_d) {
	screw_head_d = 3.5;
	screw_shaft_d = 2;
	x = (width - bar_d)/2;
	top = 1.5 * x;
	angle = atan(x/top);
	nail_position = [1.8, 70];
	nail_holder_d = 8;

	xy_cut(-bar_d/2 + 0.5) {
		difference() {
			union() {
				rounded_vector([x, 0, 0], [0, x, 0], d = bar_d);
				rounded_vector([-x, 0, 0], [0, x, 0], d = bar_d);
				rounded_vector([x, 0, 0], [0, -top, 0], d = bar_d);
				rounded_vector([-x, 0, 0], [0, -top, 0], d = bar_d);
				rounded_vector([x, 0, 0], [0, 0, x], d = bar_d);
				rounded_vector([-x, 0, 0], [0, 0, x], d = bar_d);
				rounded_vector([0, x, 0], [0, 0, x], d = bar_d);

				translate([0, -top]) {
					reflect([1, 0, 0]) {
						rotate(angle) translate(nail_position) nail_holder(nail_holder_d, bar_d);
					}
				}
			}
			translate([0, -top]) {
				reflect([1, 0, 0]) {
					rotate(angle) translate(nail_position) rotate(-angle) nail_cut(bar_d);
				}
			}
		}
	}
}

module circle_sconce(d, bar_d = bar_d) {
	nail_angle_from_top = 50;
	bars = 7;
	nail_holder_d = 8;
	nail_position = [0, nail_holder_d/2 - d/2 - bar_d];

	difference() {
		xy_cut(-bar_d/2 + 0.5) {
			torus(d, bar_d);
			for(i = [0 : bars - 1]) {
				rotate([90, 0, i * (180/(bars - 1))]) {
					rotate_extrude(angle = 90) {
						translate([d/2 + bar_d/2, 0]) circle(d = bar_d);
					}
				}
			}
			reflect([1, 0, 0]) {
				rotate(nail_angle_from_top) {
					translate(nail_position) nail_holder(nail_holder_d, bar_d);
				}
			}
		}
		reflect([1, 0, 0]) {
			rotate(nail_angle_from_top) {
				translate(nail_position) {
					rotate(-nail_angle_from_top) nail_cut(bar_d);
				}
			}
		}
	}
}

module nail_holder(nail_holder_d, bar_d) {
	translate([0, 0, -bar_d/2]) rounded_cylinder(bar_d, nail_holder_d, bar_d, bar_d);
}

module nail_cut(bar_d) {
	screw_head_d = 3.5;
	screw_shaft_d = 2;

	screw_head_cut_d = screw_head_d + 0.5;
	translate([0, screw_head_cut_d/2, bar_d/2]) {
		rotate([20, 0, 0]) {
			translate([0, -screw_head_cut_d/2]) {
				cylinder(d = screw_head_cut_d, h = 10);
				cylinder(d = screw_shaft_d + 0.5, h = 10, center = true);
			}
		}
	}
}
