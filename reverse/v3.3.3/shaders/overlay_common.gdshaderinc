// Shared contract for the full-screen overlay-area shaders.
//
// Every shader in this family declares the SAME six uniforms, which is what lets
// OverlayEffect.OVERLAY_SHADERS swap one for another without the controller knowing anything about the
// key it picked. Declaring them here rather than per-file makes that contract impossible to break by
// accident.
//
// These run as ONE full-screen pass on a ColorRect sitting on its own CanvasLayer, above the world and
// below the interface. The layer is hidden outright at zero strength: a transparent full-rect that
// samples the screen still costs the backbuffer copy every frame.
//
// GL Compatibility safe: pure fragment math, no texture samplers beyond the screen itself.

// =============================================================================
// UNIFORMS
// =============================================================================

// The frame beneath the effect. Nearest on purpose, matching glow_composite: a linear tap smears the
// pixel art into a blur, and it makes a zero-offset sample bit-exact so the fade starts from the
// untouched frame.
uniform sampler2D screen : hint_screen_texture, repeat_disable, filter_nearest;

// Fade weight, tweened 0 -> 1 as the player enters the area and back on the way out. Every layer
// multiplies by it, so the whole effect arrives and leaves with the darkness overlay's own fade.
uniform float strength : hint_range(0.0, 1.0) = 0.0;

// Ceiling on how much of the frame the family is ever allowed to take. One knob to pull the whole set
// back without retuning every layer of every effect.
uniform float master_opacity : hint_range(0.0, 1.0) = 0.8;

// The area's authored `filter` colour, so one shader serves a blue lake and an orange bog alike. Only
// the hue is used; the darkness overlay has already applied the filter's own weight to the frame.
uniform vec4 tint : source_color = vec4(0.13, 0.42, 0.58, 1.0);

// The world rectangle the screen is currently showing, in game pixels: `world_origin` is the world
// position at the top-left of the frame and `world_extent` is how much world the frame spans.
//
// Derived by the controller from the CAMERA (its centre position and zoom) rather than from a canvas
// transform, and deliberately never from SCREEN_PIXEL_SIZE. The project stretches canvas items from an
// 800x450 base to the native window, so screen pixels and canvas units differ by the stretch factor:
// anything measured through SCREEN_PIXEL_SIZE is silently wrong by that factor on every window except
// the base one. Working straight in world units cannot express the bug.
uniform vec2 world_origin = vec2(0.0);
uniform vec2 world_extent = vec2(800.0, 450.0);

// Seconds since the current effect began, NOT engine TIME. The engine rolls TIME over at an hour, and
// these layers multiply it by a drift velocity: at the wrap every pattern would jump by hours worth of
// travel at once. Restarting per area also keeps the numbers small enough that the hash lattice never
// reaches the magnitudes where mobile sin() range reduction starts to break down.
uniform float effect_time = 0.0;

// =============================================================================
// HELPERS
// =============================================================================

// Screen UV -> world position in game pixels, for the layers that stay glued to the ground.
vec2 ov_world(vec2 uv) {
	return world_origin + uv * world_extent;
}

// Game pixels -> screen UV, for anything that displaces the frame. Authoring in game pixels is what
// keeps a bend the same size in TILES across the camera's 1.1 to 4 zoom range, and the same size on a
// phone as on a 4K monitor.
vec2 ov_game_to_uv(vec2 game_pixels) {
	return game_pixels / max(world_extent, vec2(0.001));
}

