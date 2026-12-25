shader_type canvas_item;
render_mode unshaded;

// Being out in the cold, as one full-screen pass over the finished frame.
//
// The third of the overlay family, and the one that does NOT bend the frame. Water refracts and hot air
// shears, because both are things you look THROUGH; snow is a thing you look AT. Distorting the world
// behind it would read as a heat haze in a snowstorm. So this one occludes instead: layers of falling
// snow between the player and the ground, thinning the colour behind them.
//
// Depth comes from stacking the same field at three parallaxes, all above one because snow hangs between
// the player and the floor. The near layer is sparse, large, fast and visibly streaked; the far layer is
// dense, tiny, slow and round. Those are different-looking layers, not the same layer three times, which
// is the difference between weather and a screensaver.
//
// Three things fight the illusion and each is handled deliberately:
//
//   - A lattice of dots reads as a GRID the moment the eye catches it, so cells are sheared per layer
//     and the flake is jittered inside its cell.
//   - A flake moving quickly smears, so each is stretched along its own velocity. That streak is most of
//     what says "falling" rather than "floating".
//   - Gusts are applied as a bounded OFFSET, never as a time-varying drift. Displacement is the integral
//     of velocity: multiplying a changing wind speed by a growing clock shears the whole field apart
//     within seconds and turns the snow into diagonal noise.
//
// The frost is the one deliberately screen-locked layer in the whole family. It is on your eyes, not in
// the world, so it stays put while everything else slides past. It is measured from the nearest FRAME
// EDGE rather than radially: a radial falloff on a wide frame reaches the top and bottom edges long
// before the corners and ices over half the screen.

#include "res://shaders/overlay_common.gdshaderinc"
#include "res://shaders/overlay_snow.gdshaderinc"

// =============================================================================
// SNOW
// =============================================================================

// How much of the scene the snow is allowed to cover at its thickest. A ceiling rather than a scale:
// snow that can reach full white erases the game behind it.
uniform float snow_strength : hint_range(0.0, 1.0) = 0.5;

// Depths of snow to stack. Three is the reference look and one still reads as weather, so the controller
// drops it on touch platforms.
uniform int snow_layers : hint_range(1, 3) = 3;

// How fast the nearest layer comes down, in GAME pixels per second. Further layers scale off this.
uniform float snow_fall : hint_range(10.0, 400.0) = 115.0;

// Sideways push on the snow, in GAME pixels per second. Positive blows it to the right. Wind-dominated
// on purpose: snow drifting gently straight down is snowfall, and this is a blizzard.
uniform float snow_wind : hint_range(-300.0, 300.0) = 165.0;

// Cell size of the nearest layer's lattice, in GAME pixels. One flake lives in each cell, so this is
// really the spacing between flakes. Further layers pack tighter.
uniform float snow_spacing : hint_range(16.0, 400.0) = 96.0;

// Fraction of cells left empty. Snow reads better sparse and moving than dense and static.
uniform float snow_sparsity : hint_range(0.0, 0.99) = 0.55;

// Flake radius as a fraction of its cell, for the nearest layer.
uniform float snow_size : hint_range(0.01, 0.3) = 0.07;

// How far a flake is smeared along its own direction of travel. One is a circle; this is what turns the
// near layer from floating dots into falling snow.
uniform float snow_streak : hint_range(1.0, 6.0) = 2.4;

// How fast the nearest layer sweeps past the ground. Kept off the extreme: at very high parallax a
// strafing player adds so much sideways slide that the flakes visibly travel in a different direction
// from the one they are smeared along.
uniform float snow_parallax_near : hint_range(1.0, 3.0) = 2.0;

// =============================================================================
// GUSTS
// =============================================================================

// How far a gust shoves the near layer sideways, in GAME pixels. A bounded offset, not a speed.
uniform float gust_sway : hint_range(0.0, 200.0) = 44.0;

// How much a passing front thickens the snow.
uniform float gust_depth : hint_range(0.0, 1.0) = 0.4;

// Distance between gust fronts, in GAME pixels, and how fast they sweep through.
uniform float gust_scale : hint_range(128.0, 4096.0) = 1100.0;
uniform float gust_speed : hint_range(0.0, 3.0) = 0.45;

// =============================================================================
// FROST
// =============================================================================

// How opaque the frost gets where it is thickest, hard against the edge of the frame.
uniform float frost_strength : hint_range(0.0, 1.0) = 0.4;

// How far in from the nearest edge the frost reaches, as a fraction of the half-frame.
uniform float frost_reach : hint_range(0.0, 0.6) = 0.22;

// How ragged the inner boundary is. A clean band reads as a vignette; frost grows in fingers.
uniform float frost_jaggedness : hint_range(0.0, 1.0) = 0.55;

// How many fingers run along each edge.
uniform float frost_fingers : hint_range(2.0, 60.0) = 18.0;

// =============================================================================
// AIR
// =============================================================================

// How far the colour drains out of the scene. Cold is the absence of colour more than it is a blue
// filter, and desaturating a little is what stops the tint below turning the frame into a blue gel.
uniform float chill : hint_range(0.0, 1.0) = 0.26;

