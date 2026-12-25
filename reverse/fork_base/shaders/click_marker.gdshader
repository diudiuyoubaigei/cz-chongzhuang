shader_type canvas_item;

// Pixel-art click-to-move destination marker: a quantized hollow ring with a center dot, drawn
// procedurally with no sprite art. `pop` scales it in on spawn, a gentle pulse keeps it alive while
// the player walks, and `fade` takes it out on arrival. Applied to a ColorRect in click_marker.tscn;
// mirrors charge_ring.gdshader's SDF approach but quantizes UV to a pixel grid for the retro look.

uniform vec4 marker_color : source_color = vec4(0.45, 0.85, 1.0, 1.0); // tint, recolored per intent
uniform float ring_radius : hint_range(0.0, 1.0) = 0.66; // outer edge of the ring band
uniform float ring_thickness : hint_range(0.02, 0.5) = 0.07; // band width inward from ring_radius
uniform float dot_radius : hint_range(0.0, 0.4) = 0.12; // filled centre dot
uniform float pop : hint_range(0.0, 1.0) = 1.0; // 0 = collapsed (spawn), 1 = full size
uniform float fade : hint_range(0.0, 1.0) = 1.0; // global alpha multiplier (fade-out on arrival)
uniform float pulse_amount : hint_range(0.0, 0.3) = 0.06; // breathing amplitude
uniform float pulse_speed = 5.0;
uniform float pixels : hint_range(8.0, 128.0) = 30.0; // quantization grid (pixel-art steps)

void fragment() {
	// Quantize UV to a coarse pixel grid so the circle stair-steps like hand-placed pixels.
	vec2 uv = (floor(UV * pixels) + 0.5) / pixels - 0.5;
	float dist = length(uv) * 2.0; // 0 at centre, ~1 at edge

	// Spawn pop (0.4x -> 1x) and a gentle breathing pulse both scale the radii.
	float scale = mix(0.4, 1.0, pop) * (1.0 + pulse_amount * sin(TIME * pulse_speed));

	float outer = ring_radius * scale;
	float inner = (ring_radius - ring_thickness) * scale;
	float dot = dot_radius * scale;

	// Crisp on/off cells (no anti-aliasing) so the quantized grid reads as pixel art.
	float ring = step(inner, dist) * (1.0 - step(outer, dist));
	float center = 1.0 - step(dot, dist);
	float shape = clamp(ring + center, 0.0, 1.0);

	COLOR = vec4(marker_color.rgb, marker_color.a * shape * fade);
}
