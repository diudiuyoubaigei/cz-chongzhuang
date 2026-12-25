shader_type canvas_item;
render_mode blend_add;

// EARTH ability impact: jagged fracture lines radiate out from the cast point as
// the effect plays, with a brief central impact flash, then everything fades.
// Drop-in alternative to ability_vfx.gdshader: same `vfx_color` + `progress`
// uniforms so AbilityVfx can swap it in without touching the tween. GL
// Compatibility safe: pure fragment math, no texture samplers.

uniform vec4 vfx_color : source_color = vec4(0.79, 0.54, 0.23, 1.0);
uniform float progress : hint_range(0.0, 1.0) = 0.0;

// Cheap per-segment hash so the spokes read as irregular fractures, not a star.
float hash(float n) {
	return fract(sin(n) * 43758.5453);
}

void fragment() {
	vec2 p = (UV - 0.5) * 2.0;            // -1..1 across the quad
	float r = length(p);
	float a = atan(p.y, p.x) / 6.2831853 + 0.5;   // 0..1 around the circle

	// Expanding fracture front: cracks reach outward as progress grows, stopping at the quad's
	// inscribed circle. Any further and the tips only exist where the quad's CORNERS reach them,
	// which flattens the fracture into a rectangle -- the same guard the rest of the ability_vfx
	// family applies through av_bound().
	float front = progress;

	// Jagged radial cracks: a set of spokes whose centre angle is jittered per
	// segment so the fractures look natural.
	float spokes = 9.0;
	float seg = floor(a * spokes);
	float jitter = (hash(seg) - 0.5) * 0.6;
	float within = fract(a * spokes + jitter);          // 0..1 inside each segment
	float crack = smoothstep(0.14, 0.0, abs(within - 0.5));

	// Reveal cracks only inside the expanding front, brightest right at the edge.
	float reach = smoothstep(front, front - 0.10, r);
	float body = crack * reach * smoothstep(0.0, 0.18, r) * smoothstep(1.0, 0.93, r);

	// Central impact flash, strongest at the start.
	float core = smoothstep(0.30, 0.0, r) * (1.0 - progress);

	// Global fade-out over the back half of the lifetime.
	float fade = 1.0 - smoothstep(0.65, 1.0, progress);

	float intensity = max(body, core) * fade;
	COLOR = vec4(vfx_color.rgb, intensity * vfx_color.a);
}
