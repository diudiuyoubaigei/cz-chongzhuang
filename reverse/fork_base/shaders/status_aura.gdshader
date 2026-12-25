shader_type canvas_item;

// Soft radial status aura drawn BEHIND a character (z_index -1), themed and pulsed
// per active ability effect. Does not sample the character texture (so it is safe
// on animated sprite-sheets) and does not touch the sprite's hit_flash material.
// Brightest near the body, fading to the edges; the pulse makes it breathe.

uniform vec4 aura_color : source_color = vec4(1.0, 0.3, 0.3, 0.9);
uniform float intensity : hint_range(0.0, 1.0) = 0.85;
uniform float pulse_speed = 4.0;
uniform float pulse_depth : hint_range(0.0, 1.0) = 0.35; // how strongly the pulse dims/brightens
uniform float inner : hint_range(0.0, 1.0) = 0.12; // solid-ish core radius
uniform float outer : hint_range(0.0, 1.0) = 1.0; // fade-out radius

void fragment() {
	vec2 uv = UV - 0.5;
	float dist = length(uv) * 2.0; // 0 at center, ~1 at edge

	// Soft halo: full near the core, fading to 0 by `outer`.
	float halo = 1.0 - smoothstep(inner, outer, dist);

	// Breathing pulse.
	float pulse = 1.0 - pulse_depth + pulse_depth * (0.5 + 0.5 * sin(TIME * pulse_speed));

	float alpha = halo * intensity * pulse * aura_color.a;

	COLOR = vec4(aura_color.rgb, alpha);
}
