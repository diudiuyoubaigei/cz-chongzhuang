shader_type canvas_item;

#include "res://shaders/telegraph_common.gdshaderinc"

// Boss-attack telegraph: a sector danger zone for frontal sweeps (cleave / dodge-behind), apex at
// the quad centre. The shared stack in telegraph_common.gdshaderinc draws every layer; this file
// supplies the SDF and says which way the fill advances. Driven by BossTelegraph.gd.

uniform float radius : hint_range(0.0, 0.5) = 0.44; // sector radius in quad-local units
uniform float half_angle : hint_range(0.0, 3.1416) = 0.6; // half the cone's angular width, radians
uniform float rotation = 0.0; // world angle the cone points toward, radians (Vector2.angle(): 0 = +X)

void fragment() {
	vec2 offset = UV - 0.5;
	vec2 p = tg_face(offset, rotation);
	vec2 sc = vec2(sin(half_angle), cos(half_angle));

	// The fill sweeps from the apex outward, so the sweep coordinate is the distance from it.
	// Rotation preserves length, so the unrotated offset serves for both the sweep and the grain.
	COLOR = tg_compose(tg_sd_pie(p, sc, radius), length(offset), radius, offset);
}
