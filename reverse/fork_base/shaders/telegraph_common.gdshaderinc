#include "res://shaders/telegraph_shapes.gdshaderinc"

// Shared uniform block and layer stack for the boss-attack telegraph warning shapes (circle /
// ring / line / cone / hemisphere). Each shape shader declares only its own geometry, builds an
// SDF, and hands it to tg_compose(); every layer and timing beat below is common to all five, so
// the shapes now differ by their SDF alone.
//
// BAND WIDTHS ARE IN GAME PIXELS, NOT SCREEN PIXELS. `quad_px` carries the quad's side in canvas
// units, so a band of N game pixels is N / quad_px local units at any shape size. The shapes
// previously sized every band with fwidth, holding them constant in SCREEN pixels -- on this
// project's upscaled 16px-tile art that is a sub-game-pixel hairline, and it grows *thinner*
// against the art the further the camera zooms in, which is most of why the warnings read as a
// debug gizmo rather than as something drawn on the floor. fwidth still sets the anti-alias
// width, which is the one measure that genuinely belongs in screen pixels, and each band is
// floored at one screen pixel so a zoomed-out telegraph keeps a visible rim.
//
// GL Compatibility safe: pure fragment math, no texture samplers. The project renders on
// gl_compatibility, which has no 2D HDR, so the rim glow is faked here rather than bloomed.

// =============================================================================
// CONSTANTS
// =============================================================================

// Fraction of the wind-up at which the pre-impact surge begins.
const float TG_SURGE_START = 0.85;

// Rim strobe rate during the surge, in radians/second. ~2.9 Hz, deliberately under the 3 Hz
// photosensitivity guideline.
const float TG_STROBE_RATE = 18.0;

// =============================================================================
// UNIFORMS
// =============================================================================

uniform vec4 danger_color : source_color = vec4(0.95, 0.2, 0.15, 0.45); // fill + rim hue (driver-set)
uniform vec4 shadow_color : source_color = vec4(0.04, 0.0, 0.02, 0.62); // contact shadow hugging the outside of the rim

uniform float quad_px = 64.0; // the quad's side in canvas pixels (driver-set); converts game px -> local units
uniform float progress : hint_range(0.0, 1.0) = 0.0; // wind-up 0->1, driven LINEARLY so the fill front reads as a clock
uniform float spawn : hint_range(0.0, 1.0) = 1.0; // 0->1 arrival, and 1->0 departure under the blast
uniform float wind_up = 1.0; // the wind-up's length in seconds (driver-set); anchors the surge strobe to impact
uniform float reduced : hint_range(0.0, 1.0) = 0.0; // 1 = reduced effects: no grain, ripples, sparks or surge
uniform float hold : hint_range(0.0, 1.0) = 0.0; // 1 = live zone rather than a wind-up: fill stays complete, no surge
uniform float remaining : hint_range(0.0, 1.0) = 1.0; // share of a HELD zone's life still left; drains the countdown arc
uniform float clock_inset : hint_range(0.0, 24.0) = 4.0; // how far inside the rim the countdown arc sits, GAME pixels
uniform float clock_thickness : hint_range(0.25, 8.0) = 1.4; // countdown arc half-width, GAME pixels

uniform float outline_thickness : hint_range(0.25, 8.0) = 0.5; // rim core half-width, GAME pixels
uniform float rim_opacity : hint_range(0.0, 1.0) = 1.0; // rim weight, deliberately NOT scaled by danger_color.a
uniform float glow_thickness : hint_range(0.0, 32.0) = 1.5; // inner rim falloff depth, GAME pixels
uniform float shadow_thickness : hint_range(0.0, 12.0) = 0.7; // contact-shadow reach outside the rim, GAME pixels
uniform float trail_thickness : hint_range(0.0, 64.0) = 8.0; // heat trailing behind the advancing front, GAME pixels
uniform float interior_falloff : hint_range(1.0, 96.0) = 34.0; // how far the interior stays dense before thinning out, GAME pixels
uniform float ripple_spacing : hint_range(4.0, 96.0) = 22.0; // pitch of the contour ripples, GAME pixels

uniform float ripple_speed : hint_range(0.0, 4.0) = 0.7; // contour drift rate toward the rim
uniform float track_alpha : hint_range(0.0, 0.5) = 0.17; // tint over ground the fill has not reached yet
uniform float fill_opacity : hint_range(0.0, 1.0) = 0.52; // swept interior strength (the rim stays full)
uniform float grain_amount : hint_range(0.0, 1.0) = 0.2; // how deeply the noise erodes the swept fill
uniform float grain_scale : hint_range(1.0, 64.0) = 13.0; // noise frequency in local units

