shader_type canvas_item;

// Target reticle drawn over the tile under the cursor while an ability is armed: four corner
// brackets around a faint fill, so the player can see exactly which tile the cast will land on.
//
// Edges are anti-aliased via fwidth rather than cut with step(). The brackets were previously hard
// step() masks, which alias into ragged staircases at any non-integer zoom -- the single biggest
// reason the targeting furniture read as unfinished next to the rest of the game.
//
// GL Compatibility safe: pure fragment math, no texture samplers.

uniform vec4 tint : source_color = vec4(1.0, 0.85, 0.25, 1.0);
uniform float bracket_length : hint_range(0.1, 0.5) = 0.28; // arm length as a fraction of the tile
uniform float thickness : hint_range(0.01, 0.2) = 0.07; // arm thickness as a fraction of the tile
uniform float corner_inset : hint_range(0.0, 0.2) = 0.04; // gap between the bracket and the tile edge
uniform float fill_opacity : hint_range(0.0, 0.3) = 0.07; // faint interior so the tile itself reads

void fragment() {
	// Distance to the nearest vertical / horizontal tile edge, pulled in by the inset so the
	// brackets sit just inside the tile rather than bleeding into its neighbours.
	float dx = min(UV.x, 1.0 - UV.x) - corner_inset;
	float dy = min(UV.y, 1.0 - UV.y) - corner_inset;

	float aa = max(fwidth(UV.x), 0.00001);

	// L-shaped corner brackets: a horizontal arm hugging the top/bottom edges near each corner,
	// plus a vertical arm hugging the left/right edges. Both ends of every arm are softened.
	float h_arm = (1.0 - smoothstep(thickness - aa, thickness + aa, dy))
		* (1.0 - smoothstep(bracket_length - aa, bracket_length + aa, dx));
	float v_arm = (1.0 - smoothstep(thickness - aa, thickness + aa, dx))
		* (1.0 - smoothstep(bracket_length - aa, bracket_length + aa, dy));

	// Clip anything the inset pushed outside the tile.
	float inside = smoothstep(-aa, aa, dx) * smoothstep(-aa, aa, dy);
	float bracket = clamp(h_arm + v_arm, 0.0, 1.0) * inside;

	// Gentle breathing pulse on the brackets, plus a constant faint fill.
	float pulse = 0.78 + 0.22 * sin(TIME * 4.5);

	COLOR = vec4(tint.rgb, max(bracket * pulse, fill_opacity) * tint.a);
}
