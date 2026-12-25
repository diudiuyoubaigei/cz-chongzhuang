class_name AbilityTelegraph

extends Node2D














var reticle: ColorRect


var range_disc: ColorRect



var shape_poly: Polygon2D




var _o39b52b42: Line2D






const _o74144d12: Shader = preload("res://shaders/target_reticle.gdshader")


const _o022480f5: Shader = preload("res://shaders/cast_range.gdshader")



const _o07f7ead0: int = 1



const _o6e753703: Shader = preload("res://shaders/aim_shape.gdshader")


const _o933f12cf: float = 2.0



const _o64397a7b: float = 0.95



const _o13f901d2: float = 4.0



const _oe257f2d5: float = 2.5



const _o7cda0d3e: int = 16
const _ocec7069c: int = 96






func _ready() -> void :



	z_index = _o07f7ead0
	z_as_relative = false


	range_disc = _oe6745a7d(_o022480f5)
	reticle = _oe6745a7d(_o74144d12)
	reticle.size = Vector2(MapParser.tile_size, MapParser.tile_size)


	shape_poly = Polygon2D.new()
	shape_poly.hide()




	var _0: ShaderMaterial = ShaderMaterial.new()

	_0.shader = _o6e753703
	shape_poly.material = _0


	_o39b52b42 = Line2D.new()
	_o39b52b42.width = _o933f12cf
	_o39b52b42.closed = true
	_o39b52b42.joint_mode = Line2D.LINE_JOINT_ROUND
	_o39b52b42.antialiased = true
	_o39b52b42.hide()


	add_child(range_disc)
	add_child(shape_poly)
	add_child(_o39b52b42)
	add_child(reticle)

	hide_all()


func _oe6745a7d(_1: Shader) -> ColorRect:
	var _2: ColorRect = ColorRect.new()
	_2.mouse_filter = Control.MOUSE_FILTER_IGNORE

	var _3: ShaderMaterial = ShaderMaterial.new()
	_3.shader = _1
	_2.material = _3

	_2.hide()

	return _2


func _o17e0e09c(_4: Vector2i) -> void :
	reticle.position = MapParser._o66ae2dbe(_4)
	reticle.show()



func _o7785f77f(_5: Vector2) -> void :
	reticle.position = _5 - reticle.size * 0.5
	reticle.show()


func _od16e0d49() -> void :
	reticle.hide()








func _o5e753381(_6: Vector2, _7: float) -> void :


	var _8: float = _7 * MapParser.tile_size
	var _9: float = (_8 + _o13f901d2) * 2.0

	range_disc.size = Vector2(_9, _9)
	range_disc.position = _6 - Vector2(_9, _9) * 0.5



	range_disc.material.set_shader_parameter("quad_px", _9)
	range_disc.material.set_shader_parameter("radius", _8 / _9)

	range_disc.show()


func _oe55b6050() -> void :
	range_disc.hide()




func _o3cfdfbc7(_10: Vector2, _11: float, _12: float, _13: float, _14: Color) -> void :
	var _15: float = _12 * MapParser.tile_size
	var _16: PackedVector2Array = PackedVector2Array([_10])




	var _17: float = 2.0 * _13 * _15
	var _18: int = clampi(int(ceil(_17 / _oe257f2d5)), _o7cda0d3e, _ocec7069c)

	for _19 in range(_18 + 1):
		var _20: float = _11 - _13 + (2.0 * _13) * (float(_19) / float(_18))
		_16.append(_10 + Vector2(cos(_20), sin(_20)) * _15)

	_o36338474(_10, _11, _15, _13, 0.0, true)
	_o0a916e3c(_16, _14)



func show_line(_21: Vector2, _22: float, _23: float, _24: float, _25: Color) -> void :
	var _26: float = _24 * MapParser.tile_size * 0.5
	var _27: Vector2 = Vector2(cos(_22), sin(_22))
	var _28: Vector2 = Vector2( - _27.y, _27.x) * _26
	var _29: Vector2 = _21 + _27 * _23

	_o36338474(_21, _22, _23, 0.0, _26, false)
	_o0a916e3c(PackedVector2Array([_21 + _28, _29 + _28, _29 - _28, _21 - _28]), _25)













func _o36338474(_30: Vector2, _31: float, _32: float, _33: float, _34: float, _35: bool) -> void :
	var _36: ShaderMaterial = shape_poly.material as ShaderMaterial

	if _36 == null:
		return

	_36.set_shader_parameter("origin_px", _30)
	_36.set_shader_parameter("facing", _31)
	_36.set_shader_parameter("reach_px", _32)
	_36.set_shader_parameter("half_angle", _33)
	_36.set_shader_parameter("half_width_px", _34)
	_36.set_shader_parameter("is_cone", _35)



func _o0a916e3c(_37: PackedVector2Array, _38: Color) -> void :
	shape_poly.polygon = _37
	shape_poly.color = _38

	_o39b52b42.points = _37
	_o39b52b42.default_color = Color(_38.r, _38.g, _38.b, _o64397a7b)

	shape_poly.show()
	_o39b52b42.show()


func _od921bd44() -> void :
	shape_poly.hide()
	_o39b52b42.hide()


func hide_all() -> void :
	reticle.hide()
	range_disc.hide()
	shape_poly.hide()
	_o39b52b42.hide()
