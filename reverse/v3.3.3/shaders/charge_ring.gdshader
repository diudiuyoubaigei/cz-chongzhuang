shader_type canvas_item;

// Radial charge-up ring for channeled abilities (Aimed Shot, Phantom Volley). Sits above the caster and
// fills clockwise from 12 o'clock as `progress` goes 0->1 over the cast, then pops white-hot at 100%.
//
// The previous version drew a flat grey donut with a hard-edged arc swept across it, which is what made a
// channel read as placeholder UI parked on the character. Three things fix that, and they are the same
// ideas the cast-range reticle uses:
//
//   1. A LEADING HEAD. A progress arc with a bright, trailing-off tip reads as something being charged;
//      a uniformly lit wedge reads as a bar. This is the single biggest difference and it costs one
//      wrapped subtraction.
//   2. The glow is confined to the FILLED arc. It previously washed the whole ring, so the empty track lit
//      up blue as the cast neared completion and the fill stopped meaning anything.
//   3. The track is a recessed groove rather than an opaque band, so the character stays readable and the
//      ring reads as carved rather than pasted on.
//
// Faked glow via alpha falloff, since GL Compatibility has no HDR glow buffer.

uniform float progress : hint_range(0.0, 1.0) = 0.0; // driven 0->1 by ChargeRing.gd over the cast
uniform float snap : hint_range(0.0, 1.0) = 0.0; // 0->1->0 completion flash, fired at 100%
// Ring geometry as a fraction of the quad. The quad (charge_ring.tscn) is deliberately much larger than
// the ring so the snap expansion and the bloom have somewhere to go: at the old radii the glow ran past
// the ColorRect and was clipped flat against its edges, which read as the ring being cut off.
//
// Band thickness is (outer - inner) / 2 * quad_size, so these give a ~3px band on the 64px quad.
uniform float inner_radius : hint_range(0.0, 0.99) = 0.562; // hollow ring so the character stays readable
uniform float outer_radius : hint_range(0.0, 1.0) = 0.656;
uniform float edge_softness : hint_range(0.0005, 0.05) = 0.012; // anti-alias width
uniform float start_offset : hint_range(0.0, 1.0) = 0.0; // rotate where 0% begins (0 = top)
uniform bool clockwise = true;

// Throb rate in radians/second, ~1.4 Hz. A constant rather than a uniform now: the phase is anchored
// to completion below, and a caller free to change the rate could move where the last crest lands.
const float PULSE_RATE = 9.0;

uniform float pulse_threshold : hint_range(0.0, 1.0) = 0.7; // begin throbbing here
uniform float wind_up = 1.0; // the cast's length in seconds (driver-set); anchors the throb to completion
uniform float spawn : hint_range(0.0, 1.0) = 1.0; // 0->1 arrival and 1->0 departure, so the ring never blinks
uniform float bloom_width : hint_range(0.0, 0.3) = 0.08; // faked outer glow falloff

// Length of the bright head at the advancing tip, in TURNS. Short enough to read as a point of light
// rather than a second wedge; it trails off backwards along the arc already drawn.
uniform float head_length : hint_range(0.01, 0.4) = 0.09;

// How much brighter the head is than the arc behind it.
uniform float head_gain : hint_range(0.0, 2.0) = 1.0;

uniform vec4 fill_color : source_color = vec4(0.30, 0.75, 1.00, 1.0); // cool blue = friendly windup
uniform vec4 track_color : source_color = vec4(0.10, 0.12, 0.18, 0.35); // unfilled groove
uniform vec4 snap_color : source_color = vec4(1.0, 1.0, 0.9, 1.0); // white-hot pop

// TAU is a Godot 4 shader built-in (6.283185...), so we use it directly below.

void fragment() {
    vec2 uv = UV - 0.5;
    float dist = length(uv) * 2.0; // 0 at center, ~1 at edge

    // snap briefly expands the ring outward for a "pop".
    float outer_r = outer_radius + snap * 0.06;
    float bloom_r = outer_r + bloom_width;

    float outer = smoothstep(outer_r + edge_softness, outer_r - edge_softness, dist);
    float inner = smoothstep(inner_radius - edge_softness, inner_radius + edge_softness, dist);
    float ring = outer * inner;

    // Position across the band, 0 at the inner lip and 1 at the outer. Used to shade the groove so the
    // ring has some depth instead of reading as a flat cut-out.
    float across = clamp((dist - inner_radius) / max(outer_r - inner_radius, 0.0001), 0.0, 1.0);
    float bevel = 1.0 - abs(across - 0.5) * 2.0;

    // angle 0..1 starting at 12 o'clock.
    float ang = atan(uv.y, uv.x);
    float a = fract(ang / TAU + 0.25 + start_offset);
    if (clockwise) a = 1.0 - a;

    float ang_soft = edge_softness * 2.0;

    // Gated on progress leaving zero: the angular smoothstep otherwise resolves to a partial value right
    // at the start angle, leaving a lit sliver sitting at 12 o'clock on an untouched ring.
    float started = smoothstep(0.0, 0.02, progress);
    float filled = smoothstep(a - ang_soft, a + ang_soft, progress) * started;

    // Distance BACKWARDS from the advancing tip, along the arc already drawn. Zero at the head, growing
    // toward the start, so the head is a bright point that trails off into the arc behind it.
    float behind = max(progress - a, 0.0);
    float head = (1.0 - smoothstep(0.0, head_length, behind)) * filled;

    // The head retires into the snap flash at 100%.
    head *= 1.0 - snap;

    // Throb near completion, applied to the FILLED arc only.
    float charge = clamp((progress - pulse_threshold) / max(1.0 - pulse_threshold, 0.001), 0.0, 1.0);

    // Beaten BACKWARDS from completion rather than off the global clock, so the last crest lands
    // exactly on 100% and the ones before it are beats worth counting. On TIME the phase was whatever
    // the wall clock happened to read, so a channel could finish at the bottom of a dim. Squared
    // because a raw cosine spends as long lit as dark, which hums; this rests, then crests.
    float until = max(1.0 - progress, 0.0) * wind_up;
    float pulse = 0.5 + 0.5 * cos(until * PULSE_RATE);

    pulse *= pulse;

    float glow = charge * pulse * filled;

    // Faked outer glow, likewise tied to the filled arc so the empty track never blooms.
    float bloom = smoothstep(bloom_r, outer_r, dist) * smoothstep(inner_radius, outer_r, dist);
    bloom *= charge * filled;

    // Groove first, then the fill, then the head riding on top of it.
    vec3 rgb = mix(track_color.rgb, fill_color.rgb, filled);

    rgb += fill_color.rgb * glow * 0.5;
    rgb = mix(rgb, snap_color.rgb, clamp(head * head_gain, 0.0, 1.0));
    rgb = mix(rgb, snap_color.rgb, snap);

    // The bevel lifts the middle of the band and lets the lips fall away, giving the ring some thickness.
    float band = ring * mix(0.72, 1.0, bevel);

    float alpha = band * mix(track_color.a, fill_color.a, filled);

    alpha += band * head * 0.5;
    alpha += bloom * fill_color.a * (0.25 + 0.35 * pulse);
    alpha = mix(alpha, max(alpha, ring), snap);
    alpha += snap * (ring + bloom) * 0.5;

    COLOR = vec4(rgb, clamp(alpha, 0.0, 1.0) * spawn);
}
