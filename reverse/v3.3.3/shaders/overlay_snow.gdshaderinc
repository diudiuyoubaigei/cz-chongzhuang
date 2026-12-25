// Falling snow, shared by the blizzard and the festive snowfall.
//
// One layer of flakes on a sheared, jittered lattice, each smeared along its own direction of travel. The
// blizzard stacks it into a storm; the snowfall stacks the same layers slower, sparser and softer. Kept in
// one place so the two never drift apart in how a single flake is drawn.
//
// Needs `ov_hash` from overlay_common.gdshaderinc, so include that first.

// One layer of falling snow.
//
// `field` is already-drifted surface space, `velocity` the direction the layer travels so the flake can
// be smeared along it, and `skew` shears the lattice so stacked layers never line up into a grid.
float snow_flakes(vec2 field, vec2 velocity, float spacing, float skew, float sparsity, float radius, float streak) {
	// The shear is what hides the lattice. An axis-aligned grid of dots is instantly readable as a grid,
	// and snow is exactly the subject where the eye is best at catching one.
	vec2 grid = vec2(field.x + field.y * skew, field.y) / spacing;
	vec2 cell = floor(grid);
	vec2 f = fract(grid);

	float seed = ov_hash(cell);

	if (seed < sparsity) return 0.0;

	// The jitter margin has to clear the flake's own footprint. A flake whose ellipse overruns its cell
	// is chopped flat at the border, and every chop lands on a lattice line, which advertises the exact
	// grid the shear above exists to hide.
	float extent = radius * 1.3 * max(streak, 1.0);
	float margin = clamp(extent * 1.05, 0.06, 0.45);

	// Two independent hashes: one seed driving both axes lines the survivors up along a diagonal.
	float other = ov_hash(cell + 41.7);
	vec2 centre = vec2(margin) + (1.0 - 2.0 * margin) * vec2(other, fract(seed * 13.17));

	// Un-shear before measuring. `f` lives in the sheared basis, so treating it as isotropic would draw
	// every flake as the same diagonal ellipse, at an angle that has nothing to do with the wind.
	vec2 delta = f - centre;

	delta = vec2(delta.x - delta.y * skew, delta.y);

	// Stretched along the flake's OWN direction of travel rather than straight down, so wind-driven snow
	// smears along the slant it is actually falling on.
	vec2 forward = normalize(velocity + vec2(0.0, 0.001));
	vec2 sideways = vec2(-forward.y, forward.x);
	vec2 aligned = vec2(dot(delta, sideways), dot(delta, forward) / streak);

	float scale = mix(0.6, 1.3, fract(seed * 5.77));

	// Soft all the way in. A hard-edged flake at this size aliases into a flickering pixel as it moves.
	return smoothstep(radius * scale, radius * scale * 0.2, length(aligned)) * mix(0.45, 1.0, other);
}
