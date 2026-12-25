class_name Drifter

extends AmbientCreature











var firefly: bool = false


var clock: float = 0.0
var _obb399135: float = 0.0
var _ob8398c7c: float = 0.0
var heading: float = 0.0


var blink_wait: float = 0.0






const _o9dff68e5: String = "res://images/sprites/ambient/butterfly.png"
const _o65feb647: String = "res://images/sprites/ambient/firefly.png"
const COLUMNS: int = 4
const _o2c497a7f: int = 3


const _o21352d0d: float = 11.0
const _od623611f: float = 6.0


const _o872d7a48: float = 14.0
const _o400dc541: float = 2.5


const _o888a1f62: float = 2.0


const _o120cf1ed: float = 0.12
const _o1882b49f: float = 0.2


const _o9971280b: float = 0.6
const _o6f5d5e35: float = 2.4






func build() -> void :
	build_sprite(_o65feb647 if firefly else _o9dff68e5, COLUMNS, 1 if firefly else _o2c497a7f)

	_obb399135 = rng.randf() * TAU
	_ob8398c7c = rng.randf() * TAU
	heading = rng.randf() * TAU
	blink_wait = rng.randf_range(_o9971280b, _o6f5d5e35)

	if firefly:
		play_row(0, COLUMNS, _o1882b49f, false)
	else:
		play_row(rng.randi_range(0, _o2c497a7f - 1), COLUMNS, _o120cf1ed)




func step(delta: float) -> void :
	clock += delta


	var turn: float = sin(clock * 0.7 + _obb399135) * 1.1 + sin(clock * 1.9 + _ob8398c7c) * 0.5

	if not area.has_point(position):
		turn += _o888a1f62 * signf(angle_difference(heading, (area.get_center() - position).angle()))

	heading += turn * delta

	var speed: float = _od623611f if firefly else _o21352d0d
	var before: Vector2 = position

	position += Vector2.from_angle(heading) * speed * delta

	face(position.x - before.x)

	sprite.position.y = - _o872d7a48 + sin(clock * 2.3 + _obb399135) * _o400dc541

	if firefly:

		sprite.self_modulate = controller._o66fd4b8c

		_o1bffa5fd(delta)

	_of5f3e47d(delta)




func _o1bffa5fd(delta: float) -> void :
	if not _o4746716e():
		return

	blink_wait -= delta

	if blink_wait > 0.0:
		return

	blink_wait = rng.randf_range(_o9971280b, _o6f5d5e35)

	play_row(0, COLUMNS, _o1882b49f, false, _o4b16f25d == false)


func _o0007b02c() -> Vector2:
	return position + sprite.position


func _oa5a0a432() -> float:
	var column: int = _o220a0055 - 1 - row_frame if _o4b16f25d else row_frame

	return [0.25, 0.6, 1.0, 0.6][clampi(column, 0, 3)]


func release() -> void :
	controller.release_firefly_light(self)