// How much of the air's own colour has closed in by the corners of the frame.
uniform float absorption : hint_range(0.0, 1.0) = 0.2;

// Darkening at the edges. Slight: a snowfield is bright, and a heavy vignette reads as a cave.
uniform float vignette : hint_range(0.0, 1.0) = 0.14;

// =============================================================================
// SHADERS
// =============================================================================

void fragment() {
	// Gusts ride the world, so a front sweeps across the ground and past the player rather than pulsing
	// the whole screen at once.
	vec2 gust_field = ov_surface(SCREEN_UV, 1.25, vec2(snow_wind * 1.4, 0.0));
	float gust_wave = sin(gust_field.x * TAU / gust_scale + effect_time * gust_speed);

	vec3 original = texture(screen, SCREEN_UV).rgb;
	vec3 colour = original;

	// Cold drains colour before anything is added, so the tint lands on a neutral frame instead of
	// fighting whatever was already there.
	float luma = dot(colour, vec3(0.299, 0.587, 0.114));

	colour = mix(colour, vec3(luma), chill);

	// Snow is white with a breath of the air's hue, never the hue itself.
	vec3 snow_light = mix(vec3(1.0), tint.rgb, 0.14);

	float snow = 0.0;

	for (int layer = 0; layer < snow_layers; layer++) {
		// 0 for the nearest layer, 1 for the furthest. Fixed against the maximum rather than the live
		// count, so dropping to one layer on mobile keeps the NEAR snow instead of respacing the set.
		float depth = float(layer) * 0.5;

		// Every property spreads with depth, and that spread is the whole illusion. Near snow is sparse,
		// large, fast, streaked and bright; far snow is dense, tiny, slow, round and dim. Sharing any one
		// of these across the layers immediately flattens them back into a single sheet.
		float parallax = mix(snow_parallax_near, 1.08, depth);
		float fall = snow_fall * mix(1.0, 0.34, depth);
		float spacing = snow_spacing * mix(1.0, 0.42, depth);
		float radius = snow_size * mix(1.0, 1.35, depth);
		float streak = mix(snow_streak, 1.15, depth);
		float sparsity = mix(snow_sparsity, snow_sparsity * 0.62, depth);

		// CONSTANT drift. The gust arrives below as a bounded offset instead, because a wind speed that
		// changes with time cannot be multiplied by elapsed time and still describe a displacement.
		vec2 velocity = vec2(snow_wind * mix(1.0, 0.55, depth), fall);
		vec2 field = ov_surface(SCREEN_UV, parallax, velocity);

		field.x += gust_wave * gust_sway * mix(1.0, 0.32, depth);

		// Each layer gets its own corner of the lattice and its own shear, otherwise all three hash
		// identically and the flakes stack into one bright column.
		field += vec2(float(layer) * 613.0, float(layer) * 271.0);

		float coverage = snow_flakes(field, velocity, spacing, 0.31 + float(layer) * 0.24,
				sparsity, radius, streak);

		snow += coverage * mix(1.0, 0.42, depth);
	}

	// A gust brings snow with it, so the whole field thickens as a front passes.
	snow *= 1.0 + gust_depth * gust_wave;

	colour = mix(colour, snow_light, clamp(snow, 0.0, 1.0) * snow_strength);

	// The air closing in, gathering toward the corners of the frame.
	float distance_out = smoothstep(0.15, 1.0, ov_radial(SCREEN_UV));

	colour = mix(colour, tint.rgb, distance_out * absorption);
	colour *= 1.0 - distance_out * vignette;

	// Frost on the eyes rather than in the world, so it alone stays put while the rest slides past.
	//
	// Measured from the NEAREST EDGE, which is what keeps it a border. Each axis is resolved separately
	// and the two are combined at the end: picking a single nearest edge makes the finger pattern jump
	// axes along the corner diagonals, which shows up as a kink in the band at all four corners.
	vec2 to_edge = min(SCREEN_UV, vec2(1.0) - SCREEN_UV) * 2.0;

	float finger_x = sin(SCREEN_UV.y * frost_fingers * TAU) * sin(SCREEN_UV.y * frost_fingers * TAU * 0.31 + 1.3);
	float finger_y = sin(SCREEN_UV.x * frost_fingers * TAU) * sin(SCREEN_UV.x * frost_fingers * TAU * 0.31 + 2.1);

	float reach_x = max(frost_reach * (1.0 + finger_x * frost_jaggedness * 0.55), 0.001);
	float reach_y = max(frost_reach * (1.0 + finger_y * frost_jaggedness * 0.55), 0.001);

	float frost = max(1.0 - smoothstep(0.0, reach_x, to_edge.x), 1.0 - smoothstep(0.0, reach_y, to_edge.y));

	colour = mix(colour, mix(vec3(1.0), tint.rgb, 0.25), frost * frost_strength);

	// One mix carries the whole effect in and out, under the family's shared ceiling. At zero this is
	// the untouched frame, bit for bit.
	COLOR = vec4(mix(original, colour, strength * master_opacity), 1.0);
}
