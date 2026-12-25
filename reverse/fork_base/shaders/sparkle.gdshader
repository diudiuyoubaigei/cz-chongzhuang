shader_type canvas_item;

uniform float particle_count : hint_range(10, 80) = 30.0;
uniform float particle_speed : hint_range(0.01, 1.0) = 0.359;
uniform float radius : hint_range(0.002, 0.03) = 0.007;
uniform float brightness : hint_range(0, 1) = 0.255;
uniform float aspect_ratio : hint_range(1, 30) = 7.63;

float hash(float n) {
	return fract(sin(n) * 43758.5453);
}

// SDF for an upward-pointing triangle centered at origin.
float arrow_sdf(vec2 p, float half_w, float half_h) {
	p.y = -p.y; // Flip so it points up.
	p.x = abs(p.x);
	float slope = half_w / half_h;
	float d = max(p.y - half_h, p.x - slope * (half_h - p.y));
	return d;
}

void fragment() {
	vec2 pos = vec2(UV.x * aspect_ratio, UV.y);
	float glow = 0.0;

	// Arrow dimensions proportional to radius.
	float half_w = radius * aspect_ratio * 0.7;
	float half_h = radius * aspect_ratio * 1.2;

	for (float i = 0.0; i < 80.0; i += 1.0) {
		if (i >= particle_count) break;

		float base_x = hash(i * 1.37) * aspect_ratio;
		float phase = hash(i * 2.91);
		float speed = particle_speed * (0.6 + hash(i * 4.13) * 0.4);

		float py = fract(phase - TIME * speed);
		float wobble = sin(py * 6.283 + hash(i * 3.57) * 6.283) * 0.15;
		float px = base_x + wobble;

		float fade = smoothstep(0.0, 0.15, py) * smoothstep(1.0, 0.85, py);

		vec2 diff = pos - vec2(px, py);
		float d = arrow_sdf(diff, half_w, half_h);

		// Smooth edge with slight softness.
		glow += (1.0 - smoothstep(-0.001, 0.002, d)) * fade;
	}

	COLOR = vec4(0.3, 1.0, 0.3, glow * brightness);
}
