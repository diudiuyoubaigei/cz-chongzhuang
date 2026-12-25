shader_type canvas_item;
render_mode unshaded;

// Festive snowfall, for a town square in the holidays rather than a mountain pass in a storm.
//
// The blizzard's snow layers and nothing else: no chill draining the colour, no air closing in at the
// corners, no vignette and no frost on the eyes. The frame underneath keeps every colour it had, and
// the only thing added is light, flakes drifting down through it. A storm is wind-dominated; this is
// fall-dominated, slow and sparse, with a lazy side-to-side sway instead of gusts, so it reads as
// weather you would stand in on purpose.
//
// The same three parallax layers as the blizzard, for the same reason: near flakes large and quick, far
// ones small and slow, and that spread is what makes it depth rather than a screensaver.

#include "res://shaders/overlay_common.gdshaderinc"
#include "res://shaders/overlay_snow.gdshaderinc"

// =============================================================================
// SNOW
// =============================================================================

// How much of the scene a flake may cover at its brightest. Kept low: the square under it is the point.
uniform float snow_strength : hint_range(0.0, 1.0) = 0.5;

// Depths of snow to stack. The controller drops this to one on touch platforms.
uniform int snow_layers : hint_range(1, 3) = 3;

// How fast the nearest layer comes down, in GAME pixels per second. Further layers scale off this.
uniform float snow_fall : hint_range(5.0, 200.0) = 38.0;

// A breath of sideways drift, in GAME pixels per second. Positive drifts right.
uniform float snow_wind : hint_range(-100.0, 100.0) = 9.0;

// Cell size of the nearest layer's lattice, in GAME pixels: the spacing between flakes.
uniform float snow_spacing : hint_range(16.0, 400.0) = 110.0;

// Fraction of cells left empty. Higher than the blizzard's: a gentle fall is a sparse one.
uniform float snow_sparsity : hint_range(0.0, 0.99) = 0.72;

// Flake radius as a fraction of its cell, for the nearest layer.
uniform float snow_size : hint_range(0.01, 0.3) = 0.055;

// Barely smeared: slow flakes are round, and a streak would make them read as falling fast.
uniform float snow_streak : hint_range(1.0, 6.0) = 1.15;

// How fast the nearest layer sweeps past the ground. Gentler than the storm's.
uniform float snow_parallax_near : hint_range(1.0, 3.0) = 1.6;

// =============================================================================
// SWAY
// =============================================================================

// How far the flakes wander side to side as they fall, in GAME pixels. A bounded offset, never a speed,
// so it can swing forever without the field shearing apart.
uniform float sway_width : hint_range(0.0, 60.0) = 10.0;

// How many swings a flake makes per second.
uniform float sway_speed : hint_range(0.0, 3.0) = 0.6;

// =============================================================================
// SHADERS
// =============================================================================

void fragment() {
	vec3 original = texture(screen, SCREEN_UV).rgb;

	// White with a breath of the area's hue, so an authored filter can warm or cool the flakes.
	vec3 snow_light = mix(vec3(1.0), tint.rgb, 0.1);

	float snow = 0.0;

	for (int layer = 0; layer < snow_layers; layer++) {
		// 0 for the nearest layer, 1 for the furthest, fixed against the maximum so one layer on touch keeps
		// the near snow.
		float depth = float(layer) * 0.5;

		float parallax = mix(snow_parallax_near, 1.06, depth);
		float fall = snow_fall * mix(1.0, 0.45, depth);
		float spacing = snow_spacing * mix(1.0, 0.5, depth);
		float radius = snow_size * mix(1.0, 1.25, depth);
		float streak = mix(snow_streak, 1.0, depth);
		float sparsity = mix(snow_sparsity, snow_sparsity * 0.8, depth);

		vec2 velocity = vec2(snow_wind * mix(1.0, 0.6, depth), fall);
		vec2 field = ov_surface(SCREEN_UV, parallax, velocity);

		// Each band of the field swings on its own phase, so the flakes sway out of step with each other
		// rather than the whole sheet rocking as one.
		float phase = field.y / (spacing * 3.0) + float(layer) * 1.7;

		field.x += sin(effect_time * sway_speed * TAU + phase) * sway_width * mix(1.0, 0.5, depth);

		// Each layer gets its own corner of the lattice and its own shear.
		field += vec2(float(layer) * 613.0, float(layer) * 271.0);

		float coverage = snow_flakes(field, velocity, spacing, 0.31 + float(layer) * 0.24,
				sparsity, radius, streak);

		snow += coverage * mix(1.0, 0.5, depth);
	}

	// Light only: the flakes are mixed in towards white and nothing else touches the frame, so no part of
	// the square is ever darker than it was.
	vec3 colour = mix(original, snow_light, clamp(snow, 0.0, 1.0) * snow_strength);

	// One mix carries the whole effect in and out. At zero this is the untouched frame, bit for bit.
	COLOR = vec4(mix(original, colour, strength * master_opacity), 1.0);
}
