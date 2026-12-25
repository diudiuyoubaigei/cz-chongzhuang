class_name Hen

extends AmbientCreature









var target: Vector2 = Vector2.ZERO


var flutter: float = 0.0






enum State{PECK, WANDER, SCATTER}


const _o4fec0031: String = "res://images/sprites/mobs/chicken.png"
const COLUMNS: int = 4
const ROWS: int = 10
const _o13c35154: int = 4
const _o0a5d7088: int = 9


const _o79222e8e: float = 6.0


const _o6ae9d30a: float = 2.0


const _ob42aeb3e: float = 1.2
const _o0617e49c: float = 3.5
const _o334189bf: float = 40.0
const _o3aec9aff: float = 14.0
const _o48a15eac: float = 56.0
const _oa55eeffe: float = 0.7
const _o52b19e84: float = 40.0


const _ofa82ef10: float = 3.0
const _o6859163f: float = 22.0


const _o894bb2c7: float = 0.15
const _obacb0c33: float = 0.15
const _o0fcc6e74: float = 0.07






func build() -> void :
	build_sprite(_o4fec0031, COLUMNS, ROWS, _o79222e8e)

	peck()




func step(delta: float) -> void :
	state_time -= delta

	if state != State.SCATTER and controller._ofc515293(position) <= _o6ae9d30a * MapParser.tile_size:
		scatter()

	match state:
		State.PECK:
			if state_time <= 0.0:
				wander()

		State.WANDER:
			if _o73e87162(target, _o3aec9aff, delta):
				peck()

		State.SCATTER:
			flutter += delta

			_o73e87162(target, _o48a15eac, delta)

			sprite.position.y = - absf(sin(flutter * _o6859163f)) * _ofa82ef10

			if state_time <= 0.0:
				sprite.position.y = 0.0
				peck()

	_of5f3e47d(delta)


func peck() -> void :
	set_state(State.PECK, rng.randf_range(_ob42aeb3e, _o0617e49c))
	play_row(_o0a5d7088, COLUMNS, _o894bb2c7)


func wander() -> void :
	target = _o50c9d201(_o334189bf)

	if not controller._o72bbca5d(target) or not controller._o66de870e(position, target):
		target = position

	set_state(State.WANDER)
	play_row(_o13c35154, COLUMNS, _obacb0c33)


func scatter() -> void :
	var threat: Variant = controller._oe66469dc(position)
	var away: Vector2 = Vector2.from_angle(rng.randf() * TAU) if threat == null else (position - (threat as Vector2)).normalized()

	if away.is_zero_approx():
		away = Vector2.from_angle(rng.randf() * TAU)

	var reach: Vector2 = position + away * _o52b19e84
	var bounds: Rect2 = area.grow(MapParser.tile_size * 2.0)

	target = Vector2(clampf(reach.x, bounds.position.x, bounds.end.x), clampf(reach.y, bounds.position.y, bounds.end.y))
	flutter = 0.0


	if not controller._o66de870e(position, target):
		target = position

	set_state(State.SCATTER, _oa55eeffe)
	play_row(_o13c35154, COLUMNS, _o0fcc6e74)
