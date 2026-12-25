shader_type canvas_item;

#include "res://shaders/telegraph_common.gdshaderinc"

// Boss-attack telegraph: a half-disc dome for directional slams -- a circle clipped to the
// half-plane the slam faces, so it reads as a shockwave domed out along the swing. The shared
// stack in telegraph_common.gdshaderinc draws every layer; this file supplies the SDF and says
// which way the fill advances. Driven by BossTelegraph.gd.

uniform float radius : hint_range(0.0, 0.5) = 0.44; // dome radius in quad-local units
uniform float rotation = 0.0; // world angle the dome faces, radians (Vector2.angle(): 0 = +X)

void fragment() {
	vec2 offset = UV - 0.5;
	vec2 p = tg_face(offset, rotation);

	// The dome fills radially from the centre of its flat edge out to the rim. Rotation preserves
	// length, so the unrotated offset serves for both the sweep and the grain.
	COLOR = tg_compose(tg_sd_dome(p, radius), length(offset), radius, offset);
}
