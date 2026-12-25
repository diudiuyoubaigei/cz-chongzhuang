class_name AmbientReactions

extends Node2D










var controller: AmbientController


var footprints: Footprints


var last_tiles: Dictionary = {}


var _o9219698f: Dictionary = {}


var last_puff_point: Vector2 = Vector2.INF
var _o3212aa78: int = 0






const _o7701172e: String = "res://images/sprites/effects/dashspray.png"
const _o597a38da: String = "res://images/sprites/effects/dashspray_back.png"
const _ob173a89b: int = 3


const _o737cf9f2: int = 10


const _o22f90dde: float = 0.2


const _o26e8801a: float = 6.0


const _o4d0a1d8b: Array[float] = [2.0, 4.0, 2.0, 0.0, -2.0, -4.0, -2.0, 0.0]
const _o9a996fc7: float = 0.06


const _o85d9b1c3: int = 1200


const _o688a0dd3: float = 6.0
const _o29cf2cdf: int = 150
const PUFF_COLOUR: Color = Color("#d5bd82")






signal local_dashed






func _ready() -> void :
	NetEvents.ability_received.connect(_o51f08849)




func initialize(_0: AmbientController) -> void :
	controller = _0

	y_sort_enabled = true

	footprints = Footprints.new()
	footprints.initialize(controller)

	add_child(footprints)




func step(_1: float) -> void :
	for _2 in controller.walkers:

		if not is_instance_valid(_2):
			continue

		var _3: Vector2i = _2.grid_position
		var _4: int = _2.get_instance_id()
		var _5: Variant = last_tiles.get(_4)

		last_tiles[_4] = _3


		if _5 != null and _5 != _3:
			handle_walked(_3)

	footprints.step(_1)
	_o3d43a8ee()




func handle_walked(_6: Vector2i) -> void :

	if controller.level == AmbientController.Level.OFF:
		return


	if controller.data._o29060746(_6):
		rustle(_6)






func rustle(_7: Vector2i) -> void :
	var _8: int = Time.get_ticks_msec()


	if _8 < int(_o9219698f.get(_7, 0)):
		return

	_o9219698f[_7] = _8 + _o85d9b1c3

	_o6dd28456(_7)


	if controller._oc9fc09b4():
		shed_leaf(_7)




func _o6dd28456(_9: Vector2i) -> void :
	var _10: Node = controller.get_map()


	if _10 == null:
		return

	var _11: Array[TileMapLayer] = CellCover.get_layers(_10)


	for _12 in range(_11.size() - 1, 0, -1):
		var _13: TileMapLayer = _11[_12]
		var _14: Sprite2D = _obef9e5c0(_13, _9)


		if _14 == null:
			continue

		var _15: CellCover = CellCover.new()
		var _16: Tween = _14.create_tween()

		_15.take(_10, Rect2i(_9, Vector2i.ONE), true)

		add_child(_14)

		for _17 in _o4d0a1d8b:
			_16.tween_property(_14, "rotation_degrees", _17, _o9a996fc7)

		_16.tween_callback(_15.give_back)
		_16.tween_callback(_14.queue_free)

		return





func _obef9e5c0(_18: TileMapLayer, _19: Vector2i) -> Sprite2D:
	var _20: int = _18.get_cell_source_id(_19)


	if _20 == -1 or _18.tile_set == null:
		return null

	var _21: TileSetAtlasSource = _18.tile_set.get_source(_20) as TileSetAtlasSource


	if _21 == null:
		return null

	var _22: Sprite2D = Sprite2D.new()
	var _23: Rect2i = _21.get_tile_texture_region(_18.get_cell_atlas_coords(_19))
	var _24: int = _18.get_cell_alternative_tile(_19)

	_22.texture = _21.texture
	_22.region_enabled = true
	_22.region_rect = Rect2(_23)
	_22.centered = false
	_22.offset = Vector2( - _23.size.x / 2.0, - _23.size.y)
	_22.flip_h = _24 & TileSetAtlasSource.TRANSFORM_FLIP_H != 0
	_22.flip_v = _24 & TileSetAtlasSource.TRANSFORM_FLIP_V != 0
	_22.position = Vector2((_19 + Vector2i(0, 1)) * MapParser.tile_size) + Vector2(MapParser.tile_size / 2.0, 0.0)

	return _22




