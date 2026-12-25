shader_type canvas_item;

// Composites the shadow mask over the world in a single draw, whatever the caster count.
//
// The mask carries binary coverage in alpha and per-caster darkness in red, so this resolves to one flat
// shadow colour at the right opacity without knowing how many silhouettes contributed to it.

// Colour every shadow resolves to.
uniform vec3 shadow_tint : source_color = vec3(0.0, 0.0, 0.0);

// Ceiling opacity, matching the `shadow_colour` alpha the in-world silhouette material uses so masked
// and unmasked casters land on the same darkness.
uniform float ceiling : hint_range(0.0, 1.0) = 0.5;

void fragment() {
	vec4 mask = texture(TEXTURE, UV);

	COLOR = vec4(shadow_tint, mask.a * mask.r * ceiling);
}
