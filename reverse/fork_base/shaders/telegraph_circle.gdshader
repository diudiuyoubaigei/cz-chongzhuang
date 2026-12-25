shader_type canvas_item;

#include "res://shaders/telegraph_common.gdshaderinc"

// Boss-attack telegraph: a disc danger zone. The shared stack in telegraph_common.gdshaderinc
// draws every layer; this file supplies the SDF and says which way the fill advances.
// Driven by BossTelegraph.gd.

uniform float radius : hint_range(0.0, 0.5) = 0.44; // disc radius in quad-local units (0.5 = quad edge)

void fragment() {
	vec2 p = UV - 0.5;

	// The fill grows from the centre out, so the sweep coordinate is just the radius.
	COLOR = tg_compose(tg_sd_circle(p, radius), length(p), radius, p);
}
