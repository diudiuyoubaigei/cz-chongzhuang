shader_type canvas_item;
render_mode unshaded;

// Raises emissive terrain to a brightness floor.
//
// This is the emission channel, and it is deliberately NOT derived from how bright the art already is.
// Lava is painted with dark crust between the molten veins, so anything keyed off existing brightness,
// bloom, thresholds, blurs, lifts the veins and leaves the crust behind, and the flow glows in blotches.
//
// `unshaded` is the other half of this. An emissive surface emits rather than receives, so lamps must
// not add on top of it: a torch standing over lava would otherwise stack its light onto terrain already
// at its emission floor and blow the overlap out. Unshaded also means the darkness overlay cannot
// multiply the emission away, which is the same reason the glow pass uses it.
//
// The lift raises a pixel's BRIGHTNESS and leaves its colour alone.
//
// Blending toward the emission colour pulls everything to one flat wash and the tile stops reading as
// lava. Taking the greater of the two per CHANNEL is no better, and is what this used to do: a deep
// red ember is dark in green and blue, so a floor lifts those two and leaves red where it was,
// which is the definition of draining the colour out of it. A pixel at saturation 0.93 came out at
// 0.64, and the whole flow read pale and flat no matter what the glow above it did.
//
// Scaling the pixel until its strongest channel reaches the floor raises exactly what was too dark
// while every channel keeps its ratio to the others, so the ember stays an ember and only the crust
// between the veins comes up. Pixels with no colour at all have no ratio to preserve and take the
// emitted colour directly.

// The colour the terrain emits, from the tileset's `light` property. Its ALPHA is the material's
// intensity dial: it scales the whole lifted surface, so a map can author a subdued flow whose cast
// light still reaches far: surface brightness and light reach are deliberately separate levers.
uniform vec4 emission_colour : source_color = vec4(1.0, 0.43, 0.1, 1.0);

// How much of that colour forms the floor. Raise until the darkest crust stops reading as a hole; the
// trade is that the higher it goes the more of the art's own variation it swallows.
uniform float floor_level : hint_range(0.0, 1.0) = 0.85;

void fragment() {
	vec4 source = texture(TEXTURE, UV);

	vec3 emission_floor = emission_colour.rgb * floor_level;

	// Both measured by their strongest channel: that is what decides how bright a colour reads, and
	// comparing like for like is what lets the lift below be a pure brightness change.
	float floor_level_value = max(max(emission_floor.r, emission_floor.g), emission_floor.b);
	float source_value = max(max(source.r, source.g), source.b);

	// Scaled, not clamped. Multiplying every channel by the same amount moves the pixel straight up
	// in brightness with its hue and saturation intact; anything already at or above the floor is
	// multiplied by one and passes through untouched.
	vec3 lifted = source_value > 0.001
			? source.rgb * (max(source_value, floor_level_value) / source_value)
			: emission_floor;

	// Coverage still comes from the art, so a partially transparent edge tile fades out rather than
	// stamping a hard square. The glow buffer mirrors these same pixels, so the alpha-dimmed surface
	// carries its dimmed colour into the halo for free.
	COLOR = vec4(lifted * emission_colour.a, source.a);
}
