shader_type canvas_item;
render_mode blend_add;

#include "res://shaders/telegraph_shapes.gdshaderinc"

// Boss-attack telegraph detonation: the one-shot fired the instant a wind-up completes. Two beats
// -- the footprint that just resolved flashes solid ("the hit landed HERE"), then a shockwave
// rides outward from that same footprint's boundary as everything dissipates.
//
// The blast is built from the SAME SDF the warning drew, so a lane detonates as a lane and a dome
// as a dome. It previously always expanded a centred circle out to the quad edge regardless of
// shape, which on a LINE telegraph meant a disc of radius roughly the lane's LENGTH sweeping
// ground the attack never touched.
//
// Additive blend gives the energetic pop. GL Compatibility safe: pure fragment math, no texture
// samplers. Driven by BossTelegraph.gd as a brief tween.

// =============================================================================
// UNIFORMS
// =============================================================================

uniform vec4 vfx_color : source_color = vec4(1.0, 0.55, 0.3, 1.0); // detonation tint (the danger hue, hotter)
uniform float progress : hint_range(0.0, 1.0) = 0.0; // tween 0->1 over the detonation lifetime
uniform float quad_px = 64.0; // the quad's side in canvas pixels (driver-set); converts game px -> local units
uniform float reduced : hint_range(0.0, 1.0) = 0.0; // 1 = reduced effects: footprint flash only, no shockwave

// Which footprint just went off, matching BossTelegraph.Shape and the telegraph wire byte.
uniform int shape : hint_range(0, 4) = 0; // 0 = CIRCLE, 1 = RING, 2 = LINE, 3 = CONE, 4 = HEMISPHERE

// Geometry, mirroring the warning shaders. The driver rebuilds these against the blast quad, which
// is deliberately larger than the warning quad so the shockwave has room to travel.
uniform float radius : hint_range(0.0, 0.5) = 0.28; // CIRCLE / CONE / HEMISPHERE
uniform float inner_radius : hint_range(0.0, 0.5) = 0.14; // RING
uniform float outer_radius : hint_range(0.0, 0.5) = 0.28; // RING
uniform float length_ : hint_range(0.0, 1.0) = 0.28; // LINE
uniform float width_ : hint_range(0.0, 1.0) = 0.07; // LINE
uniform float corner_round : hint_range(0.0, 1.0) = 0.35; // LINE corner radius, fraction of the half-width
uniform float half_angle : hint_range(0.0, 3.1416) = 0.6; // CONE
uniform float rotation = 0.0; // LINE / CONE / HEMISPHERE facing, radians
uniform vec2 origin = vec2(0.5, 0.5); // LINE emitter end, UV space

// Driver-set per detonation from the blast quad's spare room, so the range has to span the largest
// arena telegraph rather than a typical one.
uniform float wave_reach : hint_range(0.0, 1024.0) = 26.0; // how far past the rim the shockwave travels, GAME pixels
uniform float wave_thickness : hint_range(0.5, 24.0) = 3.0; // shockwave band half-width, GAME pixels
uniform float snapshot_life : hint_range(0.05, 1.0) = 0.35; // share of the lifetime the footprint flash lasts

// =============================================================================
// METHODS
// =============================================================================

// The signed distance to whichever footprint just detonated, negative inside.
float blast_sdf(vec2 uv) {
	vec2 centred = uv - 0.5;

	if (shape == 1) return tg_sd_ring(centred, inner_radius, outer_radius);
	if (shape == 2) return tg_sd_lane(tg_face(uv - origin, rotation), length_, width_, corner_round);
	if (shape == 3) return tg_sd_pie(tg_face(centred, rotation), vec2(sin(half_angle), cos(half_angle)), radius);
	if (shape == 4) return tg_sd_dome(tg_face(centred, rotation), radius);

	return tg_sd_circle(centred, radius);
}

void fragment() {
	float sdf = blast_sdf(UV);
	float aa = max(fwidth(sdf), 0.00001);
	float unit = 1.0 / max(quad_px, 1.0); // one game pixel, in local units

	float inside = 1.0 - smoothstep(-aa, aa, sdf);

	// Snapshot: the resolved footprint flashes solid and collapses fast, so the player reads what
	// was actually hit instead of inferring it from a generic ring.
	float snap = inside * (1.0 - smoothstep(0.0, snapshot_life, progress));

	// Shockwave: a band riding outward along the footprint's own contours, widening as it thins.
	float wave = progress * wave_reach * unit;
	float band = max(wave_thickness * unit * (1.0 + progress), aa);
	float ring = (1.0 - smoothstep(band, band + aa * 2.0, abs(sdf - wave))) * (1.0 - reduced);

	// Everything dissipates over the lifetime.
	float fade = 1.0 - progress;
	float intensity = max(snap * 0.75, ring) * fade;

	COLOR = vec4(vfx_color.rgb, intensity * vfx_color.a);
}
