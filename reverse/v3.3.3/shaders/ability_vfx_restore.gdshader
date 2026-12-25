shader_type canvas_item;
render_mode blend_add;

#include "res://shaders/ability_vfx_common.gdshaderinc"

// HEALING / RESTORATION impact: motes rise and gather rather than blast outward, under a soft
// ascending column of light. Restoration is the one effect family that must NOT read as an impact,
// because an expanding shockwave is the universal language for "you were just hit" -- a party heal
// drawn that way makes players flinch and dodge. Everything here moves UP and INWARD instead.
//
// Drop-in alternative to ability_vfx.gdshader (same `vfx_color` + `progress` contract). Used by
// Inner Flame and Eternal Vigil.
//
// GL Compatibility safe: pure fragment math, no texture samplers.

void fragment() {
	vec2 p = av_local(UV);
	float r = length(p);
	float fade = av_fade(progress);

	// Quad corners and the settled tail contribute nothing: skip the mote lattice for them.
	// (Nothing in this family uses derivatives, so branching before the math is safe.)
	if (r >= 1.0 || fade <= 0.0) {
		COLOR = vec4(0.0);
	} else {
		// Motes rising and converging: the drift lifts them, and MAGNIFYING the sample space as
		// progress runs pulls their apparent paths inward. (Shrinking it, the previous sign, pushed
		// them outward -- exactly the blast motion a heal must not have.)
		vec2 gather = (UV - 0.5) * (1.0 + progress * 0.45) + 0.5;
		float motes = av_motes(gather, vec2(0.0, progress * 0.7), 12.0, 0.60, 0.15);

		// Confine them to a disc that closes gently, so the gather reads as deliberate.
		motes *= smoothstep(1.0, 0.15, r);

		// Motes fade in and out rather than popping, since nothing here should feel like a strike.
		motes *= smoothstep(0.0, 0.2, progress);

		// A soft bloom lifting off the ground: it starts low and rises as the heal lands. Kept
		// radial rather than a vertical band: a straight column reads as a rectangle against a
		// square quad, which is exactly what it looked like.
		float lift = length(vec2(p.x * 1.7, (p.y - 0.25 + progress * 0.5) * 1.1));
		float column = smoothstep(0.75, 0.0, lift) * 0.22 * smoothstep(0.0, 0.2, progress);

		// A low ring hugging the ground marks the radius that was actually healed, so the player can
		// still read who was covered -- without it the effect is pretty but carries no information.
		float ring_r = 0.9;
		float ring = smoothstep(0.06, 0.0, abs(r - ring_r)) * 0.5 * smoothstep(0.0, 0.25, progress);

		float intensity = max(max(motes * 0.95, column), ring) * fade;

		// Mote cores lift toward white so they sparkle against the themed tint.
		vec3 rgb = mix(vfx_color.rgb, vec3(1.0, 1.0, 0.92), clamp(motes * 0.55, 0.0, 1.0));

		COLOR = vec4(rgb, intensity * vfx_color.a);
	}
}
