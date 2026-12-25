class_name ShaderWarmup

extends Control

















var frames_left: int = _o033162d9






const _ob8ed98a7: String = "res://shaders/"





const _oa1764477: Array[String] = []






const _ode425a79: Array[String] = [
	"pixelsmoother.gdshader", 
	"sparkle.gdshader", 
	"stamina_orb.gdshader", 
	"tilemap.gdshader", 
]


const _o033162d9: int = 3




const _od670e61e: int = 3







signal completed



signal progressed(fraction: float)







func _ready() -> void :
	mouse_filter = Control.MOUSE_FILTER_IGNORE



	set_process(false)

	for _0 in await _o78cb799f():
		var _1: ShaderMaterial = ShaderMaterial.new()
		_1.shader = _0

		var _2: ColorRect = ColorRect.new()
		_2.custom_minimum_size = Vector2(2, 2)
		_2.size = Vector2(2, 2)
		_2.material = _1

		add_child(_2)

	_oe8e5b0fd()
	_o7ca817fa()

	set_process(true)




func _oe8e5b0fd() -> void :
	var _3: PointLight2D = PointLight2D.new()
	var _4: GradientTexture2D = GradientTexture2D.new()

	_4.width = 32
	_4.height = 32

	_3.texture = _4
	_3.position = Vector2(1, 1)

	add_child(_3)



func _o7ca817fa() -> void :
	var _5: CPUParticles2D = CPUParticles2D.new()

	_5.emitting = true
	_5.one_shot = true
	_5.explosiveness = 1.0
	_5.amount = 2
	_5.lifetime = 0.2
	_5.position = Vector2(1, 1)

	add_child(_5)







func _o78cb799f() -> Array[Shader]:
	var _6: Array[Shader] = []
	var _7: Array[String] = _ocecb678f()
	var _8: int = 0

	for _9 in _7:
		collect_canvas_shader(load(_9), _6)

		_8 += 1


		if _8 % _od670e61e == 0:
			progressed.emit(float(_8) / float(_7.size()))

			await get_tree().process_frame



	for _10 in _oa1764477:
		var _11: PackedScene = load(_10) as PackedScene

		if _11 == null:
			continue

		var _12: Node = _11.instantiate()

		collect_scene_shaders(_12, _6)
		_12.free()

	progressed.emit(1.0)

	return _6



func _ocecb678f() -> Array[String]:
	var _13: Array[String] = []
	var _14: DirAccess = DirAccess.open(_ob8ed98a7)

	if _14 == null:
		return _13

	for _15 in _14.get_files():
		var _16: String = _15.trim_suffix(".remap")

		if not _16.ends_with(".gdshader") or _16 in _ode425a79:
			continue

		_13.append(_ob8ed98a7 + _16)

	return _13


func collect_scene_shaders(_17: Node, _18: Array[Shader]) -> void :
	var _19: CanvasItem = _17 as CanvasItem

	if _19 and _19.material is ShaderMaterial:
		collect_canvas_shader((_19.material as ShaderMaterial).shader, _18)

	for _20 in _17.get_children():
		collect_scene_shaders(_20, _18)




func collect_canvas_shader(_21: Resource, _22: Array[Shader]) -> void :
	if _21 is Shader and _21.get_mode() == Shader.MODE_CANVAS_ITEM and not _22.has(_21):
		_22.append(_21)



func _process(_23: float) -> void :
	frames_left -= 1

	if frames_left <= 0:
		set_process(false)
		completed.emit()
		queue_free()
