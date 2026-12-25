shader_type canvas_item;
render_mode blend_add;

#include "res://shaders/ability_vfx_common.gdshaderinc"

// AIR ability impact: curved gust arcs sweep around the point of contact, spiralling outward and
// stretching as they go, with debris motes carried along the same rotation. Air is the one element
// with an obvious direction of travel, so the whole effect rotates rather than expanding evenly.
// Drop-in alternative to ability_vfx.gdshader (same `vfx_color` + `progress` contract). Used by
// Cyclone and Wind Armour.
//
// GL Compatibility safe: pure fragment math, no texture samplers.

void fragment() {
	vec2 p = av_local(UV);
	float r = length(p);
	float fade = av_fade(progress);

	// Quad corners and the blown-out tail contribute nothing: skip the noise stack for them.
	// (Nothing in this family uses derivatives, so branching before the math is safe.)
	if (r >= 1.0 || fade <= 0.0) {
		COLOR = vec4(0.0);
	} else {
		// Spiral: shearing the angle by the radius turns straight spokes into curved gust arcs, and
		// advancing the shear with `progress` makes the whole thing rotate as it opens out.
		float swirl = av_angle(p) + r * 0.55 - progress * 0.85;
		float a = fract(swirl);

		// Four arcs, each tapering toward its trailing end so the gust reads as travelling.
		float arcs = 4.0;
		float segment = floor(a * arcs);
		float within = fract(a * arcs);
		float lead = av_hash1(segment) * 0.3;

		float width = (0.24 + lead) * mix(0.4, 1.0, smoothstep(0.05, 0.8, within));
		float band = smoothstep(width, 0.0, abs(within - 0.5));

		// Confine the arcs to an expanding annulus so they read as a gust front, not a pinwheel.
		// The front stops short of the inscribed circle so it never flattens against the quad edge.
		float front = progress * 0.95;
		float shell = smoothstep(front, front - 0.42, r) * smoothstep(front - 0.68, front - 0.4, r);
		float gust = band * shell;

		// Debris caught in the rotation, sparser and slower than the arcs themselves.
		float debris = av_motes(UV, vec2(progress * 0.3, -progress * 0.18), 10.0, 0.72, 0.11);
		debris *= av_bound(r) * smoothstep(0.05, 0.3, progress);

		float intensity = max(gust * 0.9, debris * 0.8) * fade;

		// Air is pale by nature; lift the arc cores toward white so they still read over bright ground.
		vec3 rgb = mix(vfx_color.rgb, vec3(1.0), clamp(gust * 0.4 + debris * 0.55, 0.0, 1.0));

		COLOR = vec4(rgb, intensity * vfx_color.a);
	}
}
