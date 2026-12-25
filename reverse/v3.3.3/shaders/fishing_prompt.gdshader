shader_type canvas_item;

// The prompt ring drawn round a fishing float: green to reel, red to hold, and a draining countdown
// through the strike window. Shaded the way the boss telegraphs and the aim footprints are, for the
// same reason they are.
//
// It was a `draw_arc` polyline, which forced a choice neither answer could win. Snapped to whole radii
// it grew in four or five visible jumps; drawn antialiased it carried a feather that the canvas stretch
// magnified along with everything else until half the stroke was gradient. Both are the same mistake,
// which is measuring the stroke and its edge in one set of units.
//
// They are two different measurements. The STROKE belongs in game pixels, so it keeps its weight
// against the art at any zoom. The EDGE belongs in screen pixels, because a screen pixel is what an
// edge is made of. `unit` carries the first and `fwidth` carries the second, exactly as
// telegraph_common.gdshaderinc does. The radius is then free to sit wherever it likes between two
// rows, which is what lets it glide.
//
// GL Compatibility safe: pure fragment math, no samplers.

uniform float quad_px = 64.0; // the quad's side in canvas pixels; converts game px -> local units
uniform float radius = 9.0; // ring radius in GAME pixels, fractional and glided by Floater.gd
uniform float thickness = 1.0; // stroke half-width in GAME pixels

uniform vec4 ring_color : source_color = vec4(0.55, 0.95, 0.6, 0.9); // state colour, alpha already faded

uniform float bite : hint_range(0.0, 1.0) = 0.0; // 1 while the strike window is open
uniform float remaining : hint_range(0.0, 1.0) = 1.0; // share of that window still to run
uniform float track_alpha : hint_range(0.0, 1.0) = 0.25; // weight the spent part of the countdown drops to

void fragment() {
	vec2 p = UV - 0.5;

	float unit = 1.0 / max(quad_px, 1.0); // one game pixel, in local units

	// Distance to the stroke: negative inside it, zero on its edge. Nothing here rounds the radius,
	// which is the whole point of drawing it this way.
	float sdf = abs(length(p) - radius * unit) - thickness * unit;

	// One screen pixel, whatever the zoom. The edge fades across that and no further, so the stroke
	// stays as hard as the art it sits on while its radius moves continuously underneath it.
	float aa = max(fwidth(sdf), 0.00001);

	float band = 1.0 - smoothstep(-aa, aa, sdf);

	// Clockwise from twelve, the same reference the ability build-up ring sweeps from. A plain `step`
	// rather than a smoothstep: the angle wraps at twelve, and an fwidth across that seam would draw a
	// bright hairline down it.
	float angle = fract(atan(p.x, -p.y) / TAU);
	float spent = 1.0 - step(angle, remaining);

	// Outside a strike window the whole ring is lit. Inside one the part already spent falls back to
	// the track, so the window reads as a countdown rather than as a ring quietly disappearing.
	float weight = 1.0 - bite * spent * (1.0 - track_alpha);

	COLOR = vec4(ring_color.rgb, ring_color.a * band * weight);
}
