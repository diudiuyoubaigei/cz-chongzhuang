class_name Companion

extends Node2D














@onready var sprite: Sprite2D = $"Base Sprite"






var animation_player: AnimationPlayer


var state: State = State.HIDDEN


var tile: Vector2i = Vector2i.ZERO
var _oaed8b6d5: Vector2i = Vector2i.ZERO


var avoid_tiles: Dictionary = {}


var waypoints: Array[Vector2i] = []
var waypoint_index: int = 0


var route: Array[Vector2i] = []
var step_progress: float = 0.0


var wait_seconds: float = 0.0


var barked: bool = false


var see_off_seconds: float = 0.0


var facing: Orientation.Points = Orientation.Points.Down


var _o6392efbc: Callable = Callable()


var _oe66ae9f5: Callable = Callable()



var _o98fdcc9c: Callable = Callable()


var paused: bool = false


var _ofa9d95d7: Vector2i = Vector2i.ZERO


var rng: RandomNumberGenerator = RandomNumberGenerator.new()






enum State{HIDDEN, LEAD, WAIT, RETURN, WANDER, SEE_OFF, HOLD}


const _o6dade2d9: int = 10
const _o4a1cc066: int = 2



const _ob35ba3cf: int = 24



const _od0541bcb: float = 4.0
const _o5fdbfc48: float = 6.0



const _of50a4a99: int = 4
const _obdd41c75: int = 3


const _o571489cf: float = 5.0


const _o3f79c2c9: float = 3.0
const _o61415e19: int = 2


const _of41343e7: float = 1.0


const _oe0b97a0e: float = 4.0
const _o32509476: float = 0.12


const _od56af274: float = 0.8


const _o335c8d1f: float = -8.0


