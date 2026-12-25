shader_type canvas_item;

// Cast-range indicator: the reach of the armed ability, drawn centred on the caster.
//
// Built to read as a deliberate targeting reticle rather than a drawn circle. A single hairline outline
// over a flat wash is what made this look unfinished: at any real cast range it is a thin geometric ring
// with nothing to say it belongs to the game, and the flat interior gives the eye no sense of where the
// boundary actually is until it reaches the line itself.
//
// Three layers, cheapest first:
//   1. A rotating dashed band ON the boundary. Motion and rhythm are what separate a reticle from an
//      outline, and the rotation also makes the ring legible while standing still.
//   2. A continuous hairline underneath the dashes, so the true reach stays unambiguous between them --
//      the dashes decorate the boundary, they never define it.
//   3. An inward falloff hugging the boundary, so the disc reads as an area that fades out rather than a
//      hard edge sitting on flat ground.
//
// Every width AND the dash spacing are in GAME PIXELS via `quad_px`, never a fraction of the radius.
// As a fraction they scaled with the ability's reach: the band became a fat translucent smear at long
// range and vanished at short range, and a fixed dash count stretched the dashes until a long-range ring
// read as a solid line while a short-range one read as dots.
//
// GL Compatibility safe: pure fragment math, no texture samplers.

uniform vec4 tint : source_color = vec4(0.45, 0.7, 1.0, 1.0);

// The disc's diameter in canvas pixels (driver-set); converts game px -> local units.
uniform float quad_px = 160.0;

// The TRUE cast radius in quad-local units (driver-set). The quad is padded past it so the ring can
// straddle the real reach instead of being pushed inside it.
uniform float radius : hint_range(0.0, 0.5) = 0.46;

// Boundary half-width in GAME pixels.
uniform float ring_thickness : hint_range(0.25, 6.0) = 1.0;

// Alpha of the continuous hairline that always marks the true reach.
uniform float line_opacity : hint_range(0.0, 1.0) = 0.5;

// Alpha of the dashes riding on top of that hairline.
uniform float dash_opacity : hint_range(0.0, 1.0) = 0.95;

// Length of one dash-plus-gap cell in GAME PIXELS, and how fast the pattern rotates in turns per second.
//
// A cell length rather than a dash COUNT: a fixed count stretches every dash as the reach grows, so a
// short-range ring read as a crisp dotted sight while a long-range one smeared into a near-solid line.
// Deriving the count from the circumference keeps every ability's ring identical up close.
uniform float dash_period_px = 7.0;

// Turns per second. Deliberately slow: the ring is a persistent element that sits under the player for
// as long as an ability is armed, so anything brisk enough to notice becomes something to stare at.
uniform float dash_speed = 0.025;

// Fraction of each dash cell that is lit; below 0.5 the gaps dominate and it reads as a dotted sight.
uniform float dash_duty : hint_range(0.1, 0.9) = 0.55;

// How far the interior falloff reaches inward from the boundary, in GAME pixels, and how strong it is.
uniform float falloff_px = 14.0;
uniform float falloff_opacity : hint_range(0.0, 0.5) = 0.13;

// Flat interior wash beneath everything; stays faint so the ground reads through.
uniform float fill_opacity : hint_range(0.0, 0.3) = 0.04;

// Godot's shader language already defines TAU, so this carries its own name.
const float CR_TAU = 6.2831853;

void fragment() {
    vec2 p = UV - 0.5;
    float d = length(p);

    float aa = max(fwidth(d), 0.00001);
    float unit = 1.0 / max(quad_px, 1.0); // one game pixel, in local units

    // Floored at one screen pixel so the boundary survives zooming out.
    float half_width = max(ring_thickness * unit, aa);

    // Distance from the true reach, which every boundary layer is measured against.
    float edge_distance = abs(d - radius);
    float band = 1.0 - smoothstep(half_width - aa, half_width + aa, edge_distance);

    // Angle normalised to 0..1 around the circle, advanced by time so the pattern sweeps.
    float turn = fract(atan(p.y, p.x) / CR_TAU + TIME * dash_speed);

    // Cells are sized in game pixels, then rounded to a whole number around the loop. Rounding matters:
    // a fractional count leaves a visible seam where the angle wraps.
    float circumference_px = max(radius * CR_TAU * quad_px, 1.0);
    float cells = max(floor(circumference_px / max(dash_period_px, 1.0)), 8.0);

    // Soften the dash edges by one screen pixel, expressed in cell units so it holds at any reach.
    float cell = fract(turn * cells);
    float dash_aa = clamp(aa * quad_px / max(dash_period_px, 1.0), 0.001, 0.5);
    float dash = smoothstep(dash_duty + dash_aa, dash_duty - dash_aa, cell);

    // The hairline is always present; the dashes add brightness on top of it rather than replacing it,
    // so the reach never disappears into a gap.
    float boundary = band * max(line_opacity, dash * dash_opacity);

    // Interior falloff: strongest against the ring, gone by falloff_px inward. Clipped to the disc so it
    // never bleeds outside the reach it is describing.
    float inward = smoothstep(radius - falloff_px * unit, radius, d) * (1.0 - smoothstep(radius - aa, radius + aa, d));

    // Interior wash, clipped to the disc.
    float interior = 1.0 - smoothstep(radius - aa, radius + aa, d);

    float alpha = max(boundary, max(inward * falloff_opacity, interior * fill_opacity));

    COLOR = vec4(tint.rgb, alpha * tint.a);
}