// =============================================================================
// LAYER STACK
// =============================================================================

// Composites every telegraph layer for one fragment.
//
// The sweep parameters are what let one stack serve all five shapes: each shape reports the
// coordinate its fill advances along and where that coordinate ends, so a ring closing inward and
// a lane reaching outward run identical code.
//
// @param sdf The signed distance to the shape edge in local units, negative inside.
// @param sweep The coordinate the fill advances along, 0 at the sweep origin, in local units.
// @param span The value of `sweep` at the far edge, where the fill lands at progress 1.
// @param grain_uv A local-space point used to sample the fill grain and sparks.
// @return The RGBA for this fragment.
vec4 tg_compose(float sdf, float sweep, float span, vec2 grain_uv) {
	// Derivatives first: everything below this branches, and a derivative taken inside non-uniform
	// control flow is undefined in GLSL ES.
	float aa = max(fwidth(sdf), 0.00001);
	float unit = 1.0 / max(quad_px, 1.0); // one game pixel, in local units

	// Bands are sized in game pixels but never below a screen pixel, so the rim survives zoom-out.
	float rim_w = max(outline_thickness * unit, aa);
	float shadow_w = max(shadow_thickness * unit, aa);

	// Nothing is drawn past the contact shadow, so fragments out there skip the whole stack. This
	// is what pays for the noise below -- a LINE quad is mostly empty space.
	if (sdf > shadow_w + aa) return vec4(0.0);

	// ── Masks ──

	float inside = 1.0 - smoothstep(-aa, aa, sdf);
	float depth = max(0.0, -sdf); // how far inside the footprint this fragment sits

	float rim = 1.0 - smoothstep(rim_w - aa, rim_w + aa, abs(sdf));
	float glow = inside * exp(-depth / max(glow_thickness * unit, aa));

	// A held zone has no advancing front to read a countdown off, which left a long one (a taunt ring
	// can live fourteen seconds) looking like a circle that might never expire. So it gets its own
	// countdown ARC, set just inside the rim and drained clockwise from twelve.
	//
	// This is a separate band rather than a dimming of the rim itself: the rim is a sub-pixel
	// hairline by design, and fading something that thin is not a signal anyone can read.
	float clock_arc = 0.0;

	if (hold > 0.5) {
		float clock_angle = fract(atan(grain_uv.x, -grain_uv.y) / 6.2831853);
		float band = 1.0 - smoothstep(clock_thickness * unit - aa, clock_thickness * unit + aa,
			abs(depth - clock_inset * unit));

		clock_arc = inside * band * step(clock_angle, remaining);
	}

	// Interior weighted slightly toward the boundary. Only slightly: a strong falloff turns the fill
	// into a soft radial gradient, which is the "aggressive gradient" look. A near-even wash with a
	// crisp rim reads cleaner and still keeps the middle translucent enough to see through.
	float body = inside * mix(0.78, 1.0, exp(-depth / max(interior_falloff * unit, aa)));

	// ── Fill front ──

	// The clock. `progress` arrives linear, so where the front sits is where the wind-up sits.
	//
	// `hold` locks it fully swept: a persistent zone (a taunt ring, a caltrops patch, a confirmation
	// of ground that was just hit) is not counting down to anything, so a travelling front would
	// promise an impact that never comes. The footprint simply stays lit for as long as it is live.
	float front = span * mix(progress, 1.0, hold);
	float swept = inside * (1.0 - smoothstep(front, front + 2.0 * aa, sweep));
	float trail = swept * exp(-max(0.0, front - sweep) / max(trail_thickness * unit, aa));

	float lead = inside * (1.0 - smoothstep(rim_w - aa, rim_w + aa, abs(sweep - front)));
	lead *= step(0.001, progress) * step(progress, 0.999);

	// ── Ambient detail ──

	// Everything in this block is motion for its own sake, which is exactly what reduced effects
	// exists to remove.
	float live = 1.0 - reduced;

	// Contours of the shape's own SDF drifting toward the rim: concentric circles in a disc,
	// lane-parallel bars in a lane, arcs in a cone -- one expression, correct for all five shapes.
	float ripple = smoothstep(0.62, 1.0, fract(depth / max(ripple_spacing * unit, aa) + TIME * ripple_speed));

	// Grain breaks up the flatness of the swept fill and scrolls back toward the sweep origin, so
	// the zone reads as charging rather than sitting still.
	float grain = mix(1.0 - grain_amount, 1.0, tg_fbm(grain_uv * grain_scale + vec2(0.0, TIME * 0.35)));

	// Sparks twinkling just behind the front; the highest-frequency layer, and the first to go.
	float sparks = smoothstep(0.85, 0.99, tg_noise(grain_uv * grain_scale * 5.0 + vec2(TIME * 2.3, TIME * -1.7)));
	sparks *= swept * smoothstep(trail_thickness * unit * 2.0, 0.0, max(0.0, front - sweep)) * live;

	// ── Timing beats ──

	// Pre-impact surge, derived here rather than tweened: it is a pure function of progress, and
	// as a uniform it was silently never written under either settings configuration.
	// Suppressed while holding: the surge exists to say "impact is imminent", and a live zone that
	// strobed for its whole ten-second life would be both wrong and unbearable.
	float surge = clamp((progress - TG_SURGE_START) / (1.0 - TG_SURGE_START), 0.0, 1.0) * live * (1.0 - hold);

	// Beaten BACKWARDS from the impact rather than off the global clock, so a crest lands exactly when
	// the attack does and each one before it is a beat worth counting. On TIME the surge's phase was
	// whatever the wall clock happened to read, which is precisely what stops a player timing off it.
	// The rate is unchanged, so this stays under the photosensitivity guideline TG_STROBE_RATE names.
	float until = max(1.0 - progress, 0.0) * wind_up;
	float strobe = 0.5 + 0.5 * cos(until * TG_STROBE_RATE);

	// Arrival. The geometry never animates -- the drawn boundary has to equal the damage boundary
	// from the first frame -- so only the opacity comes up.
	float arrive = smoothstep(0.0, 1.0, spawn);

	// ── Composite ──

	// `danger_color.a` weights the INTERIOR only. The rim is the readability-critical element -- it
	// is the line between being hit and not -- so it keeps its own near-opaque weight regardless of
	// how faint a caller wants the fill. Scaling the rim by the same 0.45 left it barely brighter
	// than the fill it was supposed to bound, which is what made the whole zone read as one flat
	// muddy wash.
	float tint = danger_color.a;

	// Ground the fill has not reached yet: a faint but honest read of the total footprint.
	float alpha = body * track_alpha * tint;

	// Ground it has: the fill proper, eroded by grain and lifted by the ripple.
	float fill = swept * mix(0.55, 1.0, body) * fill_opacity * tint * mix(1.0, grain, live);
	fill += ripple * swept * 0.07 * tint * live;

	alpha = max(alpha, fill);
	alpha = max(alpha, trail * tint * 0.42);
	alpha = max(alpha, glow * tint * 0.28);
	alpha = max(alpha, sparks * 0.34);
	alpha = max(alpha, lead * 0.85);
	alpha = max(alpha, rim * rim_opacity * mix(0.85, 1.0, mix(0.5, strobe, surge)));

	// The countdown carries the same weight as the rim: it is the only thing telling the player how
	// long the ground stays dangerous, so it must not be a subtlety.
	alpha = max(alpha, clock_arc * rim_opacity);

	// The surge lifts the swept interior toward the rim's own weight over the final stretch.
	alpha = mix(alpha, max(alpha, swept * tint), surge * 0.7);

	// A hot, saturated version of the danger hue for the rim and the advancing front. Blending
	// toward WHITE instead washed every telegraph out to the same pale grey and threw away the
	// per-boss theming -- a green nature zone and a red fire zone arrived at the same colour at
	// exactly the moment the player was looking hardest at them.
	vec3 hot = clamp(danger_color.rgb * 1.7 + 0.22, vec3(0.0), vec3(1.0));
	vec3 rgb = mix(danger_color.rgb, hot, clamp(lead * 0.85 + rim * 0.8 + clock_arc * 0.8 + sparks * 0.5 + surge * 0.25, 0.0, 1.0));

	// Contact shadow: outside the rim every other layer has already fallen to zero, so the shadow
	// simply owns those fragments. A dark contour framing a bright rim is what holds the silhouette
	// against a light floor as well as a dark one.
	float bite = smoothstep(shadow_w, 0.0, sdf) * step(0.0, sdf) * shadow_color.a;

	rgb = mix(rgb, shadow_color.rgb, 1.0 - inside);
	alpha = max(alpha, bite);

	return vec4(rgb, clamp(alpha, 0.0, 1.0) * arrive);
}
