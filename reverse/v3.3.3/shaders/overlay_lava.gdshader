shader_type canvas_item;
render_mode unshaded;

// Standing in the heat, as one full-screen pass over the finished frame.
//
// The inverse of the underwater shader, and deliberately so. Under water the light comes from ABOVE and
// the surface hangs overhead. In a burning place the light comes from the GROUND, off the flow itself.
//
// Three layers: the frame sheared by rising heat, warm light pooling on the ground, and embers riding
// the thermal. The pooling light is welded to the terrain at parallax 1.0, for the same reason the
// caustics are: light that slides against the surface it is lighting reads as a gel taped over the lens.
// An earlier version ramped the glow up from the bottom EDGE OF THE FRAME, which is a side-view idea
// that falls apart the moment you stand south of a lava lake and the glow is still hugging the floor of
// the screen.
//
// Colour comes from the AREA. `tint` carries whatever the map authored as the overlay's filter, and the
// registry's own warm default stands in when an area authored none.

#include "res://shaders/overlay_common.gdshaderinc"

// =============================================================================
// HEAT HAZE
// =============================================================================

// How far the rising air bends what you see through it, in GAME pixels.
//
// NOT the peak displacement. The three-sine sum below reaches 2.5 and is then multiplied by the
// horizontal bias and the 0.33 trim, so the real peak sideways smear is about 3.3x this number: at 0.7
// that is a little over one game pixel, against the water's 1.5. Heat should be BUSIER than water, not
// bigger, and setting this by eye without accounting for the chain is how it ended up at a third of a
// tile of smear.
uniform float haze_pixels : hint_range(0.0, 8.0) = 0.7;

// Crest-to-crest distance of the two haze trains, in GAME pixels. Much shorter than water's: heat
// shimmer is fine and busy where a water surface is broad and slow.
uniform float haze_wavelength_a : hint_range(8.0, 256.0) = 34.0;
uniform float haze_wavelength_b : hint_range(8.0, 256.0) = 19.0;

// How fast the shimmer boils. Above the water's 0.9, since fine and quick is what separates heat from a
// swell, but the two multiply in the eye: a big wobble moving fast reads as several times worse than
// either on its own.
uniform float haze_speed : hint_range(0.0, 6.0) = 1.6;

// How much more the bend acts sideways than vertically. Hot air rises in columns, so it smears a scene
// horizontally far more than it lifts it, and equal displacement on both axes reads as underwater.
uniform float haze_horizontal_bias : hint_range(1.0, 6.0) = 2.8;

// =============================================================================
// GROUND GLOW
// =============================================================================

// Brightness of the light pooling off the flow.
uniform float glow_strength : hint_range(0.0, 2.0) = 0.55;

// Distance between the warm pools, in GAME pixels, and how deeply the cool ground between them dips.
uniform float glow_scale : hint_range(64.0, 2048.0) = 420.0;
uniform float glow_depth : hint_range(0.0, 1.0) = 0.7;

// Depth of the slow breathing in the glow, and its rate. Lava does not burn steady; a flat wash reads as
// a coloured gel taped over the lens.
uniform float glow_pulse : hint_range(0.0, 1.0) = 0.22;
uniform float glow_pulse_speed : hint_range(0.0, 4.0) = 0.55;

// =============================================================================
// EMBERS
// =============================================================================

// Brightness of the embers riding the thermal.
uniform float ember_strength : hint_range(0.0, 2.0) = 1.05;

// Spacing of the ember lattice, in GAME pixels.
uniform float ember_spacing : hint_range(16.0, 400.0) = 68.0;

// Fraction of lattice cells left empty. High on purpose: embers read as embers when they are countable.
uniform float ember_sparsity : hint_range(0.0, 0.99) = 0.86;

// Ember radius as a fraction of its cell. Small: these are sparks, not fireflies.
uniform float ember_size : hint_range(0.01, 0.3) = 0.07;

// How fast embers climb, in GAME pixels per second, and how far they wander sideways doing it.
uniform float ember_rise : hint_range(0.0, 200.0) = 46.0;
uniform float ember_sway : hint_range(0.0, 60.0) = 13.0;

// How fast the embers sweep past compared to the ground. Well above one: they hang in the air between
// the player and the floor, so they overtake it, where the haze below barely leaves the ground at all.
uniform float ember_parallax : hint_range(0.2, 3.0) = 1.6;

// =============================================================================
// AIR
// =============================================================================

// How much of the air's own colour has closed in by the corners of the frame.
uniform float absorption : hint_range(0.0, 1.0) = 0.3;

