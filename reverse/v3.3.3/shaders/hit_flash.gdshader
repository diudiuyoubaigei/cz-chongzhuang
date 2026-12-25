shader_type canvas_item;

uniform float flash_intensity : hint_range(0, 1) = 0.0;
uniform vec4 flash_color : source_color = vec4(1.0, 0.2, 0.2, 1.0);

// Chromatic aberration pulse driven alongside the flash for hit impact feel.
uniform float chromatic_intensity : hint_range(0, 1) = 0.0;
uniform vec2 chromatic_direction = vec2(1.0, 0.0);

void fragment() {
	vec4 color = texture(TEXTURE, UV);

	// Split RGB channels opposite the hit direction for a kinetic "punch" read.
	if (chromatic_intensity > 0.001) {
		vec2 offset = chromatic_direction * chromatic_intensity * 0.02;
		float r = texture(TEXTURE, UV - offset).r;
		float b = texture(TEXTURE, UV + offset).b;
		color.rgb = vec3(r, color.g, b);
	}

	COLOR = vec4(mix(color.rgb, flash_color.rgb, flash_intensity), color.a);
}