// Where a pixel sits on a layer standing OFF the ground: snow in the air, heat rising, the underside of
// a water surface. The player moves under and through these, so they cannot be welded to the terrain or
// to the screen.
//
// `parallax` is how fast the layer sweeps past compared to the ground, and the whole illusion lives in
// which side of 1.0 it falls on:
//
//   1.0   welded to the terrain, reads as painted on the floor
//   > 1.0 NEARER THE CAMERA than the ground: overtakes it as you move. Anything in the air is this.
//   < 1.0 further away than the ground: lags behind, reads as a distant backdrop.
//
// Light PROJECTED on the terrain is the exception and must stay at 1.0. Caustics on a riverbed belong to
// the riverbed: let them slide against it and the eye reads the whole effect as a decal on the lens,
// which is the one artifact this family most has to avoid.
//
// Written as a SHIFT rather than a scale, so the pattern keeps its world size at every setting.
//
// `drift` is the velocity the layer is SEEN to travel, in game pixels per second, in Godot's screen
// convention where up is negative y. It is subtracted rather than added because sampling a pattern
// further along makes the pattern appear to move the other way, and a caller asking for snow to fall
// should not have to hold that inversion in their head.
//
// `drift` must be CONSTANT for a given layer. A drift that varies with time or position is a velocity,
// and displacement is the integral of velocity, not velocity times elapsed time: multiplying a changing
// speed by a growing clock shears the field apart within seconds. Vary the look with a bounded offset
// added to the result instead.
vec2 ov_surface(vec2 uv, float parallax, vec2 drift) {
	// Anchored on the world point under the CENTRE of the frame, never on the frame's corner. A corner
	// races outward as the camera zooms out, so hanging the parallax on it drags the whole layer toward
	// the upper left as you zoom. The centre is the one point a zoom holds still.
	vec2 anchor = ov_world(vec2(0.5));

	return ov_world(uv) - anchor * (1.0 - parallax) - drift * effect_time;
}

// Cheap 2D hash -> 0..1, the same idiom ability_vfx_common.gdshaderinc uses.
//
// The cell is wrapped first. Lattice inputs grow without bound as the player walks the map, and past a
// few million the float spacing exceeds the integer step the hash depends on, so distant cells start
// sharing values and the field decays into stripes. The repeat is a thousand cells wide, far past
// anything on screen.
float ov_hash(vec2 p) {
	p = mod(p, 1024.0);

	return fract(sin(dot(p, vec2(127.1, 311.7))) * 43758.5453);
}

// Scatters soft points across a hashed lattice: embers riding a thermal, motes in the air. Returns
// 0..1 coverage.
//
// `position` is already-drifted surface space, so the caller decides where the field hangs and which
// way it travels. `spacing` is the cell size in game pixels, `sparsity` culls cells so the field stays
// sparse, and `radius` is the point size as a fraction of a cell.
//
// Position, scale and brightness each hash independently. One seed driving all three leaves survivors
// sitting dead centre and the field reads as a grid of identical dots.
float ov_motes(vec2 position, float spacing, float sparsity, float radius) {
	vec2 grid = position / max(spacing, 0.001);
	vec2 cell = floor(grid);
	vec2 f = fract(grid);

	float seed = ov_hash(cell);

	if (seed < sparsity) return 0.0;

	float other = ov_hash(cell + 41.7);
	vec2 centre = vec2(0.2) + 0.6 * vec2(other, fract(seed * 13.17));
	float scale = mix(0.6, 1.15, fract(seed * 3.77));

	return smoothstep(radius * scale, 0.0, length(f - centre)) * mix(0.55, 1.0, fract(other * 9.13));
}

// How much added light a pixel can take before its hue starts shifting: the fullest channel is the one
// that runs out first. Same term glow_composite.gdshader uses, and for the same reason. Anything
// additive multiplies by it so light washes over dark ground and leaves bright surfaces alone.
float ov_headroom(vec3 colour, float falloff) {
	float fullest = max(max(colour.r, colour.g), colour.b);

	return pow(max(1.0 - fullest, 0.0), falloff);
}

// Distance from the centre of the frame, 0 in the middle and 1 at the CORNERS. Normalised against the
// corner rather than the short axis, otherwise the outer band of a wide frame sits pinned at maximum
// and the falloff reads as a wall instead of a gradient.
float ov_radial(vec2 uv) {
	vec2 centred = uv - 0.5;

	centred.x *= world_extent.x / max(world_extent.y, 0.001);

	return length(centred) / length(vec2(0.5 * world_extent.x / max(world_extent.y, 0.001), 0.5));
}