// Darkening at the edges. Lighter than the underwater vignette: a lit cavern is not a deep sea.
uniform float vignette : hint_range(0.0, 1.0) = 0.34;

// How sharply additive light gives way on surfaces that are already bright. This one matters more here
// than anywhere else, since the terrain the glow lands on is frequently lava that has already maxed its
// red channel, and adding light to it only slides it toward white.
uniform float headroom_falloff : hint_range(0.5, 4.0) = 2.0;

// =============================================================================
// SHADERS
// =============================================================================

void fragment() {
	// Heat comes OFF the ground, so the haze barely leaves it. The upward drift is the rise itself.
	vec2 rising = ov_surface(SCREEN_UV, 1.04, vec2(0.0, -18.0));

	// The floor the light is pooling on, welded to the terrain.
	vec2 ground = ov_surface(SCREEN_UV, 1.0, vec2(2.0, 1.0));

	float phase_a = TAU / haze_wavelength_a;
	float phase_b = TAU / haze_wavelength_b;

	// Both trains read from the vertical axis. Columns of hot air shear a scene sideways, so the
	// horizontal displacement is the one that carries the effect and the vertical is a fraction of it.
	float shimmer = sin(rising.y * phase_a + effect_time * haze_speed)
			+ sin(rising.y * phase_b - effect_time * haze_speed * 0.73)
			+ 0.5 * sin((rising.x + rising.y) * phase_b * 0.6 + effect_time * haze_speed * 0.4);

	vec2 bend = vec2(shimmer * haze_horizontal_bias, shimmer * 0.35) * 0.33;

	// Faded in with the rest so the world does not lurch on the frame the effect arrives.
	vec2 haze = ov_game_to_uv(bend * haze_pixels) * strength;

	vec3 original = texture(screen, SCREEN_UV).rgb;
	vec3 colour = texture(screen, clamp(SCREEN_UV + haze, vec2(0.0), vec2(1.0))).rgb;

	// Warm light pooling across the floor. Two incommensurable sine fields, so the pools never repeat on
	// a distance you can walk, and they stay on the ground they are lighting.
	float glow_phase = TAU / glow_scale;
	float pools = sin(ground.x * glow_phase) * sin(ground.y * glow_phase * 0.81 + 2.3)
			+ 0.6 * sin((ground.x - ground.y) * glow_phase * 0.44 + 0.7);

	float pooled = 1.0 - glow_depth * (0.5 - 0.5 * clamp(pools * 0.75, -1.0, 1.0));

	// Two decorrelated rates so the breathing never settles into a countable pulse.
	float breathe = 1.0 + glow_pulse * (0.6 * sin(effect_time * glow_pulse_speed)
			+ 0.4 * sin(effect_time * glow_pulse_speed * 1.73 + 2.1));

	// The glow keeps the tint's own hue, only lifted a little. Pushing it toward white is what turns
	// lava light into a grey wash.
	vec3 fire_light = mix(tint.rgb, vec3(1.0), 0.18);

	colour += fire_light * pooled * glow_strength * breathe * ov_headroom(colour, headroom_falloff);

	// Embers climb and wander. The sway is a bounded offset added AFTER the drift, never folded into the
	// drift itself: a velocity that varies with time integrates wrong and shears the field apart.
	vec2 ember_field = ov_surface(SCREEN_UV, ember_parallax, vec2(0.0, -ember_rise));

	ember_field.x += ember_sway * sin(ember_field.y * 0.02 + effect_time * 0.6);

	float embers = ov_motes(ember_field, ember_spacing, ember_sparsity, ember_size);

	// Embers are hottest at their core, so they run closer to white than the pooled light.
	vec3 ember_light = mix(tint.rgb, vec3(1.0), 0.55);

	// They rise and burn out, so they thin toward the top of the frame rather than reaching it.
	embers *= clamp(SCREEN_UV.y * 1.4 + 0.1, 0.0, 1.0);

	colour += ember_light * embers * ember_strength * ov_headroom(colour, headroom_falloff);

	// The air closing in, gathering toward the corners of the frame.
	float distance_out = smoothstep(0.15, 1.0, ov_radial(SCREEN_UV));

	colour = mix(colour, tint.rgb, distance_out * absorption);
	colour *= 1.0 - distance_out * vignette;

	// One mix carries the whole effect in and out, under the family's shared ceiling. At zero this is
	// the untouched frame, bit for bit.
	COLOR = vec4(mix(original, colour, strength * master_opacity), 1.0);
}
