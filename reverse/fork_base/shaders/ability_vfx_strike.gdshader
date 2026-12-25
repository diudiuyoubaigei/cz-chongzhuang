shader_type canvas_item;
render_mode blend_add;

#include "res://shaders/ability_vfx_common.gdshaderinc"

// SINGLE-TARGET STRIKE impact: a hard cross-flash with radial speed lines punching out from it,
// front-loaded so almost all of it happens in the first few frames. Built for the abilities that
// land one decisive hit -- Execute, Pinning Shot, Hunter's Mark -- which previously showed nothing
// at all despite being among the heaviest single hits in the game.
//
// Deliberately shorter-lived and higher-contrast than the elemental impacts: a finisher should read
// as a punctuation mark, not as a lingering area effect.
//
// GL Compatibility safe: pure fragment math, no texture samplers.

void fragment() {
	vec2 p = av_local(UV);
	float r = length(p);
	float fade = av_fade(progress);

	// Quad corners and the spent tail contribute nothing: skip the work for them.
	// (Nothing in this family uses derivatives, so branching before the math is safe.)
	if (r >= 1.0 || fade <= 0.0) {
		COLOR = vec4(0.0);
	} else {
		// Front-loaded envelope: this whole effect is essentially over by 60% of the tween.
		float snap = 1.0 - smoothstep(0.0, 0.6, progress);

		// Cross flash: two tapering blades through the centre, the horizontal one longer so the hit
		// has an axis instead of reading as a symmetrical star.
		float blade_h = smoothstep(0.16 * (1.0 - r), 0.0, abs(p.y)) * smoothstep(1.0, 0.1, abs(p.x));
		float blade_v = smoothstep(0.10 * (1.0 - r), 0.0, abs(p.x)) * smoothstep(0.7, 0.1, abs(p.y));

		// Bound the blades to a disc. Without this they run out into the quad's corners and the
		// flash reads as a hard rectangle rather than a strike.
		float cross = max(blade_h, blade_v) * snap * smoothstep(1.0, 0.45, r);

		// Speed lines: thin spokes at hashed angles racing outward ahead of the flash. Their reach
		// barely overshoots the inscribed circle, and only once the fade has already killed them --
		// at the old 1.15 they were still alive while clipping square against the quad edge.
		float spokes = 12.0;
		float a = av_angle(p);
		float segment = floor(a * spokes);
		float within = fract(a * spokes);
		float jitter = av_hash1(segment);

		float reach = progress * 1.05;
		float line = smoothstep(0.09, 0.0, abs(within - 0.5)) * step(0.35, jitter);
		line *= smoothstep(reach, reach - 0.3, r) * smoothstep(reach - 0.55, reach - 0.25, r);

		// Impact core, the brightest and briefest element.
		float core = smoothstep(0.22, 0.0, r) * (1.0 - smoothstep(0.0, 0.22, progress));

		float intensity = max(max(cross * 0.9, line * 0.75), core) * fade;

		// Heavily whitened: a decisive hit should momentarily blow out rather than stay tinted.
		vec3 rgb = mix(vfx_color.rgb, vec3(1.0), clamp(core * 0.9 + cross * 0.5, 0.0, 1.0));

		COLOR = vec4(rgb, intensity * vfx_color.a);
	}
}
