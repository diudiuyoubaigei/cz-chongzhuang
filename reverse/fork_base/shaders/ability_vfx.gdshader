shader_type canvas_item;
render_mode blend_add;

// Expanding impact / AoE shockwave for active abilities. A bright themed ring whose
// radius grows over the effect's life while a soft fill briefly shows the affected
// area; both dissipate as `progress` -> 1. Additive blend gives an energetic "pop".
// Driven by AbilityVfx.gd; sized to the ability's radius and themed by element/branch.

uniform vec4 vfx_color : source_color = vec4(1.0, 0.8, 0.3, 1.0);
uniform float progress : hint_range(0.0, 1.0) = 0.0; // tween 0->1 over the lifetime
uniform float thickness : hint_range(0.0, 0.3) = 0.07; // ring band width
uniform float softness : hint_range(0.0, 0.2) = 0.03; // edge anti-alias
uniform float fill_strength : hint_range(0.0, 1.0) = 0.25; // faint area fill behind the ring

void fragment() {
	float dist = distance(UV, vec2(0.5));
	float radius = progress * 0.5; // expand to the node edge
	float band = thickness * (1.0 + progress); // ring widens as it dissipates

	// Ring: a soft band centered on the growing radius.
	float outer = 1.0 - smoothstep(radius, radius + softness, dist);
	float inner = smoothstep(radius - band, radius - band + softness, dist);
	float ring = outer * inner;

	// Faint filled area inside the ring so the AoE footprint reads for an instant.
	float fill = (1.0 - smoothstep(radius - band, radius, dist)) * fill_strength;

	float fade = 1.0 - progress; // dissipate over life

	COLOR = vec4(vfx_color.rgb, (ring + fill) * fade * vfx_color.a);
}
