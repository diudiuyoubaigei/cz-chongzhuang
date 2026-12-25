shader_type canvas_item;
render_mode blend_add;

#include "res://shaders/ability_vfx_common.gdshaderinc"

// WATER / ICE ability impact: crystalline shards spike outward from the point of contact and hold,
// rather than expanding and fading like a shockwave -- ice should read as something that FORMED.
// A frost bloom creeps out beneath them and glittering motes settle after. Drop-in alternative to
// ability_vfx.gdshader (same `vfx_color` + `progress` contract). Used by Cryostasis and Frost Armour.
//
// GL Compatibility safe: pure fragment math, no texture samplers.

void fragment() {
	vec2 p = av_local(UV);
	float r = length(p);
	float fade = av_fade(progress);

	// Quad corners and the melted-out tail contribute nothing: skip the noise stack for them.
	// (Nothing in this family uses derivatives, so branching before the math is safe.)
	if (r >= 1.0 || fade <= 0.0) {
		COLOR = vec4(0.0);
	} else {
		float a = av_angle(p);

		// Shards: chunky spikes at hashed angles, each with its own length. They snap out over the
		// first quarter of the life and then simply hold, which sells "frozen" over "exploded".
		float spokes = 7.0;
		float segment = floor(a * spokes);
		float jitter = (av_hash1(segment) - 0.5) * 0.5;
		float within = fract(a * spokes + jitter);

		// Reach is capped short of the inscribed circle so no tip ever clips flat on the quad edge.
		float reach = mix(0.42, 0.92, av_hash1(segment + 3.7)) * smoothstep(0.0, 0.22, progress);

		// True sideways distance from the spoke's centre line (angular span scaled back to local
		// units by r), so shards carry real width at the base and taper to a point -- measuring in
		// raw angle made them thin into scratches, with the longest pair reading as one big needle.
		float arc = abs(within - 0.5) * (6.2831853 / spokes) * r;
		float half_width = 0.11 * (1.0 - r / max(reach, 0.001));

		float shard = smoothstep(half_width, half_width * 0.62, arc) * step(r, reach);

		// Bright spine down each shard so it reads faceted rather than as a flat wedge.
		shard = max(shard * 0.72, smoothstep(half_width * 0.4, 0.0, arc) * step(r, reach));

		// Frost bloom creeping out under the shards, eroded so its edge is crystalline not circular.
		// POSITION-space noise: angle-space noise seams at the atan wrap.
		float bloom_edge = progress * 0.8 * (0.75 + 0.35 * av_fbm(p * 3.1));
		float bloom = smoothstep(bloom_edge, bloom_edge - 0.35, r) * 0.55;

		// Glitter settling in the second half.
		float glitter = av_motes(UV, vec2(0.0, -progress * 0.12), 14.0, 0.78, 0.10);
		glitter *= smoothstep(0.9, 0.2, r) * smoothstep(0.25, 0.7, progress);

		float core = smoothstep(0.30, 0.0, r) * (1.0 - smoothstep(0.0, 0.28, progress));

		float intensity = max(max(shard * 0.95, bloom), max(glitter * 0.85, core)) * fade;

		// Shard edges and glitter read as near-white ice; the bloom keeps the themed tint.
		vec3 rgb = mix(vfx_color.rgb, vec3(0.92, 0.98, 1.0), clamp(shard * 0.55 + glitter * 0.8 + core * 0.6, 0.0, 1.0));

		COLOR = vec4(rgb, intensity * vfx_color.a);
	}
}
