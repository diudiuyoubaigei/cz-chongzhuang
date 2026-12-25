shader_type canvas_item;

uniform vec4 line_color : source_color = vec4(1, 1, 0.227451, 1);
uniform float line_thickness : hint_range(0, 10) = 1.0;
uniform bool outline_enabled = true;
// UV.y threshold: upward samples (toward smaller UV.y) are suppressed when UV.y exceeds
// this value. Set to 0.25 on Top sprites (frame 0 of 2x2) to eliminate junction seam
// without suppressing diagonals across the full sprite. Default 1.0 = no suppression.
uniform float suppress_upper_y : hint_range(0, 1) = 1.0;
// UV.y threshold: downward samples (toward larger UV.y) are suppressed when UV.y falls
// below this value. Set to 0.75 on Bottom sprites (frame 2 of 2x2) for the same reason.
// Default 0.0 = no suppression.
uniform float suppress_lower_y : hint_range(0, 1) = 0.0;

// Pixels below this alpha are treated as transparent, shadows and soft edges are excluded.
// Default 192/255 works for most sprites; lower values (e.g. 128/255) suit water/translucent sprites.
uniform float alpha_threshold : hint_range(0, 1) = 0.75294;

void fragment() {
	vec4 color = texture(TEXTURE, UV);

	if (!outline_enabled) {
		COLOR = color;
	} else {
		vec2 size = TEXTURE_PIXEL_SIZE * line_thickness;
		float outline = 0.0;

		// Left and right: always sampled.
		outline += step(alpha_threshold, texture(TEXTURE, UV + vec2(-size.x, 0.0)).a);
		outline += step(alpha_threshold, texture(TEXTURE, UV + vec2(size.x, 0.0)).a);

		// Upward samples: suppressed below the suppress_upper_y threshold.
		if (UV.y <= suppress_upper_y) {
			outline += step(alpha_threshold, texture(TEXTURE, UV + vec2(0.0, -size.y)).a);
			outline += step(alpha_threshold, texture(TEXTURE, UV + vec2(-size.x, -size.y)).a);
			outline += step(alpha_threshold, texture(TEXTURE, UV + vec2(size.x, -size.y)).a);
		}

		// Downward samples: suppressed above the suppress_lower_y threshold.
		if (UV.y >= suppress_lower_y) {
			outline += step(alpha_threshold, texture(TEXTURE, UV + vec2(0.0, size.y)).a);
			outline += step(alpha_threshold, texture(TEXTURE, UV + vec2(-size.x, size.y)).a);
			outline += step(alpha_threshold, texture(TEXTURE, UV + vec2(size.x, size.y)).a);
		}

		outline = min(outline, 1.0);

		// Draw outline only on pixels that are below the threshold (transparent/shadow pixels).
		COLOR = mix(color, line_color, outline * (1.0 - step(alpha_threshold, color.a)));
	}
}
