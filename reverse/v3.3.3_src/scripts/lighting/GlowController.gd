class_name GlowController

extends CanvasLayer

























@onready var buffer: SubViewport = $"Emission Buffer"



@onready var _o0af1079b: Node2D = $"Emission Buffer/World"


@onready var source: TileMapLayer = $"Emission Buffer/World/Emission Source"



@onready var _oa4814487: ColorRect = $"Emission Buffer/Glow Blur"




@onready var _o2111bccd: Sprite2D = $"../Glow Composite"






var cell_count: int = 0


var active: bool = false



var enabled: bool = true




var mask_cells: Dictionary = {}




var _oe9e9125d: float = 600.0





var _ob9f7485b: Dictionary = {}







const _o7a2257d5: int = 2



const _o642466dc: float = 0.4




const _o7e125c7b: float = 2.5








const _o19313865: float = 5.0






func _ready() -> void :
	source.tile_set = MapParser.tile_set
	_o2111bccd.texture = buffer.get_texture()

	_o52bec392()




	RenderingServer.frame_pre_draw.connect(sync_buffer)

	set_active(false)







func _o52bec392() -> void :
	var _0: float = 600.0
	var _1: float = 100.0

	for _2 in MapParser._o9b9a480f:
		var _3: Dictionary = MapParser._o9b9a480f[_2]



		if _3.get("cone", false):
			continue

		_0 = maxf(_0, float(_3.get("distance", 600)))
		_1 = maxf(_1, float(_3.get("flickerSpeed", 100)))

	_oe9e9125d = _0

	(_oa4814487.material as ShaderMaterial).set_shader_parameter(
		"pulse_speed", clampf(0.35 * _1 / 100.0, 0.05, 1.5))







func _o4e298964(_4: float) -> void :
	(_o2111bccd.material as ShaderMaterial).set_shader_parameter(
		"strength", clampf(_4, 0.0, 1.0) * _o642466dc)







func _o4508a1db(_5: Vector2i, _6: int) -> Vector3:
	var _7: Variant = _ob9f7485b.get(_5)

	if _7 != null:
		return _7

	var _8: Vector2 = (Vector2(_5) + Vector2(0.5, 0.5)) * MapParser.tile_size
	var _9: float = float(_6 * MapParser.tile_size)
	var _10: Vector2 = Vector2.ZERO
	var _11: float = _9 * _9

	for _12 in range( - _6, _6 + 1):
		for _13 in range( - _6, _6 + 1):
			var _14: Vector2i = _5 + Vector2i(_13, _12)

			if not mask_cells.has(_14):
				continue

			var _15: Vector2 = _8 - (Vector2(_14) * MapParser.tile_size + Vector2(MapParser._o529613d4))
			var _16: float = _15.length_squared()

			if _16 >= _9 * _9:
				continue



			_10 += _15 / (_16 + 1.0)
			_11 = minf(_11, _16)

	var _17: Vector3 = Vector3(_10.x, _10.y, sqrt(_11))\
	if _11 < _9 * _9 else Vector3(0.0, 0.0, -1.0)

	_ob9f7485b[_5] = _17

	return _17







func sync_buffer() -> void :
	if not active or not enabled or not is_inside_tree():
		return

	var _18: Vector2i = Vector2i(get_viewport().get_visible_rect().size) / _o7a2257d5

	if buffer.size != _18:
		buffer.size = _18




		_oa4814487.size = Vector2(_18)

	var _19: Transform2D = get_viewport().get_canvas_transform()






	var _20: float = _19.get_scale().x
	var _21: float = _oe9e9125d * _20 / float(_o7a2257d5)
	var _22: float = log(maxf(_21 / _o7e125c7b, 1.0)) / log(2.0)

	(_oa4814487.material as ShaderMaterial).set_shader_parameter(
		"reach_level", clampf(_22, 1.0, _o19313865))



	_o0af1079b.transform = Transform2D(Vector2(1.0 / _o7a2257d5, 0.0), Vector2(0.0, 1.0 / _o7a2257d5), Vector2.ZERO) * _19





	_o2111bccd.transform = _19.affine_inverse() * Transform2D(Vector2(_o7a2257d5, 0.0), Vector2(0.0, _o7a2257d5), Vector2.ZERO)






func _of70d760a(_23: Vector2i, _24: int, _25: Vector2i, _26: bool = false) -> void :

	if source.get_cell_source_id(_23) == -1:
		cell_count += 1

	source.set_cell(_23, _24, _25)




	if not _26:
		mask_cells[_23] = true



		_ob9f7485b.clear()

	if not active:
		set_active(true)


func clear_tile(_27: Vector2i) -> void :
	if source.get_cell_source_id(_27) == -1:
		return

	source.erase_cell(_27)
	mask_cells.erase(_27)
	_ob9f7485b.clear()

	cell_count -= 1



	if cell_count == 0:
		set_active(false)


func set_active(_28: bool) -> void :
	active = _28

	apply_state()



func set_enabled(_29: bool) -> void :
	enabled = _29

	apply_state()


func apply_state() -> void :
	var _30: bool = active and enabled



	buffer.render_target_update_mode = \
	SubViewport.UPDATE_ALWAYS if _30 else SubViewport.UPDATE_DISABLED
	_o2111bccd.visible = _30



	if _30:
		sync_buffer()


func _exit_tree() -> void :
	if RenderingServer.frame_pre_draw.is_connected(sync_buffer):
		RenderingServer.frame_pre_draw.disconnect(sync_buffer)
