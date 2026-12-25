shader_type canvas_item;
render_mode unshaded, blend_disabled;

// Resolves the emissive coverage mask into the finished glow, inside the buffer that holds it.
//
// This draws as a full-screen quad in the emission buffer, after the mask tiles and before anything outside
// samples the buffer. Declaring the buffer as a screen texture with a mipmap filter is what makes the engine
// copy the mask and run its own downsample chain over that copy first, so the taps below read a pyramid that
// is already blurred rather than the hard-edged mask. The chain is the thirteen-tap kernel Call of Duty
// published in 2014, it runs in C++, and the levels cost one backbuffer copy.
//
// This pass outputs the FULL blurred coverage. Protecting the floored interior from being brightened
// twice happens at the composite instead, which dims the addition wherever the frame is already bright.
// An earlier version subtracted the coverage mask's own silhouette here, but the mask is made of
// tiles, so anything that is not a tile standing inside the flow (a tree, a rock, an entity) was
// counted as lava and had the halo cut off around it in a hard edge. The buffer cannot see the frame,
// so the screen-aware half of the effect cannot live in this shader.
//
// The pass this replaced sampled two rings of eight fixed-angle taps straight at the mask. No tap count
// fixes that: every tap is a whole copy of the silhouette shifted sideways, so against nearest-filtered tile
// art the sum is a stepped square halo with a cliff at each ring radius, reaching further along the axes
// than along the diagonals. The taps have to read something already blurred, which is the only thing that
// changed here.
//
// The buffer is rendered through the camera's own transform, so the pyramid is anchored to the screen grid
// and the mask slides across it as the camera moves. Nothing here is anchored to the world, which is what
// keeps a downsampled pass from crawling against a camera that is smoothed and never snapped.
//
// Reach is bounded by the deepest mip the engine builds, the backbuffer chain stops four levels short of
// 1x1, which at the 800x450 design buffer leaves levels 0 through 5. The halo is therefore a short-range
// rim: LONG-range illumination (the authored per-tile light distance) is carried by the baked region
// lights, which exist off-screen and feed the shadow pass, a screen-space blur can do neither.

// The buffer's own contents, read back through the engine's blurred mip chain.
//
// `filter_linear_mipmap` is the whole trick. On a screen texture it is what tells the renderer to build the
// chain at all; without it every `textureLod` below silently returns level zero and the glow collapses back
// to a hard silhouette.
//
// COLOUR rides the buffer rather than a uniform: the mirrored tiles render through their own floor
// materials, so the pyramid already holds each material's hue at its authored alpha-scaled intensity.
// Blurring rgb directly is what lets an orange flow and a blue pool wash their own colours side by
// side from one pass: and since the buffer clears to transparent black, taps landing off the terrain
// fade the wash out premultiplied-style instead of dragging it toward a wrong hue.
uniform sampler2D emission_buffer : hint_screen_texture, repeat_disable, filter_linear_mipmap;

// Brightness of the halo where it leaves the terrain's edge. The weights below sum to one and the
// silhouette subtraction zeroes the interior, so right at the edge the halo starts at about half of this
// and falls away outward; the interior itself stays at the terrain's own emission floor.
uniform float intensity : hint_range(0.0, 4.0) = 0.7;

// How the tiers are balanced. Measured off an 800x450 buffer, each level's halo fades to a tenth of the
// interior at roughly 1px, 3px, 6px, 9px and 19px out from a straight edge; the far tier below doubles
// that again, taking the finished halo to roughly 40px before the tap rings stretch it further.
//
// The weights sum to one and `intensity` carries brightness on its own. Keep it that way when retuning:
// the sum sets the halo's take-off amplitude at the terrain's edge, so drifting it changes how hard the
// rim glows while you are trying to change the falloff shape.
//
// The far tier must stay a minority share. Its level is a couple of dozen texels across, and however well
// the ring below hides that, whatever texel structure survives is weighted by this number.
//
// The two narrowest tiers, core and tight, are gone rather than merely weighted to zero. Both were
// dominated by level zero's hard silhouette, and after the subtraction they contributed almost nothing
// but a rim cliff right at the edge: the gradient of a blurred step scales with how narrow the blur is,
// so the narrow tiers are precisely the ones that reintroduce a hard outline. The terrain's own emission
// layer already holds those pixels at their floor in world space, so nothing was lost by dropping them.
//
// They were left as zeroed uniforms for a while, which cost two of this shader's texture fetches on
// every fragment of the buffer: GLSL cannot fold a uniform, so a multiply by zero still fetches first.
uniform float near_weight : hint_range(0.0, 1.0) = 0.10;
uniform float mid_weight : hint_range(0.0, 1.0) = 0.22;
uniform float wide_weight : hint_range(0.0, 1.0) = 0.38;
uniform float far_weight : hint_range(0.0, 1.0) = 0.30;

// How far each tier's tap ring reaches, in multiples of THAT level's texel size. This is what stands in
// for the progressive upsample the mip chain is meant to be paired with: a deep level read directly
// through plain bilinear shows its texel grid as ridges the size of whole tiles, so every deep tier is
// instead gathered through a ring that widens with the level it reads, which is a one-pass stand-in for
// upsampling the pyramid level by level.
//
// Keep it under about one texel. Past that the taps sit further apart than the blur under them, and a
// lone emissive tile stops reading as one halo and starts showing the ring as four lobes.
uniform float ring_spread : hint_range(0.0, 2.0) = 0.75;

