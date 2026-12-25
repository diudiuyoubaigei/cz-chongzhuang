// The livery's paints and the nine motions of the animated ones, shared by the boat shader and the picker's swatch.
//
// A part's paint is eight colours, darkest to lightest (`ramps`). An animated paint adds up to two more ramps it
// moves to (`shifts`), a motion and a loop length. Every client reads the same clock, a server-synced count of
// seconds into a shared 60 s loop, so every player sees the same frame of the same paint at the same moment.
//
// Pixel art rules hold in motion: the clock steps at 10 a second, every colour out is a ramp colour, a shift
// colour or a crossfade of two cut into whole steps, and every pattern is placed on whole pixels of the sprite's
// own animation frame, so a bob or a turn never moves it. All the maths after the clock is integer maths (integer
// hashes, a cosine table), so every GPU picks the same pixels. No loops, no derivatives, no textures: GL
// Compatibility safe. A part without a motion costs one array read, as the static livery always did.
//
// The reference, line for line, is `Workspace/plans/animated-boat-paints/motion.py`. Integer `/` and `%` only
// ever see non-negative operands here, since GLSL ES leaves negative ones undefined.

// =============================================================================
// UNIFORMS
// =============================================================================

// Eight colours a part, darkest to lightest, at part * 8 + step. The parts are `Modules.BoatPart`: hull, trim,
// sail, accent.
uniform vec4 ramps[32];

// Two more ramps a part, at part * 16 + shift * 8 + step: the colours an animated paint moves to.
uniform vec4 shifts[64];

// `Enums.PaintMotion` ordinal a part: 0 none (the still ramp), 1 hue, 2 flow, 3 aurora, 4 waves, 5 shimmer,
// 6 sparkle, 7 pulse, 8 lava, 9 storm. All zero under reduced effects.
uniform ivec4 motions = ivec4(0);

// Seconds a loop takes, a part. Each divides 60.
uniform vec4 periods = vec4(1.0);

// Seconds into the shared 60 s loop: fposmod(server time in ms, 60000) / 1000.
uniform float paint_clock = 0.0;

// The animation frame in texels (a sheet's width / hframes, height / vframes). Patterns sit inside it. Zero means
// the whole texture.
uniform vec2 frame_size = vec2(0.0);

// =============================================================================
// SHAPE CONSTANTS (the same numbers stand in motion.py)
// =============================================================================

const int BPM_FLOW_CYCLE = 60;
const int BPM_FLOW_BAND = 20;
const int BPM_AURORA_CYCLE = 48;
const int BPM_AURORA_SWAY_ROWS = 24;
const int BPM_AURORA_SWAY = 3;
const int BPM_WAVE_ROWS = 12;
const int BPM_WAVE_SPAN = 16;
const int BPM_WAVE_LIFT = 2;
const int BPM_GLINT_SPACING = 160;
const int BPM_GLINT_TRAIL = 12;
const uint BPM_SPARK_CHANCE = 205u;
const int BPM_PULSE_LAG = 16;
const int BPM_LAVA_DRIFT = 12;
const int BPM_STORM_DRIFT = 10;
const int BPM_STORM_TWIN_WIDTH = 128;

// cos(k * 3 degrees) * 4096 for k = 0 to 30: a quarter of the 120-step circle every turn uses.
const int BPM_COS_Q[31] = int[](4096, 4090, 4074, 4046, 4006, 3956, 3896, 3824, 3742, 3650, 3547, 3435, 3314,
		3183, 3044, 2896, 2741, 2578, 2408, 2231, 2048, 1860, 1666, 1468, 1266, 1060, 852, 641, 428, 214, 0);

// =============================================================================
// HELPERS
// =============================================================================

// The shared clock in tenths of a second, 0 to 599.
int bpm_tick() {
	return clamp(int(floor(paint_clock * 10.0)), 0, 599);
}

// A uniform colour as 0..255 integers. A colour set from #rrggbb holds whole 255ths, so this rounds back exactly.
ivec3 bpm_rgb(vec4 c) {
	return ivec3(c.rgb * 255.0 + 0.5);
}

ivec3 bpm_ramp(int part, int step) {
	return bpm_rgb(ramps[part * 8 + step]);
}

ivec3 bpm_shift(int part, int shift, int step) {
	return bpm_rgb(shifts[part * 16 + shift * 8 + step]);
}

int bpm_motion(int part) {
	if (part == 0) {
		return motions.x;
	}

	if (part == 1) {
		return motions.y;
	}

	if (part == 2) {
		return motions.z;
	}

	return motions.w;
}

