shader_type canvas_item;
render_mode unshaded, blend_add;

// Adds the finished halo over the frame, dimmed wherever the frame is already bright.
//
// This replaces a mask-silhouette subtraction that used to live inside the blur pass. Subtracting the
// mask protected the floored interior from being brightened twice, but the mask is made of tiles:
// anything that is not a tile standing inside the flow's boundary, a tree, a rock, someone walking,
// was counted as lava, received no halo at all, and the glow cut off in a hard edge around it.
//
// Brightness is what the subtraction was actually standing in for, and the frame already knows it per
// pixel. Whatever stands dark over the flow gets the full wash, whether it is crust, a cliff base, or
// an entity that walked in after the mask was stamped. `unshaded` keeps the darkness overlay from
// multiplying the addition away, exactly like the terrain's own emission floor.
//
// How much light a pixel accepts is decided by its HEADROOM, how far its fullest channel is from
// saturating: rather than by how bright it looks. That distinction is the whole fix.
//
// Any way of adding light desaturates a surface whose brightest channel has already maxed out: on
// lava the red is already at full, so every further contribution can only land in green and blue, and
// the flow slides toward pale yellow. Scaling the addition down uniformly (by luminance, say) dims
// that without preventing it, and a screen blend actively causes it, since screening distributes
// light strictly into the channels with room left.
//
// Measuring the largest channel instead means a pixel that is about to lose its hue takes no light at
// all. Lava keeps exactly the colour its own emission floor gives it, dark rock beside it still takes
// the full wash, and everything between them fades across smoothly.

// The frame beneath the composite. Read without mipmaps: one plain backbuffer copy at this draw.
uniform sampler2D screen : hint_screen_texture, repeat_disable, filter_nearest;

// Overall strength of the added light, before the headroom term below.
uniform float strength : hint_range(0.0, 2.0) = 1.0;

// How sharply a pixel stops accepting light as it runs out of headroom. One fades it off linearly;
// higher values protect bright surfaces harder while leaving dark ground almost untouched.
uniform float headroom_falloff : hint_range(0.5, 4.0) = 2.0;

void fragment() {
	vec4 glow = texture(TEXTURE, UV);
	vec3 beneath = textureLod(screen, SCREEN_UV, 0.0).rgb;

	// The fullest channel, not the perceived brightness: it is the one that runs out first, and the
	// moment it does the hue starts shifting.
	float fullest = max(max(beneath.r, beneath.g), beneath.b);
	float headroom = pow(max(1.0 - fullest, 0.0), headroom_falloff);

	COLOR = vec4(glow.rgb * strength * headroom, glow.a);
}
