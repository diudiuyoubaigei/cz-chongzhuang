shader_type canvas_item;

// Recolours the grey guild-banner art to an arbitrary tint while keeping its pixel-art tonal steps.
//
// The nine shipped colour variants were exact palette swaps of one grey drawing, so the art is a
// short ramp of discrete tones rather than a greyscale gradient. A plain multiply collapses that
// ramp -- it can never lift a tone above the tint, so highlights darken and desaturate. Instead the
// base is decomposed into HSV and rebuilt with:
//
//   * value  -- a two-segment remap pinned so `anchor_colour`'s value lands exactly on the tint's,
//               with the segments either side stretched into the remaining head/foot room;
//   * chroma -- the base's (saturation, hue) carried across as a *Cartesian* offset from the anchor's.
//               Polar hue arithmetic is unusable here because the grey ramp's lightest tones are
//               nearly achromatic, so their hue is quantisation noise; a Cartesian offset bounds that
//               noise by the tone's own tiny chroma instead of amplifying it.
//
// Both operations are zero-preserving, so feeding the anchor colour back in as the tint reproduces
// the source texture pixel for pixel. The texture's own alpha is passed through untouched.
//
// This uniform's alpha is the intensity: how far the grey drawing is taken toward the tint, packed
// beside the colour the same way a hull's paint is. It is deliberately not an opacity. A flag that
// thinned out as its intensity dropped would read as a rendering fault rather than as a paler banner,
// and whatever sits behind it would show through the art. It scales the recolour factor at the foot of
// `fragment()` instead, so a half intensity leaves every tone half way between the grey it was drawn
// as and the colour it was asked for, and every pixel as solid as the artist drew it. Zero means zero
// here rather than "unset": the wire's never-set case is resolved to full when the int is unpacked, so
// an alpha that reaches the shader always means exactly what it says.
uniform vec4 tint_colour : source_color = vec4(0.6588, 0.7098, 0.6980, 1.0);

// The tone in the base art that the tint replaces exactly -- the grey ramp's light step, #A8B5B2.
// Every shipped variant recoloured this tone to its own name colour, so it is the artist's own anchor.
uniform vec4 anchor_colour : source_color = vec4(0.6588, 0.7098, 0.6980, 1.0);

// Head and foot room reserved so an extreme tint cannot flatten the ramp. A pure white tint with no
// headroom drives every tone at or above the anchor to 1.0 and the banner loses its shading; the
// clamp keeps a few steps of separation. The range spans every preset, so presets are never clamped.
uniform float min_value : hint_range(0.0, 0.5) = 0.12;
uniform float max_value : hint_range(0.5, 1.0) = 0.96;

// Near-black ink is left exactly as authored. The shipped variants all kept #10141F (and #1B1B1B on
// the small banners) identical rather than recolouring it, so the outline reads as ink at every tint.
uniform float protect_below : hint_range(0.0, 1.0) = 0.20;
uniform float protect_softness : hint_range(0.0, 0.5) = 0.05;

// Art drawn in colour carries its own hues across the tint, so a profile's coloured art is greyed first: laid on
// the anchor tone by its luminance, this luminance landing exactly on the anchor. Zero, the default, takes the art
// as drawn, which grey art already is.
uniform float grey_reference : hint_range(0.0, 1.0) = 0.0;

// A second colour the tint runs to down the art, as a profile banner runs from its primary colour at the top to
// its accent at the bottom. `run_rows` are the texture rows the run spans, a crop's own when the art is cut from
// a larger picture. Off by default, so the one tint holds across the art.
uniform bool run_down = false;
uniform vec4 run_colour : source_color = vec4(0.6588, 0.7098, 0.6980, 1.0);
uniform vec2 run_rows = vec2(0.0, 1.0);

// Modulate has to be captured here because `COLOR` reaches the fragment already multiplied by the
// texture, and the tint is computed from the raw texel. Without it the banner would ignore
// `Menu.set_content_dimmed`, staying bright while the panel behind a popup dims.
varying vec4 node_modulate;

vec3 rgb_to_hsv(vec3 colour) {
	float high = max(colour.r, max(colour.g, colour.b));
	float low = min(colour.r, min(colour.g, colour.b));
	float span = high - low;
	float hue = 0.0;

	if (span > 0.0) {
		if (high == colour.r) {
			hue = mod((colour.g - colour.b) / span, 6.0);
		} else if (high == colour.g) {
			hue = (colour.b - colour.r) / span + 2.0;
		} else {
			hue = (colour.r - colour.g) / span + 4.0;
		}
	}

	return vec3(hue * (TAU / 6.0), high > 0.0 ? span / high : 0.0, high);
}

vec3 hsv_to_rgb(vec3 hsv) {
	vec3 ramp = clamp(abs(mod(hsv.x * (6.0 / TAU) + vec3(0.0, 4.0, 2.0), 6.0) - 3.0) - 1.0, 0.0, 1.0);

	return hsv.z * mix(vec3(1.0), ramp, hsv.y);
}

// The base's chroma as a plane vector, so it can be offset without touching a hue angle.
vec2 chroma_of(vec3 hsv) {
	return hsv.y * vec2(cos(hsv.x), sin(hsv.x));
}

void vertex() {
	node_modulate = COLOR;
}

void fragment() {
	vec4 source = texture(TEXTURE, UV);

	// Coloured art goes grey first, on the anchor's own tone, so the tint alone colours it.
	if (grey_reference > 0.0) {
		float luminance = dot(source.rgb, vec3(0.299, 0.587, 0.114));

		source.rgb = clamp(anchor_colour.rgb * (luminance / grey_reference), 0.0, 1.0);
	}

	// Down a run the colour is the one at this row; otherwise it is the one tint.
	float along = clamp((UV.y - run_rows.x) / max(run_rows.y - run_rows.x, 0.0001), 0.0, 1.0);
	vec4 tint_at = run_down ? mix(tint_colour, run_colour, along) : tint_colour;

	vec3 base = rgb_to_hsv(source.rgb);
	vec3 anchor = rgb_to_hsv(anchor_colour.rgb);
	vec3 tint = rgb_to_hsv(tint_at.rgb);

	float target = clamp(tint.z, min_value, max_value);

	// Below the anchor the ramp is scaled into the foot room, above it into the head room. Both
	// segments reduce to the identity when the tint's value already equals the anchor's.
	float value = base.z <= anchor.z
		? target * (base.z / max(anchor.z, 0.0001))
		: target + (1.0 - target) * (base.z - anchor.z) / max(1.0 - anchor.z, 0.0001);

	vec2 chroma = chroma_of(tint) + chroma_of(base) - chroma_of(anchor);
	float saturation = min(length(chroma), 1.0);
	float hue = saturation > 0.0001 ? atan(chroma.y, chroma.x) : 0.0;

	vec3 tinted = hsv_to_rgb(vec3(hue, saturation, clamp(value, 0.0, 1.0)));

	// Ink passes through; everything above the band is fully recoloured.
	float recolour = smoothstep(protect_below - protect_softness, protect_below + protect_softness, base.z);

	// The intensity rides that same factor rather than a mix of its own, which is what stops a dimmed
	// tint from dragging protected ink toward the colour: scaling can only lower the factor, never
	// raise it. At full intensity the multiply is by one and this is the line it has always been.
	COLOR = vec4(mix(source.rgb, tinted, recolour * tint_at.a), source.a) * node_modulate;
}
