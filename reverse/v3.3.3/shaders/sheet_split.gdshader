shader_type canvas_item;

// Splits each frame of a sprite sheet at a row, so the part above the row and the part below it can be
// placed apart without touching the drawing.
//
// Two uses, both of approved pixel art that must stay byte for byte as drawn:
//
//   1. An over-head mark (a buff's heart, candle, link or pennant) shares its strip with what the buff
//      draws round the body. When a character carries several, each strip moves only its mark sideways,
//      so the marks stand side by side over the head instead of on one spot.
//   2. A burst that leaves a mark on the floor (Conflagration's scorch) draws it in the rows below the
//      body. The copy that rides the victim hides those rows, and a copy left where the blow landed shows
//      only them.
//
// The shift moves whole texels, and the frame is sampled at its own texel centres, so the art is moved,
// never resampled.

uniform vec2 frame_grid = vec2(1.0, 1.0); // the sheet's columns and rows, as the sprite's hframes and vframes
uniform float cut_row = 0.0; // frame-local row where the lower part starts; rows above it are the upper part
uniform float upper_shift = 0.0; // texels the upper part is drawn moved to the right (negative: left)
uniform bool upper_visible = true;
uniform bool lower_visible = true;

varying vec4 tint;

void vertex() {
	// The modulate the sprite draws with, kept apart from the texel read below.
	tint = COLOR;
}

void fragment() {
	vec2 frame_size = 1.0 / (TEXTURE_PIXEL_SIZE * frame_grid);
	vec2 cell = floor(UV * frame_grid);
	vec2 texel = floor((UV * frame_grid - cell) * frame_size);
	bool upper = texel.y < cut_row;

	// The upper part reads from the texel the shift moved here; the lower part stays where it was drawn.
	vec2 source = upper ? texel - vec2(upper_shift, 0.0) : texel;
	bool shown = upper ? upper_visible : lower_visible;

	if (!shown || source.x < 0.0 || source.x >= frame_size.x) {
		COLOR = vec4(0.0);
	} else {
		COLOR = texture(TEXTURE, (cell + (source + 0.5) / frame_size) / frame_grid) * tint;
	}
}
