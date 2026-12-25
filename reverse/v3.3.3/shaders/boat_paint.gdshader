shader_type canvas_item;

// Paints a hull's livery over its own art, one ramp per part.
//
// The art says nothing about paint by itself. A mask drawn beside each sheet, in the same size and grid, says
// what every pixel is and how far up its part's shading it sits, so the colours come from a hand-made ramp and
// the shading stays exactly where the artist drew it:
//
//   R  the part: 0 keeps the art, 1 hull sides, 2 trim and rails, 3 sails, 4 stripe and flags
//   G  the ramp step, 0 to 7 darkest to lightest, stored as step * 32 + 16
//   B  pattern zones, bit flags: 1 sail stripes, 2 sail band, 4 sail emblem, 8 hull stripe one, 16 hull stripe two
//   A  255 wherever R is above zero
//
// The mask is read at the sprite's own UV, so it lands on the same texel however the sheet is cut: a Sprite2D's
// hframes, vframes and flip_h, or an AtlasTexture's region, all move the UV rather than the texture.
//
// The paints themselves, and the motions of the animated ones, are in the include, which the picker's swatch
// shares. An animated pattern is placed inside the sprite's animation frame (`frame_size`), so it holds still
// through the bob; a flipped facing mirrors it with the hull, so a glint still runs bow to stern.

#include "res://shaders/boat_paint_motion.gdshaderinc"

// The livery mask drawn beside the sheet. Nearest, since a blended part or step is no part at all.
uniform sampler2D paint_mask : filter_nearest, repeat_disable;

// One bit a part, set where that part has a paint. A part without one keeps its art.
uniform int painted = 0;

// `Modules.SailPattern` and `Modules.HullPattern`. Their zones draw in the accent part.
uniform int sail_pattern = 0;
uniform int hull_pattern = 0;

// Captured in the vertex stage, since by the fragment `COLOR` has already been multiplied by the texture.
varying vec4 node_modulate;

// The mask's part channel for the hull's sides and for the sails.
const int PART_HULL = 1;
const int PART_SAIL = 3;

// `Modules.BoatPart.ACCENT`, the part every pattern zone draws in.
const int ACCENT = 3;

// The zone bits a sail pattern turns on, from `PLAIN` to `EMBLEM`.
int sail_zones(int pattern) {
	if (pattern == 1) {
		return 1;
	}

	if (pattern == 2) {
		return 2;
	}

	if (pattern == 3) {
		return 4;
	}

	return 0;
}

// The zone bits a hull pattern turns on: one stripe, or that stripe and the one below it.
int hull_zones(int pattern) {
	if (pattern == 1) {
		return 8;
	}

	if (pattern == 2) {
		return 24;
	}

	return 0;
}

// The sprite's animation frame in texels; the whole texture when no frame is set.
ivec2 frame_texels(vec2 texel_size) {
	ivec2 frame = ivec2(frame_size + 0.5);

	if (frame.x <= 0 || frame.y <= 0) {
		frame = ivec2(1.0 / texel_size + 0.5);
	}

	return frame;
}

void vertex() {
	node_modulate = COLOR;
}

void fragment() {
	vec4 source = texture(TEXTURE, UV);
	vec4 mask = texture(paint_mask, UV);
	vec4 colour = source;

	// A clear mask pixel is art the livery never touches: outline, deck, water, rope and metal.
	if (mask.a > 0.5) {
		int part = int(round(mask.r * 255.0));
		int shade = clamp(int(round(mask.g * 255.0)) / 32, 0, 7);
		int zones = int(round(mask.b * 255.0));

		// The mask's parts count from one, the ramps from zero.
		int target = part - 1;

		// A sail pixel inside the pattern's zone takes the accent, and so does a hull pixel inside the stripe's.
		// Stripe and flags pixels are accent already.
		if (part == PART_SAIL && (zones & sail_zones(sail_pattern)) != 0) {
			target = ACCENT;
		} else if (part == PART_HULL && (zones & hull_zones(hull_pattern)) != 0) {
			target = ACCENT;
		}

		// An unpainted target keeps the art, so a pattern over an unpainted accent shows nothing.
		if (target >= 0 && target <= ACCENT && ((painted >> target) & 1) == 1) {
			ivec2 frame = frame_texels(TEXTURE_PIXEL_SIZE);
			ivec2 pixel = ivec2(UV / TEXTURE_PIXEL_SIZE) % frame;
			colour = vec4(bpm_colour(target, shade, pixel, frame), source.a);
		}
	}

	COLOR = colour * node_modulate;
}
