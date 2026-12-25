shader_type canvas_item;

// An item going under after it was thrown over a hull's side, drawn on the item's own sprite by
// OverboardItem.gd. A waterline crosses the sprite: everything below it is gone, a thin line of foam
// rides on it, and what still shows takes on the water's colour and sways as it goes under.
//
// Worked in the sprite's own pixels rather than in UV. A stacked item's icon is one frame cut from a
// wider sheet, so its UV never spans zero to one and a line placed in UV would land somewhere else.

// Local y of the water's surface, in pixels down from the sprite's centre. Past the bottom edge the item
// is dry, past the top it has gone under.
uniform float waterline = 4096.0;

// How far under the item is, zero dry to one gone. Scales the tint and the sway.
uniform float submerged : hint_range(0.0, 1.0) = 0.0;

// The water the item takes on as it goes, the underwater overlay's own default.
uniform vec4 water_color : source_color = vec4(0.13, 0.42, 0.58, 1.0);

// The most of that colour the item takes on, right at the waterline, and the pixels above it the tint
// thins out over.
uniform float tint_strength : hint_range(0.0, 1.0) = 0.55;
uniform float tint_reach : hint_range(1.0, 16.0) = 6.0;

// The foam riding the waterline, the boat wake's own colour.
uniform vec4 foam_color : source_color = vec4(0.93, 0.98, 1.0, 0.8);

// Pixels the sway shifts a row by at its widest, once the item is all but under, and how fast it runs.
uniform float sway_pixels : hint_range(0.0, 3.0) = 1.0;
uniform float sway_speed : hint_range(0.0, 30.0) = 14.0;

// Radians the sway moves on per row, so the rows ripple rather than slide as one block.
const float SWAY_PER_ROW = 0.9;

varying float local_y;
varying vec4 vertex_tint;

void vertex() {
	// Handed over so the fragment knows its row in the sprite's own pixels, whatever sheet it is cut from.
	local_y = VERTEX.y;
	vertex_tint = COLOR;
}

void fragment() {
	float row = floor(local_y);
	float surface = floor(waterline);

	// Rounded to whole pixels, so the sway moves rows of art rather than smearing them.
	float sway = floor(sin(TIME * sway_speed + row * SWAY_PER_ROW) * sway_pixels * submerged + 0.5);
	vec2 uv = UV + vec2(sway * TEXTURE_PIXEL_SIZE.x, 0.0);
	vec2 beside = vec2(TEXTURE_PIXEL_SIZE.x, 0.0);
	vec4 art = texture(TEXTURE, uv);
	vec4 color = art * vertex_tint;

	// The tint is strongest at the waterline and thins out up the sprite.
	float near = clamp(1.0 - (surface - row) / tint_reach, 0.0, 1.0);

	color.rgb = mix(color.rgb, water_color.rgb, tint_strength * submerged * near);

	// Everything from the surface row down is under water.
	color.a *= step(row, surface - 1.0);

	// Foam on the surface row, wherever the item or a pixel either side of it meets the water.
	float edge = max(art.a, max(texture(TEXTURE, uv - beside).a, texture(TEXTURE, uv + beside).a));
	float foam = step(surface, row) * step(row, surface) * step(0.5, edge);

	COLOR = mix(color, vec4(foam_color.rgb, foam_color.a * vertex_tint.a), foam);
}
