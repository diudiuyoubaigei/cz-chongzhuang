shader_type canvas_item;

// Silhouette cast shadow for characters. The shadow sprite shares the character's texture and frame
// grid, and the silhouette is laid onto the ground plane by shearing it: the bottom edge stays pinned at
// the character's feet while the upper edge leans away from the dominant light source.
//
// That shear is an affine transform of the sprite's own quad, so `ShadowCaster` bakes it into the
// layer's Transform2D rather than running it here. Nothing in this shader is per-entity, deliberately:
// every canvas item that writes an `instance uniform` permanently reserves sixteen slots of a global
// buffer capped by GL_MAX_UNIFORM_BLOCK_SIZE, which is 1024 slots, 64 items, on iOS, and past that the
// writes are dropped and the shear corrupts. The opacity rides `self_modulate.a` instead, which arrives
// already folded into COLOR, and the tip fade recovers the height it needs from the frame's own geometry.

// =============================================================================
// SHARED
// =============================================================================

// Base shadow tint. The alpha is the ceiling opacity, before the layer's own opacity and the tip fade
// scale it down.
uniform vec4 shadow_colour : source_color = vec4(0.0, 0.0, 0.0, 0.5);

// How far the shadow fades toward its tip. 0.0 is a flat tint, 1.0 dissolves the far end completely.
uniform float tip_fade : hint_range(0.0, 1.0) = 0.35;

// Height of the fragment above the caster's ground line, in local pixels. ShadowCaster shifts every
// layer's `offset` so that ground line sits at local y zero, which is what makes this a bare negation.
varying float ground_height;

void vertex() {
	ground_height = -VERTEX.y;
}

void fragment() {
	// Height of one animation frame, in pixels. REGION_RECT carries the drawn frame as a normalized slice
	// of the texture, so scaling it back up by the texel size recovers the pixel height, which normalizes
	// the fade so tall and short sprites, whose frame grids differ wildly, dissolve over the same fraction
	// of their own height.
	float frame_height = abs(REGION_RECT.w) / max(TEXTURE_PIXEL_SIZE.y, 0.000001);
	float shadow_height = clamp(ground_height / frame_height, 0.0, 1.0);

	// Only the source alpha matters, a silhouette discards the character's colours entirely. It arrives
	// in COLOR already multiplied by the layer's opacity, which carries both the light's live energy and
	// the fold's crossing fade.
	COLOR = vec4(shadow_colour.rgb, COLOR.a * shadow_colour.a * (1.0 - shadow_height * tip_fade));
}
