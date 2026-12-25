shader_type canvas_item;

// Tints whatever the node draws with a two-colour gradient. `color_left` is where the axis starts and
// `color_right` where it ends: the left and right edges across, the top and bottom edges down.
uniform int axis : hint_enum("Across", "Down") = 0;
uniform vec4 color_left : source_color = vec4(1.0, 1.0, 1.0, 1.0);
uniform vec4 color_right : source_color = vec4(1.0, 1.0, 1.0, 1.0);

void fragment() {
	// Down runs the colours from the top edge to the bottom one, which is how a profile banner fades.
	float along = axis == 1 ? UV.y : UV.x;
	vec4 tint = mix(color_left, color_right, along);
	COLOR *= tint;
}