const _oa9810326: Array[Vector2i] = [
	Vector2i(1, 0), Vector2i(-1, 0), Vector2i(0, 1), Vector2i(0, -1), 
	Vector2i(1, 1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(-1, -1)
]






signal barked_at_player






func _ready() -> void :
	animation_player = Utils._o6b65d908(Utils._oeca0ba78("pets"))

	add_child(animation_player)

	visible = false

	set_process(false)


func _o5161970a() -> void :
	barked = false






func _o3012154d(_0: Vector2i, _1: Array, _2: Array[Vector2i] = []) -> void :
	avoid_tiles.clear()

	for _3 in _1:
		avoid_tiles[_3] = true

	var _4: Array[Vector2i] = _2.duplicate()


	if not _4.is_empty():
		_4.append(_0)

	if _0 == _oaed8b6d5 and _4 == waypoints and state != State.HIDDEN:
		return


	if _4 != waypoints:
		waypoint_index = 0

	_oaed8b6d5 = _0
	waypoints = _4


	if state in [State.LEAD, State.WAIT, State.WANDER, State.HOLD]:
		lead_on()




func lead_on() -> void :
	if waypoints.is_empty():
		head_to(get_spot(), State.LEAD, true)

		return

	waypoint_index = maxi(waypoint_index, _o044f2f8f(_oeebb725b()))

	_o1b661e5e()


func _o1b661e5e() -> void :
	var _5: Vector2i = get_spot() if waypoint_index >= waypoints.size() - 1 else waypoints[waypoint_index]

	head_to(_5, State.LEAD, true)




func _o044f2f8f(_6: Vector2i) -> int:
	var _7: int = 0

	for _8 in waypoints.size():
		if Utils._oc8e552cf(_6, waypoints[_8]) < Utils._oc8e552cf(_6, waypoints[_7]):
			_7 = _8


	if _7 < waypoints.size() - 1:
		var _9: Vector2i = waypoints[_7 + 1]

		if Utils._oc8e552cf(_6, _9) < Utils._oc8e552cf(waypoints[_7], _9):
			_7 += 1

	return _7




func _odb5b09bf(_10: Vector2i) -> bool:
	var _11: Vector2i = route.back() if not route.is_empty() else tile

	return Utils._oc8e552cf(_10, _11) > Utils._oc8e552cf(tile, _11)




func set_paused(_12: bool) -> void :
	paused = _12




func set_shown(_13: bool) -> void :
	if not _13:
		state = State.HIDDEN
		route.clear()
		visible = false

		set_process(false)

		return

	if state != State.HIDDEN:
		return

	place_at(_o4664448f())

	_ofa9d95d7 = tile
	visible = true

	set_process(true)

	lead_on()





func _oc01a8537(_14: Vector2i) -> void :
	if state == State.HIDDEN:
		place_at(_o4664448f())

		visible = true

		set_process(true)

	head_to(_14, State.SEE_OFF, true)

	see_off_seconds = _od56af274




func step_see_off(_15: float) -> void :
	if not route.is_empty():
		return

	see_off_seconds += _15

	if see_off_seconds >= _od56af274:
		see_off_seconds = 0.0

		bark()


func _o4664448f() -> Vector2i:
	return _o6392efbc.call() if _o6392efbc.is_valid() else tile


func get_spot() -> Vector2i:
	return _ob704eff1(_oaed8b6d5)




func _ob704eff1(_16: Vector2i) -> Vector2i:
	if not avoid_tiles.has(_16):
		return _16

	for _17 in _oa9810326:
		if not avoid_tiles.has(_16 + _17):
			return _16 + _17

	return _16




func place_at(_18: Vector2i) -> void :
	tile = _18
	step_progress = 0.0
	route.clear()

	position = Vector2(MapParser._o66ae2dbe(tile))








func head_to(_19: Vector2i, _20: State, _21: bool = false) -> void :
	var _22: Vector2i = _oeebb725b()
	var _23: Array[Vector2i] = _o1388b65b(_22, _19)

	if _23.is_empty() and _21:
		_23 = _o5db59bff(_22, _19)

	state = _20
	wait_seconds = 0.0


	if _22 != tile:
		_23.push_front(_22)
	else:
		step_progress = 0.0

	route = _23


func _oeebb725b() -> Vector2i:
	return route[0] if step_progress > 0.0 and not route.is_empty() else tile





func _o1388b65b(_24: Vector2i, _25: Vector2i) -> Array[Vector2i]:
	var _26: Array[Vector2i] = []

	if _oe66ae9f5.is_valid():
		_26.assign(_oe66ae9f5.call(_24, _25))
	else:
		_26 = _o5db59bff(_24, _25)

	if not _26.is_empty() and _26[0] == _24:
		_26.remove_at(0)

	return _26





func _o5db59bff(_27: Vector2i, _28: Vector2i) -> Array[Vector2i]:
	var _29: Array[Vector2i] = []
	var _30: Vector2i = _27

	while _30 != _28:
		_30 += Vector2i(signi(_28.x - _30.x), signi(_28.y - _30.y))
		_29.append(_30)

	return _29




func step(_31: float) -> void :
	if state == State.HIDDEN:
		return

	if state == State.SEE_OFF:
		step_see_off(_31)
		_o6a10a6c9(_31)

		return

	var _32: Vector2i = _o4664448f()
	var _33: bool = Utils._oc8e552cf(_32, _ofa9d95d7) > _ob35ba3cf

	_ofa9d95d7 = _32


	if _33:
		place_at(_ob704eff1(_32))
		lead_on()

	var _34: int = Utils._oc8e552cf(tile, _32)


	if state != State.RETURN and _o58f0708d(_34):
		head_to(_ob704eff1(_32), State.RETURN, true)

	match state:
		State.RETURN:

			if _34 <= _o4a1cc066:
				state = State.WAIT
				wait_seconds = 0.0
			elif route.is_empty():

				head_to(_ob704eff1(_32), State.RETURN, true)

		State.LEAD:


			var _35: bool = not route.is_empty() and _34 > _of50a4a99 and _odb5b09bf(_32)

			if (paused or _35) and not avoid_tiles.has(tile):
				state = State.HOLD

				face_tile(_32)
				play_row("idle")

				return


			if route.is_empty() and waypoint_index < waypoints.size() - 1:
				waypoint_index += 1

				_o1b661e5e()
			elif route.is_empty():
				arrive()

		State.HOLD:
			face_tile(_32)


			if not paused and (_34 <= _obdd41c75 or not _odb5b09bf(_32)):
				state = State.LEAD
			else:
				play_row("idle")

				return

		State.WAIT:
			face_tile(_32)

			wait_seconds += _31



			if _o2c665d07():
				if wait_seconds >= _o3f79c2c9:
					wander()
			elif _34 > _obdd41c75:
				head_to(_ob704eff1(_32), State.RETURN, true)
			elif wait_seconds >= _of41343e7:
				lead_on()

		State.WANDER:
			if route.is_empty():
				head_to(get_spot(), State.LEAD)

	_o6a10a6c9(_31)


func _o2c665d07() -> bool:
	var _36: bool = waypoint_index >= waypoints.size() - 1

	return _36 and Utils._oc8e552cf(_oeebb725b(), get_spot()) <= _o61415e19


func _oe1f328fc() -> bool:
	return state in [State.WAIT, State.WANDER] and _o2c665d07()




func _o58f0708d(_37: int) -> bool:
	if _o98fdcc9c.is_valid():
		return not _o98fdcc9c.call(position)

	return _37 > _o6dade2d9


func arrive() -> void :
	state = State.WAIT
	wait_seconds = 0.0

	if not barked:
		bark()


func wander() -> void :
	var _38: Vector2i = get_spot()
	var _39: Vector2i = _38 + Vector2i(rng.randi_range( - _o61415e19, _o61415e19), rng.randi_range( - _o61415e19, _o61415e19))

	head_to(_38 if avoid_tiles.has(_39) else _39, State.WANDER)


func bark() -> void :
	barked = true

	barked_at_player.emit()

	if Modules.GameSettings.reduced_effects:
		return

	var _40: Tween = create_tween()

	_40.tween_property(sprite, "offset:y", _o335c8d1f - _oe0b97a0e, _o32509476)
	_40.tween_property(sprite, "offset:y", _o335c8d1f, _o32509476)




func _o6a10a6c9(_41: float) -> void :
	if route.is_empty():
		play_row("idle")

		return

	step_progress += _41 * _of55b7b12()

	while step_progress >= 1.0 and not route.is_empty():
		tile = route.pop_front()
		step_progress -= 1.0

	var _42: Vector2 = Vector2(MapParser._o66ae2dbe(tile))

	if route.is_empty():
		position = _42
		step_progress = 0.0

		return

	face_tile(route[0])

	position = _42.lerp(Vector2(MapParser._o66ae2dbe(route[0])), step_progress)

	play_row("walk")



func _of55b7b12() -> float:
	if state == State.RETURN:
		return _o5fdbfc48

	var _43: bool = Utils._oc8e552cf(tile, _o4664448f()) <= _obdd41c75

	return _o571489cf if state == State.LEAD and _43 else _od0541bcb




func face_tile(_44: Vector2i) -> void :
	var _45: Vector2i = _44 - tile


	if _45 == Vector2i.ZERO:
		return

	facing = Utils._obaf59835(Vector2(_45))




func play_row(_46: String) -> void :
	var _47: String = _46 + Orientation.get_suffix(facing)

	sprite.flip_h = facing == Orientation.Points.Left

	if animation_player.current_animation != _47 and animation_player.has_animation(_47):
		animation_player.play(_47)


func _process(_48: float) -> void :
	step(_48)
