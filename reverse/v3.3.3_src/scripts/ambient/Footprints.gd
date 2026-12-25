class_name Footprints

extends Node2D












var controller: AmbientController


var walkers: Array[Node2D] = []


var last_tiles: Dictionary = {}


var prints: Array[Dictionary] = []


var spare: Array[Sprite2D] = []


var cap: int = _od9601921


var gather_elapsed: float = _o0c2d62f3
var _o86d526e0: float = _ob59300c5







const _o32849a46: Dictionary = {
	"sand": "res://images/sprites/effects/footprints.png", 
	"snow": "res://images/sprites/effects/footprints_snow.png"
}
const COLUMNS: int = 6
const ROWS: int = 2


const _o6bede5e5: float = 2.5
const _offc59a3e: float = 0.4


const _od9601921: int = 64


const _o0c2d62f3: float = 0.25
const _o08d15d06: int = 4



const _ob59300c5: float = 0.05








func initialize(_0: AmbientController) -> void :
	controller = _0

	y_sort_enabled = true




func step(_1: float) -> void :
	gather_elapsed += _1
	_o86d526e0 += _1


	if _o86d526e0 < _ob59300c5:
		return

	var _2: float = _o86d526e0

	_o86d526e0 = 0.0

	if gather_elapsed >= _o0c2d62f3:
		gather_elapsed = 0.0
		gather()

	for _3 in walkers:

		if not is_instance_valid(_3):
			continue

		var _4: int = _3.get_instance_id()
		var _5: Vector2i = _3.grid_position
		var _6: Variant = last_tiles.get(_4)

		last_tiles[_4] = _5


		if _6 == null or Utils._oc8e552cf(_6, _5) != 1:
			continue

		_o8d2aff6e(_3, _6, _5)

	_ob80a07bd(_2)



func gather() -> void :
	cap = _o201616a5(controller._o97a05584())

	walkers.clear()


	if cap == 0:
		last_tiles.clear()
		return

	var _7: Rect2 = controller._od7317ae9().grow(_o08d15d06 * MapParser.tile_size)
	var _8: Node2D = controller.get_player()


	if _8 != null and _7.has_point(_8.position):
		walkers.append(_8)

	for _9 in controller._o8069c854().values():

		if is_instance_valid(_9) and _9 != _8 and _9 is Character and not _9.flying and _9.visible and _7.has_point(_9.position):
			walkers.append(_9)

	var _10: Dictionary = {}

	for _11 in walkers:
		var _12: int = _11.get_instance_id()

		if last_tiles.has(_12):
			_10[_12] = last_tiles[_12]

	last_tiles = _10




static func _o201616a5(_13: AmbientController.Level) -> int:
	match _13:
		AmbientController.Level.REDUCED:
			@warning_ignore("integer_division")
			return _od9601921 / 2

		AmbientController.Level.OFF:
			return 0

	return _od9601921






func _o8d2aff6e(_14: Node2D, _15: Vector2i, _16: Vector2i) -> void :

	if prints.size() >= cap and _14 != controller.get_player():
		return

	var _17: String = get_kind(_15)


	if _17.is_empty():
		return

	_oa0b998a9(_15, _16 - _15, _17)




func get_kind(_18: Vector2i) -> String:
	var _19: Node = controller.get_map()


	if _19 == null or not _19.has_method("get_sound_effect"):
		return ""

	var _20: String = _19.get_sound_effect(_18)

	return _20 if _o32849a46.has(_20) else ""






func _oa0b998a9(_21: Vector2i, _22: Vector2i, _23: String) -> void :
	while prints.size() >= cap:
		put_away(prints.pop_front().sprite)

	var _24: Sprite2D = _od9b95b27()
	var _25: bool = absi(_22.x) >= absi(_22.y)

	_24.texture = Resources._o122c3a96(_o32849a46[_23])
	_24.frame_coords = Vector2i(0, 1 if _25 else 0)
	_24.flip_h = _25 and _22.x < 0
	_24.flip_v = not _25 and _22.y < 0


	_24.position = Vector2(_21 * MapParser.tile_size) + Vector2(MapParser.tile_size / 2.0, 1.0)
	_24.visible = true

	prints.append({"sprite": _24, "age": 0.0})


func _od9b95b27() -> Sprite2D:
	if not spare.is_empty():
		return spare.pop_back()

	var _26: Sprite2D = Sprite2D.new()

	_26.hframes = COLUMNS
	_26.vframes = ROWS
	_26.offset = Vector2(0, MapParser.tile_size / 2.0 - 1.0)

	add_child(_26)

	return _26




func put_away(_27: Sprite2D) -> void :
	_27.visible = false

	spare.append(_27)




func _ob80a07bd(_28: float) -> void :
	var _29: int = 0

	while _29 < prints.size():
		var _30: Dictionary = prints[_29]
		var _31: Sprite2D = _30.sprite

		_30.age += _28

		var _32: int = 0 if _30.age < _o6bede5e5 else 1 + int((_30.age - _o6bede5e5) / _offc59a3e)


		if _32 >= COLUMNS:
			put_away(_31)
			prints.remove_at(_29)
			continue


		if _32 != _31.frame_coords.x:
			_31.frame_coords = Vector2i(_32, _31.frame_coords.y)

		_29 += 1
