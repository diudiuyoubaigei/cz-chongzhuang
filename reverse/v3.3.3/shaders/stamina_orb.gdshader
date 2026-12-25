shader_type canvas_item;

uniform float threshold;

void fragment() {
	if (COLOR.a > threshold)
		COLOR.a = 1.0;
	else
		COLOR.a = 0.0;
}