// A part's loop in ticks.
int bpm_loop(int part) {
	float seconds = periods.w;

	if (part == 0) {
		seconds = periods.x;
	} else if (part == 1) {
		seconds = periods.y;
	} else if (part == 2) {
		seconds = periods.z;
	}

	return max(int(seconds * 10.0 + 0.5), 1);
}

// lowbias32 of three ints mixed by three primes.
uint bpm_hash(int a, int b, int c) {
	highp uint x = (uint(a) * 73856093u) ^ (uint(b) * 19349663u) ^ (uint(c) * 83492791u);
	x ^= x >> 16u;
	x *= 2146121005u;
	x ^= x >> 15u;
	x *= 2221713035u;
	x ^= x >> 16u;
	return x;
}

// Triangle wave of a non-negative int: amp at 0 and at period, 0 halfway. period is even.
int bpm_tri(int v, int period, int amp) {
	int mid = period / 2;
	return (abs(v % period - mid) * amp) / mid;
}

// cos(k / 120 of a turn) * 4096, k non-negative.
int bpm_cos(int k) {
	int a = k % 120;
	int q = a / 30;
	int r = a % 30;

	if (q == 0) {
		return BPM_COS_Q[r];
	}

	if (q == 1) {
		return -BPM_COS_Q[30 - r];
	}

	if (q == 2) {
		return -BPM_COS_Q[r];
	}

	return BPM_COS_Q[30 - r];
}

int bpm_sin(int k) {
	return bpm_cos(k + 90);
}

// A crossfade cut into whole steps: k of n of the way from a to b.
ivec3 bpm_mix(ivec3 a, ivec3 b, int k, int n) {
	return (a * (n - k) + b * k + n / 2) / n;
}

// Turn a colour's hue by turn / 120 of a circle in YIQ, keeping its luma.
ivec3 bpm_hue(ivec3 c, int turn) {
	highp int y = 299 * c.r + 587 * c.g + 114 * c.b;
	highp int i = 596 * c.r - 274 * c.g - 322 * c.b;
	highp int q = 211 * c.r - 523 * c.g + 312 * c.b;
	highp int cs = bpm_cos(turn);
	highp int sn = bpm_sin(turn);
	highp int i2 = (i * cs - q * sn) >> 12;
	highp int q2 = (i * sn + q * cs) >> 12;
	highp int y2 = y * 1000 + 500000;
	highp ivec3 o = ivec3(y2 + 956 * i2 + 621 * q2, y2 - 272 * i2 - 647 * q2, y2 - 1106 * i2 + 1703 * q2);
	return clamp(max(o, ivec3(0)) / 1000000, ivec3(0), ivec3(255));
}

// Value noise 0..255 on a grid of 2^cell_shift px, the field carried round a circle of `radius` px by turn / 120,
// so it loops. Four lattice hashes, bilinear in integers.
int bpm_noise(ivec2 p, int turn, int radius, int cell_shift, int seed) {
	int dx = (radius * bpm_cos(turn)) >> 12;
	int dy = (radius * bpm_sin(turn)) >> 12;
	int qx = p.x + dx + 64;
	int qy = p.y + dy + 64;
	int cx = qx >> cell_shift;
	int cy = qy >> cell_shift;
	int size = 1 << cell_shift;
	int fx = qx & (size - 1);
	int fy = qy & (size - 1);
	int h00 = int(bpm_hash(cx, cy, seed) >> 24u);
	int h10 = int(bpm_hash(cx + 1, cy, seed) >> 24u);
	int h01 = int(bpm_hash(cx, cy + 1, seed) >> 24u);
	int h11 = int(bpm_hash(cx + 1, cy + 1, seed) >> 24u);
	highp int top = h00 * (size - fx) + h10 * fx;
	highp int bot = h01 * (size - fx) + h11 * fx;
	return (top * (size - fy) + bot * fy) >> (2 * cell_shift);
}

// A pixel's twinkle at tick t: 0 dark, 1 dim, 2 bright. A chosen pixel twinkles once a loop, dim, bright, dim,
// at its own hashed moment. Big stars, one in four, also light their four neighbours at their brightest.
int bpm_star(ivec2 p, int step, int t, int n, bool big_only) {
	uint h = bpm_hash(p.x + 4096, p.y + 4096, 7919);
	bool chosen = (h & 1023u) < BPM_SPARK_CHANCE && step >= 2;

	if (big_only) {
		chosen = chosen && ((h >> 20u) & 3u) == 0u;
	}

	if (!chosen) {
		return 0;
	}

	int age = (t + n - int((h >> 10u) % uint(n))) % n;

	if (age == 1) {
		return 2;
	}

	return (age == 0 || age == 2) ? 1 : 0;
}

