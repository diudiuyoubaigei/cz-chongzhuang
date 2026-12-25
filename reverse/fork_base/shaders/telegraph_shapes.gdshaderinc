// Geometry and noise primitives shared by the boss-attack telegraph shaders. Kept apart from
// telegraph_common.gdshaderinc so telegraph_impact.gdshader can reuse the shapes without also
// inheriting the warning shaders' uniform block.
//
// Every SDF is negative inside, in quad-local units where 0.5 is the quad edge, and mirrors the
// footprint com.server.utils.TelegraphShape resolves damage against -- the drawn edge and the
// damage edge are one spec, so nothing here may bias a boundary outward.
//
// GL Compatibility safe: pure fragment math, no texture samplers.

// =============================================================================
// ORIENTATION
// =============================================================================

// Rotates a world-space offset into shape space, where the shape's facing runs along local +Y.
// `rotation` follows Vector2.angle(): 0 = +X, clockwise on screen.
vec2 tg_face(vec2 offset, float rotation) {
	float a = 1.5707963 - rotation;
	float c = cos(a);
	float s = sin(a);

	return vec2(offset.x * c - offset.y * s, offset.x * s + offset.y * c);
}

// =============================================================================
// SHAPES
// =============================================================================

// Disc of `radius`, measured from its centre.
float tg_sd_circle(vec2 p, float radius) {
	return length(p) - radius;
}

// Annulus between `inner` and `outer`: distance to the band centreline less half its thickness.
float tg_sd_ring(vec2 p, float inner, float outer) {
	float mid = (inner + outer) * 0.5;
	float band = (outer - inner) * 0.5;

	return abs(length(p) - mid) - band;
}

// IQ's 2D box: exact outside, negative inside. `b` is the half-extents.
float tg_sd_box(vec2 p, vec2 b) {
	vec2 d = abs(p) - b;

	return length(max(d, vec2(0.0))) + min(max(d.x, d.y), 0.0);
}

// Lane running from the origin along +Y for `len`, `wid` wide, corners rounded by `round` expressed
// as a fraction of the lane's half-width.
//
// The rounding MUST stay in step with CombatConstants.TELEGRAPH_LINE_CORNER_ROUND, which
// com.server.utils.TelegraphShape applies to the same lane when it resolves damage. Rounding only
// the drawing pulls it inside the hit box and leaves a wedge of hittable ground unwarned at each
// corner -- the same trap the box-not-capsule decision already avoided at the lane ends.
float tg_sd_lane(vec2 p, float len, float wid, float round) {
	float r = min(round * wid * 0.5, min(wid, len) * 0.5);

	return tg_sd_box(vec2(p.x, p.y - len * 0.5), vec2(wid * 0.5 - r, len * 0.5 - r)) - r;
}

// IQ's 2D pie: a sector opening along +Y from an apex at the origin.
// `sc` is vec2(sin(half_angle), cos(half_angle)).
float tg_sd_pie(vec2 p, vec2 sc, float radius) {
	p.x = abs(p.x);

	float l = length(p) - radius;
	float m = length(p - sc * clamp(dot(p, sc), 0.0, radius));

	return max(l, m * sign(sc.y * p.x - sc.x * p.y));
}

// Half-disc: a circle of `radius` clipped to the half-plane the shape faces. `p` is already in
// shape space, and rotation preserves length, so the disc term reads straight off it.
float tg_sd_dome(vec2 p, float radius) {
	return max(length(p) - radius, -p.y);
}

// =============================================================================
// NOISE
// =============================================================================

// Cheap 2D hash -> 0..1, the same sin-fract idiom ability_vfx_earth_cracks.gdshader already uses.
float tg_hash(vec2 p) {
	return fract(sin(dot(p, vec2(127.1, 311.7))) * 43758.5453);
}

// Value noise: the four surrounding lattice hashes blended under a smoothstep fade.
float tg_noise(vec2 p) {
	vec2 i = floor(p);
	vec2 f = fract(p);
	vec2 u = f * f * (3.0 - 2.0 * f);

	float a = tg_hash(i);
	float b = tg_hash(i + vec2(1.0, 0.0));
	float c = tg_hash(i + vec2(0.0, 1.0));
	float d = tg_hash(i + vec2(1.0, 1.0));

	return mix(mix(a, b, u.x), mix(c, d, u.x), u.y);
}

// Two-octave FBM. Two and not four deliberately: the fill only needs its flatness broken up, and a
// LINE quad shades roughly twenty times its own lane area.
float tg_fbm(vec2 p) {
	return tg_noise(p) * 0.65 + tg_noise(p * 2.17 + 31.4) * 0.35;
}
