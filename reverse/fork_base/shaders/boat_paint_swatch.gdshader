shader_type canvas_item;

// The picker's swatch of one paint, moving as the paint moves on a hull.
//
// Drawn on the cell's `ColorRect`. The swatch is a small grid of `frame_size` pixels: its rows are the paint's
// steps 7 at the top down to 1 at the bottom, the way a lit rail sits over a shaded hull, and every pixel runs
// the paint's motion from the shared include with the shared clock, so a swatch and a hull in the same paint move
// together. The paint is part 0 of the include's uniforms: ramps[0..7], shifts[0..15], motions.x, periods.x.
// Set `frame_size` to the swatch's size in screen pixels divided by the art scale (32 px at 2x is 16 x 16).

#include "res://shaders/boat_paint_motion.gdshaderinc"

// The swatch's grid when no frame is set.
const ivec2 DEFAULT_GRID = ivec2(16, 16);

void fragment() {
	ivec2 grid = ivec2(frame_size + 0.5);

	if (grid.x <= 0 || grid.y <= 0) {
		grid = DEFAULT_GRID;
	}

	ivec2 pixel = clamp(ivec2(UV * vec2(grid)), ivec2(0), grid - 1);
	int step = 7 - (pixel.y * 7) / grid.y;

	// The rect's own alpha still fades the swatch, as the cell's states do.
	COLOR = vec4(bpm_colour(0, step, pixel, grid), COLOR.a);
}
