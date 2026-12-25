// Shared contract and helpers for the one-shot ability impact shaders.
//
// Every style shader in this family declares the SAME two uniforms -- `vfx_color` and `progress` --
// which is what lets AbilityVfx.STYLE_SHADERS swap one for another without the driver knowing
// anything about the style it picked. Declaring them here rather than per-file makes that contract
// impossible to break by accident.
//
// All of these run additively (`render_mode blend_add`) as a ~0.4s one-shot, driven by
// AbilityVfx.trigger() tweening `progress` 0 -> 1 with a cubic ease-out.
//
// GL Compatibility safe: pure fragment math, no texture samplers.

// =============================================================================
// UNIFORMS
// =============================================================================

uniform vec4 vfx_color : source_color = vec4(1.0, 0.8, 0.3, 1.0); // themed tint (element / branch), driver-set
uniform float progress : hint_range(0.0, 1.0) = 0.0; // tween 0 -> 1 over the effect's lifetime

// =============================================================================
// NOISE
// =============================================================================

// Cheap 1D hash, matching the idiom ability_vfx_earth_cracks.gdshader already uses.
float av_hash1(float n) {
	return fract(sin(n) * 43758.5453);
}

// Cheap 2D hash -> 0..1.
float av_hash(vec2 p) {
	return fract(sin(dot(p, vec2(127.1, 311.7))) * 43758.5453);
}

// Value noise: the four surrounding lattice hashes under a smoothstep fade.
float av_noise(vec2 p) {
	vec2 i = floor(p);
	vec2 f = fract(p);
	vec2 u = f * f * (3.0 - 2.0 * f);

	float a = av_hash(i);
	float b = av_hash(i + vec2(1.0, 0.0));
	float c = av_hash(i + vec2(0.0, 1.0));
	float d = av_hash(i + vec2(1.0, 1.0));

	return mix(mix(a, b, u.x), mix(c, d, u.x), u.y);
}

// Two-octave FBM. Two is enough to break up a silhouette and keeps these cheap enough to fire
// several at once in a busy fight.
float av_fbm(vec2 p) {
	return av_noise(p) * 0.65 + av_noise(p * 2.13 + 19.7) * 0.35;
}

// =============================================================================
// HELPERS
// =============================================================================

// Quad-local position in -1..1, so `length()` is 0 at the centre and ~1 at the quad edge.
vec2 av_local(vec2 uv) {
	return (uv - 0.5) * 2.0;
}

// Angle around the centre, wrapped to 0..1. Handy for anything spoked or swirling.
float av_angle(vec2 p) {
	return atan(p.y, p.x) / 6.2831853 + 0.5;
}

// The common dissipation envelope. The short ease-IN stops effects popping into existence at full
// strength on frame one, and the fade starts earlier so they clear the screen instead of lingering
// at near-full opacity through most of their life.
float av_fade(float t) {
	return smoothstep(0.0, 0.07, t) * (1.0 - smoothstep(0.42, 1.0, t));
}

// Inscribed-circle clamp: 1 inside, easing to 0 at the quad's inscribed circle (r = 1 in av_local
// units). Anything allowed past it only exists where the quad's CORNERS reach, which draws a
// rectangle instead of a radial effect -- every layer that can approach the rim multiplies by this.
float av_bound(float r) {
	return smoothstep(1.0, 0.93, r);
}

// Scatters bright points on a hashed lattice, drifting by `drift`. Returns 0..1 coverage.
// `density` is the lattice frequency; `threshold` culls cells so the points stay sparse.
float av_motes(vec2 uv, vec2 drift, float density, float threshold, float size) {
	vec2 grid = (uv + drift) * density;
	vec2 cell = floor(grid);
	vec2 f = fract(grid);

	float seed = av_hash(cell);

	// Position, size and brightness each hash independently: one seed driving all three left the
	// survivors sitting on the lattice, and the field read as a grid of identical dots.
	float scatter = av_hash(cell + 17.31);
	vec2 centre = vec2(0.18) + 0.64 * vec2(scatter, fract(scatter * 5.17));
	float scale = mix(0.6, 1.1, fract(seed * 3.77));

	float coverage = smoothstep(size * scale, 0.0, length(f - centre)) * step(threshold, seed);

	return coverage * mix(0.65, 1.0, fract(scatter * 9.13));
}
