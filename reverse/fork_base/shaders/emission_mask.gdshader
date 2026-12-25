shader_type canvas_item;
render_mode unshaded;

// Draws emissive terrain as pure coverage into the glow's offscreen buffer.
//
// Only the shape matters here, so the colour is discarded and the art's alpha kept. The glow pass owns
// the emitted colour, which keeps it in one place rather than having to agree with a second copy baked
// into this buffer.
//
// Coverage is deliberately flat rather than the art itself. Lava is painted with dark crust between the
// molten veins, so blurring the artwork carries those holes straight into the glow and the flow lights up
// in patches; blurring a uniform mask spreads one even wash across the whole flow.

void fragment() {
	COLOR = vec4(1.0, 1.0, 1.0, texture(TEXTURE, UV).a);
}