func shed_leaf(_25: Vector2i) -> void :
	var _26: AmbientEmitter = AmbientEmitter.create("leaves", true)

	_26.amount = 1
	_26.position = Vector2(MapParser._o66ae2dbe(_25)) - Vector2(0, MapParser.tile_size / 2.0)

	add_child(_26)

	_26.fire()

	get_tree().create_timer(_26.lifetime + _o22f90dde).timeout.connect(_26.queue_free)









func _o860fd76d(_27: Node2D, _28: Vector2i, _29: Vector2i) -> void :
	if _27 == controller.get_player():
		local_dashed.emit()

	var _30: Array[Vector2i] = []

	for _31 in get_line(_28, _29):
		if controller.data._o9bcf9cf8(_31):
			_30.append(_31)


	var _32: Array[Vector2i] = []
	var _33: int = int(_30.size() / 2.0)

	for _34 in _30.size():
		if _34 == 0 or _34 == _30.size() - 1 or _34 == _33:
			if not _30[_34] in _32:
				_32.append(_30[_34])

	for _35 in _32.slice(0, _ob173a89b):
		spray(_35)




func spray(_36: Vector2i) -> void :
	var _37: Vector2 = Vector2(MapParser._o66ae2dbe(_36)) + Vector2(0, _o26e8801a)

	for _38 in [_o597a38da, _o7701172e]:
		var _39: PropStrip = PropStrip.create(Resources._o122c3a96(_38), _o737cf9f2)

		_39._o16b5193f(_37)


		if _38 == _o597a38da:
			_39.position.y -= _o26e8801a + 1.0

		add_child(_39)





static func get_line(_40: Vector2i, _41: Vector2i) -> Array[Vector2i]:
	var _42: Array[Vector2i] = []
	var _43: int = Utils._oc8e552cf(_40, _41)

	for _44 in _43 + 1:
		var _45: float = float(_44) / _43 if _43 > 0 else 0.0

		_42.append(Vector2i(Vector2(_40).lerp(Vector2(_41), _45).round()))

	return _42




func _o3d43a8ee() -> void :
	var _46: Node2D = controller.get_player()

	if _46 == null or not _46.has_method("has_status_effect") or not _46.has_status_effect(Modules.Effects.Mired):
		last_puff_point = Vector2.INF
		return

	var _47: int = Time.get_ticks_msec()

	if last_puff_point != Vector2.INF and _46.position.distance_to(last_puff_point) < _o688a0dd3:
		return

	if _47 - _o3212aa78 < _o29cf2cdf:
		return

	last_puff_point = _46.position
	_o3212aa78 = _47

	Utils._oba56cef8(self, {
		"position": _46.position + Vector2(0, _o26e8801a), 
		"amount": 4, 
		"lifetime": 0.45, 
		"direction": Vector2(0, -1), 
		"spread": 120.0, 
		"gravity": Vector2(0, 40), 
		"velocity_min": 8.0, 
		"velocity_max": 18.0, 
		"scale_min": 1.0, 
		"scale_max": 2.0, 
		"color": PUFF_COLOUR, 
		"z_index": 0
	})





func _o51f08849(_48: Dictionary) -> void :

	if _48.get("opcode") != Opcodes.Ability.Dash:
		return

	var _49: Node2D = controller._oadefd269(str(_48.get("instance", "")))


	if _49 == null:
		return

	var _50: Vector2i = Vector2i((_49.position / MapParser.tile_size).floor())

	_o860fd76d(_49, _50, Vector2i(int(_48.get("x", 0)), int(_48.get("y", 0))))




func _exit_tree() -> void :
	if NetEvents.ability_received.is_connected(_o51f08849):
		NetEvents.ability_received.disconnect(_o51f08849)
