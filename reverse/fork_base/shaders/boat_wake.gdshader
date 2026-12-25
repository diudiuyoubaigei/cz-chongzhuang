shader_type canvas_item;
render_mode blend_mix;

// Wake foam for boat wakes, one MultiMesh instance per stamped puff, written in
// world pixels by BoatWake.gd. Two kinds share the pool: stern churn puffs that
// spread into hollowing rings, and bow arm crests that glide outward to open the
// wake's V. Ageing, drifting and fading all run here off a single clock uniform,
// so a fading trail costs the CPU nothing.
// Instance custom data: x birth second, y strength, z kind and shape, w seed.
// A z below two is a churn puff carrying its shore pinched spread; two or above
// is an arm crest carrying two plus its turn flare.

// CPU clock in seconds, the same clock stamps record their birth on.
uniform float now = 0.0;

// Seconds a churn puff takes to spread out and vanish.
uniform float lifetime : hint_range(0.2, 6.0) = 1.7;

// Arm crest life as a fraction of the churn lifetime: the wave breaks and dies
// while the churned lane lingers, which is how a real wake orders them.
uniform float arm_life : hint_range(0.2, 1.0) = 0.62;

// Foam tint; alpha is the ceiling a full strength stamp starts from.
uniform vec4 foam_color : source_color = vec4(0.93, 0.98, 1.0, 0.8);

// Extra brightness on a fresh arm crest, so the breaking bow reads over the lane.
uniform float crest_gain : hint_range(0.5, 2.0) = 1.3;

// Puff widths an arm crest glides outward over its life, drawing the V open.
uniform float arm_drift : hint_range(0.0, 3.0) = 1.0;

// Cells a small boat's puff quad is snapped to, for the chunky pixel look.
uniform float pixel_cells : hint_range(4.0, 32.0) = 11.0;

// A small boat's churn puff and arm crest across, in pixels, which BoatWake.gd writes from its own constants. A
// larger hull's puffs are these scaled up, and snap to as many more cells, so its foam keeps the small boat's grain.
uniform float churn_across = 22.0;
uniform float arm_across = 10.0;

// Opacity levels the fade is posterised to; fewer reads more pixel art.
uniform float alpha_steps : hint_range(1.0, 8.0) = 3.0;

// Fraction of the ellipse a churn ripple hollows out to by end of life.
uniform float hollow_max : hint_range(0.0, 1.0) = 0.68;

varying float life;
varying float strength;
varying float shape;
varying float seed;
varying float kind;
varying float cells;

void vertex() {
	// INSTANCE_CUSTOM is a vertex builtin only, so decoding happens here and rides varyings over.
	kind = step(1.5, INSTANCE_CUSTOM.z);
	shape = INSTANCE_CUSTOM.z - 2.0 * kind;
	strength = INSTANCE_CUSTOM.y;
	seed = INSTANCE_CUSTOM.w;

	// The instance's x axis spans the puff across, so its length against a small boat's is the hull's scale.
	cells = pixel_cells * length(MODEL_MATRIX[0].xy) / mix(churn_across, arm_across, kind);

	// An arm crest lives a fraction of the churn lifetime, so each kind ages on its own span.
	float span = lifetime * mix(1.0, arm_life, kind);
	life = clamp((now - INSTANCE_CUSTOM.x) / span, 0.0, 1.0);

	// Spent or empty slots collapse to a point so a parked pool has no fill cost.
	if (life >= 1.0 || strength <= 0.0) {
		VERTEX = vec2(0.0);
	} else {
		// An arm crest glides along its outward x axis, opening the V as the row of
		// them ages. Drift follows speed, so the drawn angle holds the way Kelvin's
		// constant angle does, and a turn's flare throws the outer arm wider.
		float glide = 1.0 - (1.0 - life) * (1.0 - life);

		VERTEX.x += kind * arm_drift * glide * mix(0.45, 1.0, strength) * (1.0 + 0.7 * shape);
	}
}

void fragment() {
	// Quad space centred on the puff: for churn x runs across the beam and y along
	// the track; for an arm crest x runs outward and y along the arm itself.
	vec2 p = UV - vec2(0.5);

	// A per puff nudge, then a coarse cell snap, so foam reads as chunky pixels.
	p += (fract(vec2(seed * 13.73, seed * 7.31)) - 0.5) / cells;
	p = (floor(p * cells) + vec2(0.5)) / cells;

	float grow = 1.0 - (1.0 - life) * (1.0 - life);
	float reach = mix(0.55, 1.0, strength);
	float alpha = 0.0;

	if (kind > 0.5) {
		// A crest starts as a tight bright fleck and stretches along the arm as it
		// fades, so the wake's edges read as feathered lines rather than dots.
		float across = mix(0.5, 0.8, grow);
		float along = mix(0.55, 1.0, grow);
		float r = length(vec2(p.x / (across * reach), p.y / (along * reach))) * 2.0;
		float fade = pow(1.0 - life, 1.15) * mix(0.55, 1.0, strength);

		alpha = step(r, 1.0) * fade * crest_gain * (1.0 + 0.2 * shape);
	} else {
		// Churn spreads across the beam as it ages; the shore cap pinches it short.
		float across = mix(0.35, max(shape, 0.35), grow);
		float along = mix(0.60, 0.85, grow);
		float r = length(vec2(p.x / (across * reach), p.y / (along * reach))) * 2.0;

		// A young puff is a solid dab that hollows into a ripple ring as it spreads.
		float hole = hollow_max * smoothstep(0.25, 0.9, life);

		alpha = step(r, 1.0) * step(hole, r) * pow(1.0 - life, 1.3) * strength;
	}

	// Posterised fade, so the trail steps down the way pixel art does. The rounding offset is the
	// puff's own seed rather than a half, which is what keeps the steps from landing together: a
	// constant offset moves every puff across a threshold at the same age, and since stamps are laid
	// at a fixed spacing the puffs of that age are adjacent, so whole bands of the trail blinked out
	// at once. Dithered per puff, each one crosses at its own age and the wake thins out instead.
	alpha = floor(min(alpha, 1.0) * alpha_steps + seed) / alpha_steps;

	COLOR = vec4(foam_color.rgb, foam_color.a * alpha);
}
