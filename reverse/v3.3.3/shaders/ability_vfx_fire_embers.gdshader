shader_type canvas_item;
render_mode blend_add;

#include "res://shaders/ability_vfx_common.gdshaderinc"

// FIRE ability impact: a turbulent flame front blooms outward while embers peel off it and drift
// upward, over a hot core that collapses almost immediately. Drop-in alternative to
// ability_vfx.gdshader -- same `vfx_color` + `progress` contract, so AbilityVfx swaps it in by
// style key alone. Used by Conflagration and the Fire armour.
//
// GL Compatibility safe: pure fragment math, no texture samplers.

void fragment() {
	vec2 p = av_local(UV);
	float r = length(p);
	float fade = av_fade(progress);

	// Quad corners and the burnt-out tail contribute nothing: skip the noise stack for them.
	// (Nothing in this family uses derivatives, so branching before the math is safe.)
	if (r >= 1.0 || fade <= 0.0) {
		COLOR = vec4(0.0);
	} else {
		// Flame front: an expanding ring whose radius is chewed up by turbulence, so the fire has a
		// ragged edge instead of the perfect circle the generic shockwave draws. Sampled in POSITION
		// space, not angle -- angle-space noise seams at the atan wrap -- and drifted so flames lick
		// upward. The bound soft-clips the ragged crest at the inscribed circle, so the front can
		// brush the full AoE radius without ever flattening square against the quad edges.
		float turbulence = av_fbm(p * 2.4 + vec2(0.0, TIME * 1.1));
		float edge = progress * (0.78 + 0.32 * turbulence);

		float flame = smoothstep(edge, edge - 0.18, r) * smoothstep(edge - 0.52, edge - 0.24, r) * av_bound(r);

		// Texture the band with the same turbulence so it reads as fire, not as a smooth donut.
		flame *= 0.55 + 0.45 * turbulence;

		// Embers peeling off the front and drifting up. They start at the burst and thin out with it.
		float embers = av_motes(UV, vec2(0.0, progress * 0.55), 11.0, 0.62, 0.14);
		embers *= av_bound(r) * smoothstep(0.0, 0.25, progress);

		// Hot core, gone within the first third.
		float core = smoothstep(0.42, 0.0, r) * (1.0 - smoothstep(0.0, 0.32, progress));

		float intensity = max(max(flame * 0.95, embers * 0.9), core) * fade;

		// Fire runs hotter toward its centre and toward the embers: push those to near-white so the
		// effect has internal temperature rather than one flat orange.
		vec3 rgb = mix(vfx_color.rgb, vec3(1.0, 0.95, 0.75), clamp(core * 0.8 + embers * 0.6 + flame * 0.2, 0.0, 1.0));

		COLOR = vec4(rgb, intensity * vfx_color.a);
	}
}