// How far the part lights toward the lightning ramp at tick t, of 4: a 0.2 s flash and a tick of afterglow, then a
// weaker 0.2 s flash 0.3 s on. Never past half, so the bolt is the brightest thing on the part.
int bpm_storm_level(int t, int n) {
	int at = t - (n * 2) / 3;

	if (at == 0 || at == 1) {
		return 2;
	}

	return (at == 2 || at == 5 || at == 6) ? 1 : 0;
}

// Whether the bolt shows at tick t: during the two flashes, not the afterglow.
bool bpm_storm_bolt(int t, int n) {
	int at = t - (n * 2) / 3;
	return at == 0 || at == 1 || at == 5 || at == 6;
}

// =============================================================================
// MOTIONS
// =============================================================================

// The colour of one painted pixel, 0..255. part is the target part, step its shade, p the pixel inside its
// animation frame and frame that frame's size.
ivec3 bpm_animate(int motion, int part, int s, ivec2 p, ivec2 frame) {
	int tick = bpm_tick();
	int n = bpm_loop(part);
	int t = tick % n;
	ivec3 base = bpm_ramp(part, s);

	// One hue circle per loop, and one more laid along the frame's diagonal, so a rainbow rolls across the
	// part, cut into 24 steps of 15 degrees.
	if (motion == 1) {
		int turn = (t * 120) / n + ((p.x + p.y) * 120) / (frame.x + frame.y);
		return bpm_hue(base, (turn / 5) * 5);
	}

	// Three diagonal bands of 20 px, the last 6 px of each fading into the next in three steps, one cycle a loop.
	if (motion == 2) {
		int r = (p.x + p.y + BPM_FLOW_CYCLE * 64 - (t * BPM_FLOW_CYCLE) / n) % BPM_FLOW_CYCLE;
		int band = r / BPM_FLOW_BAND;
		int into = r % BPM_FLOW_BAND;
		ivec3 cur = band == 0 ? base : bpm_shift(part, band - 1, s);
		int next = (band + 1) % 3;
		ivec3 nxt = next == 0 ? base : bpm_shift(part, next - 1, s);
		return bpm_mix(cur, nxt, max(into - (BPM_FLOW_BAND - 8), 0) / 2, 4);
	}

	// Two curtains, one of each shift, swaying with the row and drifting one cycle a loop.
	if (motion == 3) {
		int sway = bpm_tri(p.y + (t * BPM_AURORA_SWAY_ROWS) / n, BPM_AURORA_SWAY_ROWS, BPM_AURORA_SWAY);
		int r = (p.x + sway + BPM_AURORA_CYCLE * 64 - (t * BPM_AURORA_CYCLE) / n) % BPM_AURORA_CYCLE;
		int mid = BPM_AURORA_CYCLE / 2;
		int curtain = r < mid ? 0 : 1;
		int dist = abs(r % mid - 6);

		if (dist < 4) {
			return bpm_shift(part, curtain, dist < 2 ? min(s + 1, 7) : s);
		}

		if (dist < 6) {
			return bpm_mix(base, bpm_shift(part, curtain, s), 1, 2);
		}

		return base;
	}

	// Swells roll down the part, two a loop; each crest line rises and falls as it runs sideways.
	if (motion == 4) {
		int lift = bpm_tri(p.x + (t * BPM_WAVE_SPAN) / n, BPM_WAVE_SPAN, BPM_WAVE_LIFT);
		int r = (p.y + lift + BPM_WAVE_ROWS * 64 - (t * BPM_WAVE_ROWS * 2) / n) % BPM_WAVE_ROWS;

		if (r == 0) {
			return bpm_shift(part, 0, min(s + 3, 7));
		}

		if (r == 1) {
			return bpm_shift(part, 0, min(s + 1, 7));
		}

		if (r == 2) {
			return bpm_shift(part, 0, s);
		}

		if (r == 3) {
			return bpm_mix(base, bpm_shift(part, 0, s), 1, 2);
		}

		return base;
	}

	// A 2 px glint with a halo each side and a thin second sheen, then a trail of glitter thinning out.
	if (motion == 5) {
		int r = ((t * BPM_GLINT_SPACING) / n + BPM_GLINT_SPACING * 64 - p.x - p.y) % BPM_GLINT_SPACING;

		if (r < 2) {
			return bpm_shift(part, 0, min(s + 3, 7));
		}

		if (r == 2 || r == BPM_GLINT_SPACING - 1) {
			return bpm_shift(part, 0, min(s + 1, 7));
		}

		if (r == 4) {
			return bpm_shift(part, 0, min(s + 2, 7));
		}

		if (r >= 6 && r < 6 + BPM_GLINT_TRAIL) {
			int h = int(bpm_hash(p.x, p.y, 31) & 31u);

			if (h < BPM_GLINT_TRAIL + 6 - r) {
				return bpm_shift(part, 0, min(s + 2, 7));
			}
		}

		return base;
	}

	// Stars twinkle in and out, each once a loop at its own moment.
	if (motion == 6) {
		int star = bpm_star(p, s, t, n, false);

		if (star == 2) {
			return bpm_shift(part, 0, 7);
		}

		if (star == 1) {
			return bpm_shift(part, 0, 5);
		}

		if (bpm_star(p + ivec2(1, 0), 7, t, n, true) == 2 || bpm_star(p + ivec2(-1, 0), 7, t, n, true) == 2
				|| bpm_star(p + ivec2(0, 1), 7, t, n, true) == 2 || bpm_star(p + ivec2(0, -1), 7, t, n, true) == 2) {
			return bpm_shift(part, 0, 4);
		}

		return base;
	}

	// The part breathes up to its shift and back in four steps each way, the waterline first.
	if (motion == 7) {
		int lag = ((frame.y - 1 - p.y) * BPM_PULSE_LAG) / frame.y;
		int tl = (t + n - lag) % n;
		int rise = max((n * 3) / 10, 1);
		int hold = n / 10;
		int level = 0;

		if (tl < rise) {
			level = ((tl + 1) * 4) / rise;
		} else if (tl < rise + hold) {
			level = 4;
		} else if (tl - rise - hold < rise) {
			level = 4 - ((tl - rise - hold + 1) * 4) / rise;
		}

		return bpm_mix(base, bpm_shift(part, 0, s), level, 4);
	}

	// Cracks along the middle contour of a drifting noise field, their width breathing once a loop.
	if (motion == 8) {
		int v = bpm_noise(p, (t * 120) / n, BPM_LAVA_DRIFT, 3, 1013);
		int dist = abs(v - 128);
		int width = 8 + bpm_tri((t * 16) / n, 16, 6);

		if (dist * 3 < width) {
			return bpm_shift(part, 0, min(s + 2, 7));
		}

		if (dist < width) {
			return bpm_shift(part, 0, s);
		}

		return base;
	}

	// Churning cloud one step either side of the paint, and twice a loop a flash with a bolt.
	if (motion == 9) {
		int v = bpm_noise(p, (t * 120) / n, BPM_STORM_DRIFT, 4, 2027);
		ivec3 out_colour = base;

		if (v < 88) {
			out_colour = bpm_ramp(part, max(s - 1, 0));
		} else if (v > 168) {
			out_colour = bpm_ramp(part, min(s + 1, 7));
		}

		int level = bpm_storm_level(t, n);

		if (level == 0) {
			return out_colour;
		}

		out_colour = bpm_mix(out_colour, bpm_shift(part, 0, s), level, 4);

		if (bpm_storm_bolt(t, n)) {
			// The bolt's column changes every loop; a wide frame takes a second one half a span on.
			uint h = bpm_hash(tick / n, 0, 4241);
			int span = max((frame.x * 3) / 5, 1);
			int along = int((h >> 8u) % uint(span));
			int zig = bpm_tri(p.y + int((h >> 4u) & 15u), 12, 4);
			int off = abs(p.x + 2 - frame.x / 5 - along - zig);

			if (frame.x >= BPM_STORM_TWIN_WIDTH) {
				int zig2 = bpm_tri(p.y + int((h >> 12u) & 15u), 12, 4);
				off = min(off, abs(p.x + 2 - frame.x / 5 - (along + span / 2) % span - zig2));
			}

			if (off == 0) {
				return bpm_shift(part, 0, 7);
			}

			if (off == 1) {
				return bpm_shift(part, 0, 5);
			}
		}

		return out_colour;
	}

	return base;
}

// The painted colour of one pixel of a part at its step. A part with no motion is its ramp, as ever.
vec3 bpm_colour(int part, int step, ivec2 p, ivec2 frame) {
	int motion = bpm_motion(part);

	if (motion == 0) {
		return ramps[part * 8 + step].rgb;
	}

	return vec3(bpm_animate(motion, part, step, p, frame)) / 255.0;
}
