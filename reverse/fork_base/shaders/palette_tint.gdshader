shader_type canvas_item;

// Recolours a pixel art sprite by replacing the hue of its own shading ramp, keeping the ramp.
//
// Measured off small_boat_hull.png (10 colours, 63776 opaque pixels) and small_boat_mast.png (12
// colours, 12441). Three things in that data decide everything below.
//
//   Hue cannot band this art. The hull is one wood ramp running 0.899 to 0.066, wrapping through
//   zero, so a hue split cuts a plank in two and paints the halves differently. Hue is a mask here,
//   never a divider.
//
//   The hull carries water. #a6f0ff, #76c2e2 and #40a3ce are the wake, 4287 pixels of it at hue
//   0.528 to 0.550, and they sit at value 0.808 to 1.000 where the outline floor cannot reach them.
//   Only their hue tells them apart from wood, so the mask is a window around the material's own
//   hue: everything within it is the hull, everything outside is something else the art drew.
//
//   The shading lives in saturation as much as in value. The hull ramp moves 0.359 to 0.659 in
//   saturation while it moves 0.251 to 0.910 in value. Replacing saturation with the paint's single
//   figure, which is what this shader used to do, flattened a six step ramp to one saturation and
//   left only the value ramp behind. That is the whole of why a painted hull read as flat.
//
// So the paint says where the ramp sits and the art keeps saying how wide it is. Saturation is the
// paint's, plus this pixel's own distance from the sheet's mid tone; value is the art's, pivoted
// about that same mid tone so it can be deepened or flattened without moving the midpoint.

// The colour the sprite is painted. Alpha is unused; the picker hands a solid colour.
uniform vec4 tint_primary : source_color = vec4(1.0, 1.0, 1.0, 1.0);

/*
 * The hue family the sprite's own material sits in, and how far round the wheel still counts as it.
 * The default is the wood ramp's centre. Anything further out is something else the art drew, like
 * the hull's water, and is left exactly as authored.
 *
 * Wood reaches 0.12 from the centre and the water sits 0.43 away, so the default has room either
 * side of it without the two ever meeting.
 */

uniform float material_hue : hint_range(0.0, 1.0) = 0.98;
uniform float material_hue_range : hint_range(0.0, 0.5) = 0.25;

// Darker than this is outline and stays exactly as authored. The default sits between the outline
// and the darkest wood on the boat sheets.
uniform float outline_value : hint_range(0.0, 1.0) = 0.16;

// Less saturated than this is white, grey or black and stays as authored.
uniform float grey_saturation : hint_range(0.0, 1.0) = 0.06;

/*
 * The sheet's own mid tone, weighted over the pixels this mask keeps. Shading is read as a distance
 * from it, so it has to be the sheet's own: the hull sits at 0.475 saturation and 0.529 value, the
 * mast at 0.266 and 0.729, because a sail is paler than a plank.
 *
 * Value only pivots about this, so it is inert while `value_contrast` is one. Saturation is measured
 * from it always, so a wrong reference here shifts a whole sheet's saturation.
 */

uniform float reference_saturation : hint_range(0.0, 1.0) = 0.475;
uniform float reference_value : hint_range(0.0, 1.0) = 0.529;

/*
 * How much of the art's own shading survives, per channel. One keeps the sheet exactly as drawn,
 * which is the point: the ramp is the artist's, not the shader's. Above one deepens it, below one
 * flattens it toward the mid tone, and zero is the flat fill this used to produce by accident.
 */

uniform float saturation_contrast : hint_range(0.0, 3.0) = 1.0;
uniform float value_contrast : hint_range(0.0, 3.0) = 1.0;

// Moves the whole value ramp without changing its spread, for a paint that reads too dark or too
// bright against the rest of the scene.
uniform float value_shift : hint_range(-0.5, 0.5) = 0.0;

// How far the paint is carried. An unpainted part carries no material at all rather than a zeroed
// one, so this is a tuning knob rather than the off switch.
uniform float strength : hint_range(0.0, 1.0) = 1.0;

// Captured in the vertex stage on purpose. By the time `COLOR` reaches the fragment it has already
// been multiplied by the texture, so reading the node's modulate there and multiplying by it again
// darkens every painted pixel by its own value and squares its alpha.
varying vec4 node_modulate;

vec3 rgb2hsv(vec3 c) {
	vec4 k = vec4(0.0, -1.0 / 3.0, 2.0 / 3.0, -1.0);
	vec4 p = mix(vec4(c.bg, k.wz), vec4(c.gb, k.xy), step(c.b, c.g));
	vec4 q = mix(vec4(p.xyw, c.r), vec4(c.r, p.yzx), step(p.x, c.r));

	float d = q.x - min(q.w, q.y);
	float e = 1.0e-10;

	return vec3(abs(q.z + (q.w - q.y) / (6.0 * d + e)), d / (q.x + e), q.x);
}

vec3 hsv2rgb(vec3 c) {
	vec4 k = vec4(1.0, 2.0 / 3.0, 1.0 / 3.0, 3.0);
	vec3 p = abs(fract(c.xxx + k.xyz) * 6.0 - k.www);

	return c.z * mix(k.xxx, clamp(p - k.xxx, 0.0, 1.0), c.y);
}

void vertex() {
	node_modulate = COLOR;
}

void fragment() {
	vec4 source = texture(TEXTURE, UV);
	vec3 hsv = rgb2hsv(source.rgb);
	vec3 target = rgb2hsv(tint_primary.rgb);

	// The shorter way round the wheel, so a ramp wrapping through zero stays one family.
	float offset = abs(hsv.x - material_hue);
	float distance = min(offset, 1.0 - offset);

	/*
	 * Three ways to be left alone, and the art needs all three. Outlines are too dark to carry paint,
	 * near greys have no hue to replace, and anything outside the material's own hue family was drawn
	 * as something else: on the hull sheet that is the water, which is why it stays blue.
	 */

	float paintable = step(outline_value, hsv.z)
			* step(grey_saturation, hsv.y)
			* step(distance, material_hue_range);

	// The paint sets where the ramp sits; this pixel's distance from the sheet's mid tone keeps
	// saying how far up the ramp it is, which is the shading the artist drew.
	float saturation = clamp(target.y + (hsv.y - reference_saturation) * saturation_contrast, 0.0, 1.0);

	// Pivoted about the same mid tone, so deepening the shading does not also brighten the sprite.
	float value = clamp(reference_value + (hsv.z - reference_value) * value_contrast + value_shift, 0.0, 1.0);

	vec3 painted = hsv2rgb(vec3(target.x, saturation, value));

	COLOR = vec4(mix(source.rgb, painted, paintable * strength), source.a) * node_modulate;
}
