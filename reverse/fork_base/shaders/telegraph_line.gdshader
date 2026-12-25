shader_type canvas_item;

#include "res://shaders/telegraph_common.gdshaderinc"

// Boss-attack telegraph: an oriented lane for directional attacks (fire-breath, beam, charge). The
// shared stack in telegraph_common.gdshaderinc draws every layer; this file supplies the SDF and
// says which way the fill advances. Driven by BossTelegraph.gd.
//
// `corner_round` must match CombatConstants.TELEGRAPH_LINE_CORNER_ROUND, which the server applies
// to the same lane when it resolves damage, or the drawn corners and the hit corners disagree.

uniform float length_ : hint_range(0.0, 1.0) = 0.44; // lane length in quad-local units
uniform float width_ : hint_range(0.0, 1.0) = 0.11; // lane width in quad-local units
uniform float corner_round : hint_range(0.0, 1.0) = 0.35; // corner radius as a fraction of the lane half-width
uniform float rotation = 0.0; // world angle the lane points toward, radians (Vector2.angle(): 0 = +X)
uniform vec2 origin = vec2(0.5, 0.5); // sweep start in UV space (the emitter end)

void fragment() {
	vec2 p = tg_face(UV - origin, rotation);

	// The fill sweeps from the emitter end down the lane, so the sweep coordinate is the distance
	// along it.
	COLOR = tg_compose(tg_sd_lane(p, length_, width_, corner_round), p.y, length_, p);
}
