shader_type canvas_item;

varying vec4 modulate;

// Samples a nearest-filtered atlas with the texel boundary softened over one screen pixel, so tiles
// keep their hard pixel-art edges without shimmering as the camera moves between whole pixels.
//
// The mip level is fixed at zero on purpose. This used to derive one from the screen-space derivative
// with a pair of `log2`s, but the tilesets are imported WITHOUT mipmaps, so every level beyond the
// base clamps straight back to it: the whole calculation resolved to zero anyway, on every tile
// fragment of every layer, which is the largest surface in the frame. The derivative itself has to
// stay: it is what sets the width of the softened edge below.
vec4 texturePointSmooth(sampler2D tex, vec2 uv) {
    vec2 size = vec2(textureSize(tex, 0));
    vec2 pixel = vec2(1.0) / size;
    uv -= pixel * vec2(0.5);
    vec2 uv_pixels = uv * size;
    vec2 delta_pixel = fract(uv_pixels) - vec2(0.5);
    vec2 ddxy = fwidth(uv_pixels);
    return textureLod(tex, uv + (clamp(delta_pixel / ddxy, 0.0, 1.0) - delta_pixel) * pixel, 0.0);
}

void vertex() {
    modulate = COLOR;

}

void fragment() {
    vec4 Texture = texturePointSmooth(TEXTURE, UV);
    COLOR = Texture.rgba * modulate;
}