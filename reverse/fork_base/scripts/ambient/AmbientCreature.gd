class_name AmbientCreature

extends Node2D









var controller: AmbientController


var area: Rect2 = Rect2()


var sprite: Sprite2D
var rng: RandomNumberGenerator


var state: int = 0
var state_time: float = 0.0


var row: int = 0
var _o220a0055: int = 1
var _o20a2527c: float = 0.2
var _oeb70d9b2: bool = true
var _o4b16f25d: bool = false


var frame_elapsed: float = 0.0
var row_frame: int = 0


var processing: bool = true






const _oa7340994: int = 6











func setup(_0: AmbientController, _1: Rect2, _2: Vector2, _3: RandomNumberGenerator) -> void :
	controller = _0
	area = _1
	rng = _3
	position = _2
	OmniaCompat.set_override_snap_2d_transforms(self)

	build()


func build() -> void :
	pass







func build_sprite(_4: String, _5: int, _6: int, _7: float = 0.0) -> void :
	sprite = Sprite2D.new()
	sprite.texture = Resources._o122c3a96(_4)
	sprite.hframes = _5
	sprite.vframes = _6
	sprite.offset = Vector2(0, - _7)
	OmniaCompat.set_override_snap_2d_transforms(sprite)
	add_child(sprite)




func step(_8: float) -> void :
	pass





func set_state(_9: int, _10: float = 0.0) -> void :
	state = _9
	state_time = _10








func play_row(_11: int, _12: int, _13: float, _14: bool = true, _15: bool = false) -> void :
	row = _11
	_o220a0055 = maxi(_12, 1)
	_o20a2527c = _13
	_oeb70d9b2 = _14
	_o4b16f25d = _15
	row_frame = 0
	frame_elapsed = 0.0

	show_frame()




func _of5f3e47d(_16: float) -> void :
	frame_elapsed += _16

	while frame_elapsed >= _o20a2527c:
		frame_elapsed -= _o20a2527c

		if row_frame < _o220a0055 - 1:
			row_frame += 1
		elif _oeb70d9b2:
			row_frame = 0

	show_frame()


func _o4746716e() -> bool:
	return not _oeb70d9b2 and row_frame >= _o220a0055 - 1


func show_frame() -> void :
	if sprite == null:
		return

	var _17: int = _o220a0055 - 1 - row_frame if _o4b16f25d else row_frame

	sprite.frame_coords = Vector2i(_17, row)


func _oc453d290() -> Vector2:
	var _18: Vector2 = _o79f30d57()

	for _19 in _oa7340994:
		if controller._o72bbca5d(_18):
			return _18

		_18 = _o79f30d57()

	return _18


func _o79f30d57() -> Vector2:
	return area.position + Vector2(rng.randf() * area.size.x, rng.randf() * area.size.y)




func _o50c9d201(_20: float) -> Vector2:
	var _21: Vector2 = position + Vector2(rng.randf_range( - _20, _20), rng.randf_range( - _20, _20))

	return Vector2(clampf(_21.x, area.position.x, area.end.x), clampf(_21.y, area.position.y, area.end.y))




func face(_22: float) -> void :
	if sprite != null and absf(_22) > 0.01:
		sprite.flip_h = _22 < 0.0







func _o73e87162(_23: Vector2, _24: float, _25: float) -> bool:
	face(_23.x - position.x)

	position = position.move_toward(_23, _24 * _25)

	return position.is_equal_approx(_23)


func release() -> void :
	pass
