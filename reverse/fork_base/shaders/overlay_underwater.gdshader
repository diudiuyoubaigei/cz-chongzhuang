shader_type canvas_item;
render_mode unshaded;

// Being under water, as one full-screen pass over the finished frame.
//
// Four layers, back to front: the frame refracted through a moving surface, caustics crawling across
// the terrain, shafts of light coming down from above, and the water's own colour closing in toward the
// edges. Each is worth having on its own; together they are what separates water from a blue filter.
//
// The layers sit at three different depths and that is deliberate. The SURFACE is overhead, so it
// overtakes the ground as the player swims. The CAUSTICS are light landing on the riverbed, so they are
// welded to it: light that slides against the surface it illuminates is the single strongest tell that
// an effect is painted on the lens, and no amount of tuning hides it. The SHAFTS hang between the two.
//
// Colour comes from the AREA. `tint` carries whatever the map authored as the overlay's filter, and the
// registry's own default stands in when an area authored none. Only the hue is taken: the darkness
// overlay has already multiplied the filter's weight into the frame before this pass samples it.

#include "res://shaders/overlay_common.gdshaderinc"

// =============================================================================
// SURFACE
// =============================================================================

// How fast the surface sweeps past compared to the ground beneath it. Above one because the surface is
// OVERHEAD: things nearer the camera overtake the floor as you move, and that overtaking is the entire
// cue that you are underneath something.
uniform float surface_parallax : hint_range(0.2, 3.0) = 1.4;

// The overhang's own current, in game pixels per second, so standing still is never static.
uniform vec2 surface_drift = vec2(7.0, 4.0);

// =============================================================================
// REFRACTION
// =============================================================================

// How far the surface bends what you see through it, in GAME pixels.
uniform float refraction_pixels : hint_range(0.0, 8.0) = 1.5;

// Crest-to-crest distance of the two surface trains, in GAME pixels. Roughly seven and four tiles.
uniform float refraction_wavelength_a : hint_range(16.0, 512.0) = 112.0;
uniform float refraction_wavelength_b : hint_range(16.0, 512.0) = 64.0;

// How fast the surface moves.
uniform float refraction_speed : hint_range(0.0, 4.0) = 0.9;

// =============================================================================
// CAUSTICS
// =============================================================================

// Brightness of the web of light cast on the ground.
uniform float caustic_strength : hint_range(0.0, 2.0) = 0.55;

// Size of the caustic cells, in game pixels per repeat. Larger is a coarser, calmer pattern.
uniform float caustic_scale : hint_range(32.0, 1024.0) = 320.0;

// How fast the pattern churns, and how fast it crawls across the ground. The churn is what gives the
// web its life; the crawl is small on purpose, since this is light lying ON the riverbed.
uniform float caustic_speed : hint_range(0.0, 2.0) = 0.42;
uniform vec2 caustic_drift = vec2(4.0, 2.5);

// Folds of domain distortion. This loop is the only expensive thing in the pass, and each fold buys
// less than the one before it: five is the reference look, three still reads as caustics, and the
// controller drops it on touch platforms.
uniform int caustic_folds : hint_range(1, 6) = 5;

// Distance between the big bright and dim stretches overhead, in GAME pixels, and how deeply they bite.
// This is what makes the water something you pass THROUGH rather than a flat wash: light gathers under
// the open stretches and thins out under the rest.
uniform float patch_scale : hint_range(64.0, 2048.0) = 340.0;
uniform float patch_depth : hint_range(0.0, 1.0) = 0.62;

// =============================================================================
// LIGHT SHAFTS
// =============================================================================

// Brightness of the shafts coming down from the surface.
uniform float shaft_strength : hint_range(0.0, 2.0) = 0.35;

// How fast the shafts sweep past the ground. Between the surface and the riverbed, because that is
// where a shaft of light physically is.
uniform float shaft_parallax : hint_range(0.2, 3.0) = 1.15;

// Lean off vertical, in radians. A slight tilt reads as sunlight entering at an angle; dead vertical
// reads as a curtain.
uniform float shaft_angle : hint_range(-1.0, 1.0) = 0.32;

// Distance between shafts, in GAME pixels, and how hard-edged they are.
uniform float shaft_wavelength : hint_range(32.0, 1024.0) = 128.0;
uniform float shaft_sharpness : hint_range(1.0, 12.0) = 4.0;

// How far down the screen the shafts survive. They enter from the surface above, so they thin out with
// depth rather than reaching the bottom at full strength.
uniform float shaft_reach : hint_range(0.1, 2.0) = 0.85;

// =============================================================================
// WATER COLOUR
// =============================================================================

// How much of the water's own colour has closed in by the corners of the frame.
uniform float absorption : hint_range(0.0, 1.0) = 0.34;

// Darkening at the edges. Pressure and distance, and it pulls the eye to the middle.
uniform float vignette : hint_range(0.0, 1.0) = 0.42;

// How sharply additive light gives way on surfaces that are already bright.
uniform float headroom_falloff : hint_range(0.5, 4.0) = 1.6;

// =============================================================================
// HELPERS
// =============================================================================

