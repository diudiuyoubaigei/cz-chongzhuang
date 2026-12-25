class_name Gull

extends AmbientCreature










var shadow: Sprite2D


var _o8b59ec2a: Vector2 = Vector2.ZERO
var loop_radius: float = 0.0
var _o3dca5b94: float = 0.0
var _o67949956: float = 1.0


var altitude: float = _o6a7691de


var perch: Variant = null


var flap_wait: float = 0.0


var _oc39f94cd: Vector2 = Vector2.ZERO






enum State{GLIDE, LAND, PERCH, TAKE_OFF}


const _o4fec0031: String = "res://images/sprites/ambient/gull.png"
const _o6d851d9e: String = "res://images/sprites/ambient/gull_shadow.png"


const COLUMNS: int = 4
const ROWS: int = 4
const _o08ad8eac: int = 0
const _o7ce36dda: int = 1
const _o2e1299dd: int = 2
const _o8a63b0e0: int = 3


const _o79222e8e: float = 9.0


const _o6a7691de: float = 40.0
const _o39a1dc24: float = 48.0
const _o47b579e6: float = 112.0
const _of4c8ea16: float = 0.32
const _oafff51f0: float = 0.55
const _ob83d2a63: float = 38.0


const _ocb245cca: float = 9.0
const _od537f440: float = 18.0
const _oc9209717: float = 8.0
const _od73434d9: float = 20.0


const _of5e7d710: float = 2.5
const _oebd43f9a: float = 6.0


const _obf5b2ab9: float = 3.0


const _o347eaf18: float = 40.0


const _of40bf9b9: float = 1.2
const _o8bb7778f: float = 96.0


const _o5202b31e: int = 6


const _o9e477bfb: float = 0.24
const _oa3b76ba5: float = 0.12
const _od35c341e: float = 0.7
const _ob11e8ecf: float = 0.15






func build() -> void :
	shadow = Sprite2D.new()
	shadow.texture = Resources._o122c3a96(_o6d851d9e)
	OmniaCompat.set_override_snap_2d_transforms(shadow)
	add_child(shadow)

	build_sprite(_o4fec0031, COLUMNS, ROWS, _o79222e8e)

	start_glide(position)




func step(delta: float) -> void :
	state_time -= delta

	match state:
		State.GLIDE:
			step_glide(delta)

		State.LAND:
			step_land(delta)

		State.PERCH:
			step_perch()

		State.TAKE_OFF:
			step_take_off(delta)

	_of5f3e47d(delta)

	sprite.position.y = - altitude
	sprite.z_index = _o5202b31e if altitude > 0.0 else 0
	shadow.visible = altitude > 0.0




func start_glide(from: Vector2) -> void :
	loop_radius = rng.randf_range(_o39a1dc24, _o47b579e6)
	_o67949956 = 1.0 if rng.randf() < 0.5 else -1.0
	_o8b59ec2a = _oc453d290()
	_o3dca5b94 = (from - _o8b59ec2a).angle()
	altitude = _o6a7691de
	flap_wait = rng.randf_range(_of5e7d710, _oebd43f9a)

	set_state(State.GLIDE, rng.randf_range(_ocb245cca, _od537f440))
	play_row(_o08ad8eac, COLUMNS, _o9e477bfb)





func step_glide(delta: float) -> void :
	var before: Vector2 = position

	_o3dca5b94 += _o67949956 * _of4c8ea16 * delta

	var target: Vector2 = _o8b59ec2a + Vector2(cos(_o3dca5b94), sin(_o3dca5b94) * _oafff51f0) * loop_radius


	position = position.move_toward(target, _ob83d2a63 * delta * 2.0)

	face(position.x - before.x)

	flap_wait -= delta

	if flap_wait <= 0.0:
		flap_wait = rng.randf_range(_of5e7d710, _oebd43f9a)
		play_row(_o7ce36dda, COLUMNS, _oa3b76ba5, false)
	elif row == _o7ce36dda and _o4746716e():
		play_row(_o08ad8eac, COLUMNS, _o9e477bfb)

	if state_time > 0.0:
		return

	perch = controller._ob16b235d(self)

	if perch == null:
		state_time = rng.randf_range(_ocb245cca, _od537f440)
		return

	set_state(State.LAND)
	play_row(_o08ad8eac, COLUMNS, _o9e477bfb)




func step_land(delta: float) -> void :
	var target: Vector2 = perch
	var remaining: float = position.distance_to(target)

	if remaining <= _o347eaf18 and row != _o8a63b0e0:

		play_row(_o8a63b0e0, 3, _ob11e8ecf, false, true)

	altitude = _o6a7691de * clampf(remaining / _o347eaf18, 0.0, 1.0)

	if not _o73e87162(target, _ob83d2a63, delta):
		return

	altitude = 0.0

	set_state(State.PERCH, rng.randf_range(_oc9209717, _od73434d9))
	play_row(_o2e1299dd, 2, _od35c341e)


func step_perch() -> void :
	var startled: bool = controller._ofc515293(position) <= _obf5b2ab9 * MapParser.tile_size

	if state_time > 0.0 and not startled:
		return

	_oebd70af3()


func _oebd70af3() -> void :
	var threat: Variant = controller._oe66469dc(position)
	var away: Vector2 = Vector2.UP if threat == null else (position - (threat as Vector2)).normalized()

	if away.is_zero_approx():
		away = Vector2.UP

	_oc39f94cd = position + away * _o8bb7778f

	release()

	set_state(State.TAKE_OFF, _of40bf9b9)
	play_row(_o8a63b0e0, 3, _ob11e8ecf, false)




func step_take_off(delta: float) -> void :
	altitude = _o6a7691de * clampf(1.0 - state_time / _of40bf9b9, 0.0, 1.0)

	_o73e87162(_oc39f94cd, _ob83d2a63 * 1.5, delta)

	if state_time <= 0.0:
		start_glide(position)


func release() -> void :
	if perch != null:
		controller._of1ee063c(perch)

	perch = null
