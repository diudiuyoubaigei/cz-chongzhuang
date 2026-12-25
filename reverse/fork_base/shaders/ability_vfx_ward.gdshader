shader_type canvas_item;
render_mode blend_add;

#include "res://shaders/ability_vfx_common.gdshaderinc"

// DEFENSIVE / ARMOUR impact: faceted ward panels snap INWARD onto the caster and lock, the opposite
// motion to every offensive effect in the family. A defensive cooldown that blooms outward reads as
// an attack, which is exactly backwards for the person deciding whether to close distance with you.
//
// Drop-in alternative to ability_vfx.gdshader (same `vfx_color` + `progress` contract). Used by the
// four elemental armours, Turtle Mode and Defensive Stance -- the themed tint is what separates
// them, since the motion is shared.
//
// GL Compatibility safe: pure fragment math, no texture samplers.

void fragment() {
	vec2 p = av_local(UV);
	float r = length(p);
	float fade = av_fade(progress);

	// Outside the inscribed circle the bound below zeroes everything anyway: skip the work.
	// (Nothing in this family uses derivatives, so branching before the math is safe.)
	if (r >= 1.0 || fade <= 0.0) {
		COLOR = vec4(0.0);
	} else {
		float a = av_angle(p);

		// Panels converge from outside the quad onto the ward radius over the first half, then hold.
		// The start radius stays inside the quad's inscribed circle. Beginning further out meant the
		// panels only existed where the quad's CORNERS reached them, drawing a rounded rectangle.
		float closing = smoothstep(0.0, 0.45, progress);
		float shell_r = mix(0.99, 0.78, closing);

		// Facet the ring: six panels with a hairline gap between each, so it reads as plating rather
		// than as another soft circle.
		float facets = 6.0;
		float within = fract(a * facets);
		float seam = smoothstep(0.0, 0.06, within) * smoothstep(1.0, 0.94, within);

		// The panel band itself, thin and hard-edged.
		float band = smoothstep(0.13, 0.0, abs(r - shell_r));
		float panels = band * seam;

		// Inner face: a faint fill behind the plating, weighted to the rim so the ward encloses
		// something without stamping a flat disc over the character it is protecting.
		float face = smoothstep(shell_r, shell_r - 0.30, r) * smoothstep(shell_r - 0.55, shell_r - 0.18, r) * 0.13 * closing;

		// Lock-in flash when the panels seat, brief and centred on the ring.
		float lock = smoothstep(0.06, 0.0, abs(r - shell_r)) * (1.0 - smoothstep(0.4, 0.62, progress)) * smoothstep(0.3, 0.45, progress);

		// Belt and braces: nothing in this shader may draw outside the inscribed circle.
		float intensity = max(max(panels * 0.9, face), lock * 0.85) * fade * av_bound(r);

		// Panel edges and the lock flash lift toward white; the enclosed face keeps the element's tint.
		vec3 rgb = mix(vfx_color.rgb, vec3(1.0), clamp(panels * 0.35 + lock * 0.7, 0.0, 1.0));

		COLOR = vec4(rgb, intensity * vfx_color.a);
	}
}
