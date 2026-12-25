shader_type canvas_item;

// Draws a silhouette into the shared shadow mask, for casters whose layers overlap each other.
//
// Alpha is binary coverage and the RED channel carries how dark this caster's shadow should be. Because
// every layer writes fully opaque alpha, overlapping layers cannot compound the way translucent ones do
// The banding that would otherwise darken a player's shadow over the torso but not over bare arms is
// structurally impossible here. Where two casters overlap the later draw wins rather than the darker,
// which is invisible in practice.
//
// The shear is applied to the layer's Transform2D by `ShadowCaster`, exactly as it is for
// character_shadow.gdshader; only the output differs.

// =============================================================================
// SHARED
// =============================================================================

// How far the shadow fades toward its tip.
uniform float tip_fade : hint_range(0.0, 1.0) = 0.35;

// Source alpha below this counts as empty. Pixel art has hard edges, so a hard cut stops semi-opaque
// rims from blending where two layers meet.
uniform float coverage_threshold : hint_range(0.0, 1.0) = 0.5;

// Height of the fragment above the caster's ground line, in local pixels. See
// character_shadow.gdshader.
varying float ground_height;

void vertex() {
	ground_height = -VERTEX.y;
}

void fragment() {
	float coverage = texture(TEXTURE, UV).a;

	// Frame height in pixels, recovered from the drawn region. See character_shadow.gdshader.
	float frame_height = abs(REGION_RECT.w) / max(TEXTURE_PIXEL_SIZE.y, 0.000001);
	float shadow_height = clamp(ground_height / frame_height, 0.0, 1.0);

	// COLOR.a arrives as the layer's opacity multiplied by that source alpha. Dividing the alpha back out
	// leaves the opacity on its own, so a semi-opaque rim pixel that survives the coverage cut is written
	// as dark as the solid interior rather than banding against it.
	float strength = COLOR.a / max(coverage, 0.001);

	// The tip fade rides the darkness channel rather than the alpha, so fading never reintroduces the
	// partial-alpha overlap that compounds.
	COLOR = vec4(strength * (1.0 - shadow_height * tip_fade), 0.0, 0.0, step(coverage_threshold, coverage));
}