// Whether the glow breathes. Lava is molten and moving, so a steady output reads as a flat decal. The
// pulse only rides the halo, the interior is subtracted out above, so nothing strobes the terrain itself.
uniform bool pulse_enabled = true;

// How quickly the glow breathes, in cycles per second.
uniform float pulse_speed : hint_range(0.0, 4.0) = 0.35;

// How far the brightness swings either side of its baseline. Kept small: the halo sits over dark cave
// floor, so even a slight swing reads clearly without flashing the whole screen edge.
uniform float pulse_depth : hint_range(0.0, 1.0) = 0.08;

// The level carrying the authored reach, written per frame from the camera's scale so the halo covers
// the same WORLD distance whatever the zoom. The tiers below hang off it a level apart, each reaching
// half as far as the one before, which is what turns a stack of blurs into one long falloff.
//
// Fractional levels are deliberate: the engine blends between mips, so the reach slides smoothly as
// the camera zooms instead of stepping whenever it crosses a power of two.
uniform float reach_level : hint_range(1.0, 8.0) = 4.0;

// The shallow tier stays pinned to the top of the chain. It draws the tight rim right against the
// terrain, which should look the same at any zoom. It is a property of the artwork's edge, not of
// how far the light travels.
const float NEAR_LEVEL = 1.0;

// Two decorrelated waves rather than one, so the breathing never lands on an obvious beat. Purely temporal,
// with no spatial term: anything keyed to screen position would swim as the camera moves.
float compute_pulse() {
	if (!pulse_enabled) return 1.0;

	float slow = sin(TIME * pulse_speed * TAU);
	float fast = sin(TIME * pulse_speed * TAU * 1.7 + 1.3);

	return 1.0 + (slow * 0.65 + fast * 0.35) * pulse_depth;
}

// Gathers one tier through the dual-filter upsample ring from Bjorge's 2015 bandwidth talk, with the tap
// spacing scaled to the texel size of the level being read.
//
// The scaling is the entire point. A deep mip read directly through plain bilinear shows its texel grid:
// at the coarsest level a texel spans whole tiles, and the bilinear tent ridges between texels stepped
// around the terrain as a hard grid the size of the artefact they were meant to soften. Spacing the taps
// by the level's own texel pitch makes the ring act as the missing tent upsample of that level, the same
// role the progressive upsample pass plays in a full bloom chain.
//
// Offsetting taps is also precisely what the oldest pass got wrong, but that pass offset a hard-edged
// full-resolution silhouette. This offsets levels already blurred at least as wide as the ring, where a
// ring widens the falloff rather than stamping a second outline.
//
// The buffer's pixel size arrives as a parameter because `SCREEN_PIXEL_SIZE` is a processor built-in:
// it exists inside `fragment` alone, and naming it here fails the whole shader's compile, which a
// ColorRect then presents as its plain white fill stretched over the entire composite.
vec3 sample_ring(vec2 uv, float level, vec2 pixel_size) {
	vec2 step_size = pixel_size * exp2(level) * ring_spread;
	vec3 axes = textureLod(emission_buffer, uv + vec2(-step_size.x * 2.0, 0.0), level).rgb;

	axes += textureLod(emission_buffer, uv + vec2(step_size.x * 2.0, 0.0), level).rgb;
	axes += textureLod(emission_buffer, uv + vec2(0.0, -step_size.y * 2.0), level).rgb;
	axes += textureLod(emission_buffer, uv + vec2(0.0, step_size.y * 2.0), level).rgb;

	// The diagonals sit half as far out and carry twice the weight, which is what makes the ring read as
	// round instead of as a plus sign.
	vec3 corners = textureLod(emission_buffer, uv + vec2(-step_size.x, -step_size.y), level).rgb;

	corners += textureLod(emission_buffer, uv + vec2(step_size.x, -step_size.y), level).rgb;
	corners += textureLod(emission_buffer, uv + vec2(-step_size.x, step_size.y), level).rgb;
	corners += textureLod(emission_buffer, uv + vec2(step_size.x, step_size.y), level).rgb;

	return (axes + corners * 2.0) / 12.0;
}

void fragment() {
	// The buffer's rgb is the emissive surface at its authored colour and intensity; blurring it
	// spreads each material's own hue. The transparent-black background fades every tier out
	// premultiplied-style, so nothing here needs the alpha channel at all.
	// The near tier reads plainly: its texels sit at or under a couple of screen pixels, so bilinear
	// already covers them and a ring would only blur detail that cannot alias in the first place.
	vec3 wash = textureLod(emission_buffer, SCREEN_UV, NEAR_LEVEL).rgb * near_weight;

	// Every deep tier goes through the ring, spaced to its own texel pitch, and each sits a level
	// below the last so their falloffs stack into one long curve rather than three separate haloes.
	// Clamped at the top of the chain so a zoomed-out camera collapses them together instead of
	// asking for levels above the mask itself.
	wash += sample_ring(SCREEN_UV, max(reach_level - 2.0, 0.0), SCREEN_PIXEL_SIZE) * mid_weight;
	wash += sample_ring(SCREEN_UV, max(reach_level - 1.0, 0.0), SCREEN_PIXEL_SIZE) * wide_weight;
	wash += sample_ring(SCREEN_UV, reach_level, SCREEN_PIXEL_SIZE) * far_weight;

	// Blending is off, so this replaces the mask in the buffer rather than adding to it. Alpha is held at one
	// because the composite multiplies by it on the way back out.
	COLOR = vec4(wash * intensity * compute_pulse(), 1.0);
}
