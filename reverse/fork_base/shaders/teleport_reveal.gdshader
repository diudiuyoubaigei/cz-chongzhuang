shader_type canvas_item;

// The dissolve a styled teleport plays on a character: it breaks apart into its departure effect and
// builds back up out of its arrival effect, one art pixel at a time.
//
// A line sweeps the character from the feet up. On arrival the pixels below the line are drawn, so the
// character rises out of the burst. On departure the pixels above it are drawn, so the feet go first.
// Each pixel is offset by a little noise, so the line reads as a dissolving edge rather than a wipe,
// and the pixels on that edge glow in the effect's colour.
//
// The sweep runs in world space, so every layer of a paper-doll character shares one line however its
// sprites are offset. A world unit is one art pixel, so flooring the position keeps the 16 px grid.

// How far the sweep has run, 0 at the start and 1 once it has passed the top.
uniform float cut : hint_range(0.0, 1.0) = 0.0;

// Whether the pixels above the line are kept (a departure) rather than those below it (an arrival).
uniform bool keep_above = false;

// The world y of the character's feet, and how tall the sweep is in art pixels.
uniform float foot_y = 0.0;
uniform float height = 32.0;

// How ragged the edge is, in art pixels.
uniform float fringe = 4.0;

// The glow on the dissolving edge.
uniform vec4 edge_colour : source_color = vec4(1.0, 0.85, 0.6, 1.0);

varying vec2 world_position;

void vertex() {
	world_position = (MODEL_MATRIX * vec4(VERTEX, 0.0, 1.0)).xy;
}

// A stable value in [0, 1) per art pixel.
float pixel_noise(vec2 pixel) {
	return fract(sin(dot(pixel, vec2(12.9898, 78.233))) * 43758.5453);
}

void fragment() {
	vec4 colour = texture(TEXTURE, UV) * COLOR;
	vec2 pixel = floor(world_position);

	// Height above the feet, nudged per pixel so the edge breaks up.
	float above = foot_y - pixel.y + pixel_noise(pixel) * fringe;
	float line = cut * (height + fringe);
	float distance_to_edge = keep_above ? above - line : line - above;

	if (distance_to_edge < 0.0) {
		discard;
	}

	// The pixels just inside the edge glow.
	float glow = 1.0 - clamp(distance_to_edge / fringe, 0.0, 1.0);

	COLOR = vec4(mix(colour.rgb, edge_colour.rgb, glow * 0.8), colour.a);
}
