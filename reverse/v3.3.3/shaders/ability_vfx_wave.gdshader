shader_type canvas_item;
render_mode blend_add;

#include "res://shaders/ability_vfx_common.gdshaderinc"

// DIRECTIONAL SWEEP: a crescent wave that travels outward along `rotation`, thinning and fading as
// it goes, with a few trailing streaks raked behind it. Built for melee cleaves, where the attack is
// one swing through an arc rather than a set of separate hits -- spawning a slash sprite per victim
// read as scattered debris instead of a single stroke.
//
// This is the one style in the family that needs a facing, so it declares the shared `vfx_color` +
// `progress` contract plus a `rotation` the driver sets from the cast direction.
//
// GL Compatibility safe: pure fragment math, no texture samplers.

uniform float rotation = 0.0; // world angle the sweep travels toward, radians (Vector2.angle(): 0 = +X)
uniform float spread : hint_range(0.1, 1.0) = 0.62; // how much of the forward arc the crescent covers

void fragment() {
	vec2 p = av_local(UV);
	float r = length(p);
	float fade = av_fade(progress);

	// Quad corners and the spent tail contribute nothing: skip the work for them.
	// (Nothing in this family uses derivatives, so branching before the math is safe.)
	if (r >= 1.0 || fade <= 0.0) {
		COLOR = vec4(0.0);
	} else {
		// Rotate so the sweep travels along local +Y.
		float a = 1.5707963 - rotation;
		float c = cos(a);
		float s = sin(a);
		vec2 q = vec2(p.x * c - p.y * s, p.x * s + p.y * c);

		// Forward cosine: 1 straight ahead, 0 at the flanks, negative behind. Gating on it keeps the
		// whole effect in front of the caster so the swing has an unmistakable direction.
		float forward = q.y / max(r, 0.0001);
		float wedge = smoothstep(1.0 - spread, 1.0 - spread * 0.35, forward);

		// The crescent itself: a band riding outward, thinning as it expands so the stroke tapers.
		float front = progress * 0.95;
		float thickness = mix(0.30, 0.12, progress);
		float band = smoothstep(thickness, 0.0, abs(r - front));

		float wave = band * wedge;

		// Streaks raked behind the crest, following the same arc so they read as the swing's wake.
		float rake = fract(av_angle(q) * 9.0);
		float streak = smoothstep(0.34, 0.0, abs(rake - 0.5));
		streak *= smoothstep(front, front - 0.42, r) * smoothstep(front - 0.6, front - 0.36, r);
		streak *= wedge * 0.45;

		// Contact flare at the origin for the first instant, so the swing has a point of departure.
		float flare = smoothstep(0.26, 0.0, r) * (1.0 - smoothstep(0.0, 0.22, progress)) * 0.8;

		float intensity = max(max(wave * 0.95, streak), flare) * fade * av_bound(r);

		// The crest runs hottest; the wake keeps the branch tint.
		vec3 rgb = mix(vfx_color.rgb, vec3(1.0), clamp(wave * 0.45 + flare * 0.6, 0.0, 1.0));

		COLOR = vec4(rgb, intensity * vfx_color.a);
	}
}
