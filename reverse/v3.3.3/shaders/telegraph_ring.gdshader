shader_type canvas_item;

#include "res://shaders/telegraph_common.gdshaderinc"

// Boss-attack telegraph: an annulus danger zone for "flee to the gap" mechanics. The shared stack
// in telegraph_common.gdshaderinc draws every layer; this file supplies the SDF and says which way
// the fill advances. Driven by BossTelegraph.gd.

uniform float inner_radius : hint_range(0.0, 0.5) = 0.22; // edge of the hollow safe centre
uniform float outer_radius : hint_range(0.0, 0.5) = 0.44; // outer rim of the ring band

void fragment() {
	vec2 p = UV - 0.5;

	// The fill closes from the outer rim inward, so the sweep runs backwards along the radius and
	// stops at the band's inner edge -- the safe centre is never swept.
	float sweep = outer_radius - length(p);
	float span = outer_radius - inner_radius;

	COLOR = tg_compose(tg_sd_ring(p, inner_radius, outer_radius), sweep, span, p);
}
