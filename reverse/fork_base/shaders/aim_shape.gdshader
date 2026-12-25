shader_type canvas_item;

// Aim-preview footprint for shaped abilities: the cone wedge (Cleaving Strike, Phantom Volley) and the
// lane (Double Tap, Precise Strike), drawn while the ability is armed.
//
// Both were a flat translucent Polygon2D with a solid outline traced round it -- geometrically right and
// completely inert, which is what made a cone read as a grey pie slice and a lane as two parallel lines.
//
// This shades the SAME polygon without changing its geometry, so the drawn footprint still matches the
// hit footprint exactly. Four cues, all derived from where a fragment sits relative to the caster:
//
//   1. Chevrons sweeping outward along the aim, which is what gives the shape a DIRECTION. A static
//      footprint cannot say which way the ability travels; a moving one says it immediately.
//   2. A brightening lip at the far reach, so the range reads without hunting for the outline.
//   3. A lateral falloff toward the sides, so the shape has a spine instead of being a uniform slab.
//   4. A soft muzzle fade at the caster's feet, so the polygon does not visually cut the character in half.
//
// The node supplies the tint and base alpha through the vertex colour, so the branch colour and the
// existing opacity still drive everything here.
//
// GL Compatibility safe: pure vertex/fragment math, no samplers.

// Caster position, in the SAME space as the polygon's points (AbilityTelegraph passes global coords).
uniform vec2 origin_px = vec2(0.0);

// Aim direction in radians, and how far the footprint reaches in pixels.
uniform float facing = 0.0;
uniform float reach_px = 64.0;

// Cone half-angle in radians. Ignored when `is_cone` is false.
uniform float half_angle = 0.5;

// Lane half-width in pixels. Ignored when `is_cone` is true.
uniform float half_width_px = 8.0;

// Which footprint this is; the two differ only in how "toward the edge" is measured.
uniform bool is_cone = true;

// Chevrons along the aim: how many fit inside the reach, and how fast they sweep outward per second.
uniform float band_count = 5.0;
uniform float band_speed = 0.5;
uniform float band_strength : hint_range(0.0, 1.0) = 0.35;

// Brightness of the lip at the far reach, and how deep it bites back into the shape (0..1 of the reach).
uniform float lip_strength : hint_range(0.0, 2.0) = 0.9;
uniform float lip_depth : hint_range(0.01, 0.5) = 0.11;

// How much the shape dims toward its sides, and the fraction of the half-extent left at full strength.
uniform float side_falloff : hint_range(0.0, 1.0) = 0.45;
uniform float side_core : hint_range(0.0, 1.0) = 0.55;

// Fraction of the reach over which the footprint fades in away from the caster's feet.
uniform float muzzle_fade : hint_range(0.0, 0.5) = 0.06;

varying vec2 world_pos;

void vertex() {
    world_pos = VERTEX;
}

void fragment() {
    vec2 rel = world_pos - origin_px;
    vec2 dir = vec2(cos(facing), sin(facing));

    // Distance along the aim, and to the side of it.
    float along = dot(rel, dir);
    float lateral = dot(rel, vec2(-dir.y, dir.x));

    float reach = max(reach_px, 1.0);

    // A cone's reach is RADIAL: every point on its arc is `reach` from the caster, so measuring progress
    // by the projection onto the aim leaves the arc reading as short of full reach everywhere except dead
    // centre, which put the lip on a single point instead of along the curve. A lane's reach really is
    // the projection, since its far edge is a straight line square to the aim.
    float travelled = is_cone ? length(rel) : along;
    float t = clamp(travelled / reach, 0.0, 1.0);

    // How far toward the shape's edge this fragment sits, 0 on the spine and 1 at the boundary. A cone
    // measures that as an ANGLE off the aim; a lane measures it as a distance from the centre line.
    float edge = 0.0;

    if (is_cone) {
        float ang = abs(atan(lateral, max(along, 0.001)));
        edge = clamp(ang / max(half_angle, 0.0001), 0.0, 1.0);
    } else {
        edge = clamp(abs(lateral) / max(half_width_px, 0.0001), 0.0, 1.0);
    }

    // Sides dim toward the boundary, leaving a bright spine down the middle.
    float side = 1.0 - smoothstep(side_core, 1.0, edge) * side_falloff;

    // Chevrons travelling outward. Shaped with smoothstep rather than left as a raw sawtooth so they read
    // as soft sweeps instead of hard bars at this resolution.
    float wave = fract(t * band_count - TIME * band_speed);
    float bands = smoothstep(0.0, 0.45, wave) * smoothstep(1.0, 0.55, wave);

    // The lip marks the reach, and fades out along the sides so it does not brick off the far edge.
    float lip = smoothstep(1.0 - lip_depth, 1.0, t) * (1.0 - edge * 0.5);

    // Fade in off the caster so the footprint does not slice through the character sprite.
    float muzzle = smoothstep(0.0, muzzle_fade, t);

    float shade = side * muzzle * (1.0 + bands * band_strength) + lip * lip_strength;

    // The vertex colour carries the branch tint and the authored alpha; the lip pushes toward white so the
    // reach edge stays legible over bright ground.
    vec3 rgb = mix(COLOR.rgb, vec3(1.0), clamp(lip * 0.55, 0.0, 1.0));

    COLOR = vec4(rgb, clamp(COLOR.a * shade, 0.0, 1.0));
}