// The iterative domain-distortion caustic, after Shadertoy MdlXz8. Each fold pushes the sample point
// around by the sine of where it already is, and the accumulated distance to those moving centres is
// what draws the branching web. It tiles because every wavelength in the loop fits the TAU cell.
//
// The per-fold time offset is the part worth keeping from the original: with one shared time every fold
// moves in lockstep and the web pulses like a heartbeat instead of churning.
float uw_caustic(vec2 world, float time, int folds) {
	vec2 p = mod(world * TAU, TAU) - 250.0;
	vec2 i = p;
	float c = 1.0;

	for (int n = 0; n < folds; n++) {
		float t = time * (1.0 - (3.5 / float(n + 1)));

		i = p + vec2(cos(t - i.x) + sin(t + i.y), sin(t - i.y) + cos(t + i.x));

		// The 0.005 is the original's cell scale. Divisors are floored off zero: the maths tolerates the
		// infinity on desktop, but a NaN here paints the whole screen black on some mobile drivers.
		vec2 d = vec2(p.x / (sin(i.x + t) / 0.005), p.y / (cos(i.y + t) / 0.005));

		c += 1.0 / max(length(d), 0.0001);
	}

	c /= float(folds);
	c = 1.17 - pow(c, 1.4);

	// The eighth power is what turns a soft field into thin bright filaments.
	return clamp(pow(abs(c), 8.0), 0.0, 1.0);
}

// =============================================================================
// SHADERS
// =============================================================================

void fragment() {
	// The surface overhead, which the player swims under.
	vec2 surface = ov_surface(SCREEN_UV, surface_parallax, surface_drift);

	// The riverbed, welded to the terrain. Everything that is LIGHT LANDING ON THE GROUND reads from
	// here, so it stays on the tiles it is lighting instead of sliding across them.
	vec2 bed = ov_surface(SCREEN_UV, 1.0, caustic_drift);

	// Two counter-scrolling trains rather than one. A single train slides the entire frame the same way
	// every frame, which reads as the camera wobbling; crossing two at different rates gives the
	// interference that reads as a surface.
	float phase_a = TAU / refraction_wavelength_a;
	float phase_b = TAU / refraction_wavelength_b;

	float wave_x = sin(surface.y * phase_a + effect_time * refraction_speed)
			+ sin(surface.y * phase_b - effect_time * refraction_speed * 0.7);
	float wave_y = cos(surface.x * phase_a * 0.9 - effect_time * refraction_speed * 0.8)
			+ cos(surface.x * phase_b + effect_time * refraction_speed * 0.55);

	// Authored in game pixels and converted straight to UV, so the bend covers the same number of tiles
	// at every zoom. Faded in with the rest so the world does not lurch on the frame the effect arrives.
	vec2 refraction = ov_game_to_uv(vec2(wave_x, wave_y) * 0.5 * refraction_pixels) * strength;

	vec3 original = texture(screen, SCREEN_UV).rgb;
	vec3 colour = texture(screen, clamp(SCREEN_UV + refraction, vec2(0.0), vec2(1.0))).rgb;

	float caustic = uw_caustic(bed / caustic_scale, effect_time * caustic_speed, caustic_folds);

	// The big stretches of open and shaded water overhead. Two incommensurable sine fields rather than
	// noise: nothing repeats on a distance you can swim across, and it costs two sines.
	float patch_phase = TAU / patch_scale;
	float swell = sin(bed.x * patch_phase) * sin(bed.y * patch_phase * 0.77 + 1.7)
			+ 0.6 * sin((bed.x + bed.y) * patch_phase * 0.41 - 0.9);

	// Resolves to a multiplier between full brightness under open water and `patch_depth` down under the
	// shaded stretches.
	float patch = 1.0 - patch_depth * (0.5 - 0.5 * clamp(swell * 0.7, -1.0, 1.0));

	// Additive light takes the water's hue, lifted toward white so the filaments still read as light
	// rather than as coloured paint.
	vec3 water_light = mix(tint.rgb, vec3(1.0), 0.45);

	colour += water_light * caustic * caustic_strength * patch * ov_headroom(colour, headroom_falloff);

	// Shafts hang between the surface and the bed, and are anchored to the world so they stay in the
	// water rather than following the player around.
	vec2 column = ov_surface(SCREEN_UV, shaft_parallax, surface_drift * 0.5);
	float shaft_axis = column.x * cos(shaft_angle) + column.y * sin(shaft_angle);
	float shafts = sin(shaft_axis * TAU / shaft_wavelength + effect_time * 0.25) * 0.5 + 0.5;

	shafts = pow(shafts, shaft_sharpness);

	// They enter from the surface above, so they fade out on the way down the screen.
	shafts *= clamp(1.0 - SCREEN_UV.y / shaft_reach, 0.0, 1.0);

	colour += water_light * shafts * shaft_strength * patch * ov_headroom(colour, headroom_falloff);

	// The water closing in, gathering toward the corners of the frame.
	float distance_out = smoothstep(0.15, 1.0, ov_radial(SCREEN_UV));

	colour = mix(colour, tint.rgb, distance_out * absorption);
	colour *= 1.0 - distance_out * vignette;

	// One mix carries the whole effect in and out, under the family's shared ceiling. At zero this is
	// the untouched frame, bit for bit.
	COLOR = vec4(mix(original, colour, strength * master_opacity), 1.0);
}
