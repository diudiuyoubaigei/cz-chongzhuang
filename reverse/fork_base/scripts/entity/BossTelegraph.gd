class_name BossTelegraph

extends Node2D





























const Shape = Enums.TelegraphShape



const _o3f7d4b14: Dictionary = {
	Shape.Circle: preload("res://shaders/telegraph_circle.gdshader"), 
	Shape.Ring: preload("res://shaders/telegraph_ring.gdshader"), 
	Shape.Line: preload("res://shaders/telegraph_line.gdshader"), 
	Shape.Cone: preload("res://shaders/telegraph_cone.gdshader"), 
	Shape.Hemisphere: preload("res://shaders/telegraph_hemisphere.gdshader"), 
}



const _ofac7d2cc: Shader = preload("res://shaders/telegraph_impact.gdshader")


const _o94da1d22: float = 0.3





const _o9d83e0ad: float = 1.6



const _oc53ce8bf: float = 0.85



const _od04fbb42: float = 0.12



const _oac3cd62d: float = 0.18


const _oa73791f5: float = 0.35





const _ocf09aee5: float = 0.13
const _o61da9913: float = 0.04



const _o4ed77394: float = 0.1



const _o33d312ef: float = 0.06



const _o3ab6d31f: Color = Color(0.95, 0.2, 0.15, 0.65)








const _o802aaf5a: bool = true




const _o08d1086e: Color = Color(1.0, 0.9, 0.15, 0.65)






const _o07f7ead0: int = 1





const _o060b767e: float = 1.5
const _o24a56f34: float = 9.0
const _o6a289613: float = 1.0
const _o9f48f24d: float = 8.0







const _o67e5bdec: float = 4.0




const _o5e60f7c7: float = 5.0
const _o1d556410: float = 0.06
const _o49be9418: float = 0.4




const _oa779b25f: StringName = &"telegraph_owner"




const _o652f7e26: StringName = &"telegraph_tweens"






func _ready() -> void :


	z_index = _o07f7ead0
	z_as_relative = false














func play(shape: Shape, world_position: Vector2, params: Dictionary, duration: float) -> void :
	var rect: ColorRect = _oe6745a7d(shape)

	if rect == null:
		return

	var danger: Color = _oa4b09248(params)
	var shader_material: ShaderMaterial = rect.material


	_od01c14a4(shape, rect, shader_material, world_position, params, 1.0)


	var footprint: float = _oe5a4ae97(shape, params)

	shader_material.set_shader_parameter("danger_color", danger)
	shader_material.set_shader_parameter("progress", 0.0)
	shader_material.set_shader_parameter("spawn", 0.0)



	shader_material.set_shader_parameter("wind_up", duration)




	shader_material.set_shader_parameter("reduced", 1.0 if Modules.GameSettings.reduced_effects else 0.0)

	add_child(rect)



	var owner_instance: String = params.get("owner", "")

	if owner_instance != "":
		rect.set_meta(_oa779b25f, owner_instance)




	var follow: Node2D = params.get("follow", null)

	if follow != null:
		rect.reparent(follow, false)
		rect.position = - rect.size * 0.5



	var arrival: Tween = _o1ae91109(rect, create_tween().bind_node(rect))
	arrival.tween_method(
		func(value: float): shader_material.set_shader_parameter("spawn", value), 
		0.0, 1.0, minf(_od04fbb42, duration)
	).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)



	if params.get("hold", false):

		if params.get("friendly", false):
			shader_material.set_shader_parameter("fill_opacity", _ocf09aee5)
			shader_material.set_shader_parameter("track_alpha", _o61da9913)

		_o6392b09b(rect, shader_material, duration)
		return


	var tween: Tween = _o1ae91109(rect, create_tween().bind_node(rect))
	tween.tween_method(
		func(value: float): shader_material.set_shader_parameter("progress", value), 
		0.0, 1.0, duration
	)





	var feel: float = 0.0 if params.get("friendly", false) else footprint

	tween.tween_callback( func(): release(shape, world_position, params, danger, feel))




	tween.tween_method(
		func(value: float): shader_material.set_shader_parameter("spawn", value), 
		1.0, 0.0, _o4ed77394
	).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_IN)

	tween.tween_callback(rect.queue_free)










func release(shape: Shape, world_position: Vector2, params: Dictionary, danger: Color, tile_footprint: float) -> void :
	if _o4a38b8d7(params):
		return

	_o75e53a06(shape, world_position, params, danger, tile_footprint)





func _o4a38b8d7(params: Dictionary) -> bool:
	if not params.get("friendly", false):
		return false

	var game: GameBase = get_tree().current_scene as GameBase
	var owner_instance: String = params.get("owner", "")


	if game == null or owner_instance == "":
		return false

	var caster: Node = game.entities.find(owner_instance)

	if caster == null:
		return false

	for child in caster.get_children():
		var sheet: AbilitySheet = child as AbilitySheet

		if sheet != null and (sheet.definition.get("channel", false) or sheet.definition.get("release", false)):
			return true

	return false












func _ob5497c6f(owner_instance: String) -> void :
	if owner_instance == "":
		return

	for child in get_children():
		if child.get_meta(_oa779b25f, "") != owner_instance:
			continue

		drop_footprint(child)






func clear_all() -> void :
	for child in get_children():
		drop_footprint(child)





func drop_footprint(footprint: Node) -> void :
	for tween in footprint.get_meta(_o652f7e26, [] as Array[Tween]):
		if tween.is_valid():
			tween.kill()

	footprint.queue_free()










func _o1ae91109(rect: ColorRect, tween: Tween) -> Tween:
	var tweens: Array[Tween] = rect.get_meta(_o652f7e26, [] as Array[Tween])

	tweens.append(tween)
	rect.set_meta(_o652f7e26, tweens)

	return tween












func _o6392b09b(rect: ColorRect, shader_material: ShaderMaterial, duration: float) -> void :

	shader_material.set_shader_parameter("hold", 1.0)
	shader_material.set_shader_parameter("remaining", 1.0)




	var clock: Tween = _o1ae91109(rect, create_tween().bind_node(rect))
	clock.tween_method(
		func(value: float): shader_material.set_shader_parameter("remaining", value), 
		1.0, 0.0, duration
	)

	var fill_in: float = minf(_oac3cd62d, duration)

	var tween: Tween = _o1ae91109(rect, create_tween().bind_node(rect))
	tween.tween_method(
		func(value: float): shader_material.set_shader_parameter("progress", value), 
		0.0, 1.0, fill_in
	).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)


	var dwell: float = duration - fill_in - _oa73791f5

	if dwell > 0.0:
		tween.tween_interval(dwell)


	tween.tween_method(
		func(value: float): shader_material.set_shader_parameter("spawn", value), 
		1.0, 0.0, minf(_oa73791f5, duration)
	).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_IN)

	tween.tween_callback(rect.queue_free)















func _oa4b09248(params: Dictionary) -> Color:
	var danger: Color = params.get("color", _o3ab6d31f)


	if is_equal_approx(danger.a, 1.0):
		danger.a = _o3ab6d31f.a




	if params.get("friendly", false):
		return danger


	if Modules.GameSettings.colorblind_telegraphs:
		return Color(_o08d1086e.r, _o08d1086e.g, _o08d1086e.b, danger.a)


	if _o802aaf5a:
		return Color(_o3ab6d31f.r, _o3ab6d31f.g, _o3ab6d31f.b, danger.a)

	return danger



func _oe6745a7d(shape: Shape) -> ColorRect:
	if not _o3f7d4b14.has(shape):
		return null

	var rect: ColorRect = ColorRect.new()
	rect.mouse_filter = Control.MOUSE_FILTER_IGNORE


	rect.z_as_relative = false
	rect.z_index = _o07f7ead0



	var shader_material: ShaderMaterial = ShaderMaterial.new()
	shader_material.shader = _o3f7d4b14[shape]
	rect.material = shader_material

	return rect













func _od01c14a4(shape: Shape, rect: ColorRect, shader_material: ShaderMaterial, world_position: Vector2, params: Dictionary, quad_scale: float) -> void :
	var tile: float = float(MapParser.tile_size)

	match shape:
		Shape.Circle:
			var radius_tiles: float = params.get("radius", 1.0)
			var span_px: float = radius_tiles * 2.0 * tile
			var side: float = span_px / (1.0 - _o33d312ef * 2.0) * quad_scale
			_o977f9e61(rect, side, world_position)
			shader_material.set_shader_parameter("quad_px", side)

			shader_material.set_shader_parameter("radius", span_px * 0.5 / side)

		Shape.Ring:
			var outer_tiles: float = params.get("outer_radius", 1.5)
			var inner_tiles: float = params.get("inner_radius", 0.75)
			var span: float = outer_tiles * 2.0 * tile
			var ring_side: float = span / (1.0 - _o33d312ef * 2.0) * quad_scale
			_o977f9e61(rect, ring_side, world_position)
			shader_material.set_shader_parameter("quad_px", ring_side)
			shader_material.set_shader_parameter("outer_radius", outer_tiles * tile / ring_side)
			shader_material.set_shader_parameter("inner_radius", inner_tiles * tile / ring_side)

		Shape.Line:
			var length_tiles: float = params.get("length", 4.0)
			var width_tiles: float = params.get("width", 1.0)
			var rotation_rad: float = params.get("rotation", 0.0)


			var extent_px: float = length_tiles * tile
			var line_side: float = extent_px * 2.0 / (1.0 - _o33d312ef * 2.0) * quad_scale
			_o977f9e61(rect, line_side, world_position)
			shader_material.set_shader_parameter("quad_px", line_side)

			shader_material.set_shader_parameter("origin", Vector2(0.5, 0.5))
			shader_material.set_shader_parameter("length_", length_tiles * tile / line_side)
			shader_material.set_shader_parameter("width_", width_tiles * tile / line_side)
			shader_material.set_shader_parameter("rotation", rotation_rad)

		Shape.Cone:
			var cone_radius_tiles: float = params.get("radius", 2.0)
			var half_angle: float = params.get("half_angle", 0.6)
			var cone_rotation: float = params.get("rotation", 0.0)


			var cone_span: float = cone_radius_tiles * 2.0 * tile
			var cone_side: float = cone_span / (1.0 - _o33d312ef * 2.0) * quad_scale
			_o977f9e61(rect, cone_side, world_position)
			shader_material.set_shader_parameter("quad_px", cone_side)
			shader_material.set_shader_parameter("radius", cone_radius_tiles * tile / cone_side)
			shader_material.set_shader_parameter("half_angle", half_angle)
			shader_material.set_shader_parameter("rotation", cone_rotation)

		Shape.Hemisphere:
			var hemi_radius_tiles: float = params.get("radius", 2.0)
			var hemi_rotation: float = params.get("rotation", 0.0)

			var hemi_span: float = hemi_radius_tiles * 2.0 * tile
			var hemi_side: float = hemi_span / (1.0 - _o33d312ef * 2.0) * quad_scale
			_o977f9e61(rect, hemi_side, world_position)
			shader_material.set_shader_parameter("quad_px", hemi_side)
			shader_material.set_shader_parameter("radius", hemi_radius_tiles * tile / hemi_side)
			shader_material.set_shader_parameter("rotation", hemi_rotation)


func _o977f9e61(rect: ColorRect, side: float, world_position: Vector2) -> void :
	rect.size = Vector2(side, side)
	rect.position = world_position - Vector2(side, side) * 0.5










func _o75e53a06(shape: Shape, world_position: Vector2, params: Dictionary, danger: Color, tile_footprint: float) -> void :
	var rect: ColorRect = ColorRect.new()
	rect.mouse_filter = Control.MOUSE_FILTER_IGNORE


	rect.z_as_relative = false
	rect.z_index = _o07f7ead0


	var detonation_material: ShaderMaterial = ShaderMaterial.new()
	detonation_material.shader = _ofac7d2cc
	rect.material = detonation_material


	_od01c14a4(shape, rect, detonation_material, world_position, params, _o9d83e0ad)

	detonation_material.set_shader_parameter("shape", int(shape))
	detonation_material.set_shader_parameter("vfx_color", _o6c6761d1(danger))
	detonation_material.set_shader_parameter("progress", 0.0)




	var travel: float = (0.5 - (0.5 - _o33d312ef) / _o9d83e0ad) * _oc53ce8bf
	detonation_material.set_shader_parameter("wave_reach", travel * rect.size.x)



	detonation_material.set_shader_parameter("reduced", 1.0 if Modules.GameSettings.reduced_effects else 0.0)

	add_child(rect)


	_oc6e8f812(tile_footprint)

	var tween: Tween = create_tween()
	tween.tween_method(
		func(value: float): detonation_material.set_shader_parameter("progress", value), 
		0.0, 1.0, _o94da1d22
	).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
	tween.tween_callback(rect.queue_free)


func _o6c6761d1(danger: Color) -> Color:
	return Color(
		minf(1.0, danger.r + 0.15), 
		minf(1.0, danger.g + 0.25), 
		minf(1.0, danger.b + 0.15), 
		1.0
	)




func _oe5a4ae97(shape: Shape, params: Dictionary) -> float:
	match shape:
		Shape.Circle:
			return params.get("radius", 1.0) * 2.0
		Shape.Ring:
			return params.get("outer_radius", 1.5) * 2.0
		Shape.Line:
			return maxf(params.get("length", 4.0), params.get("width", 1.0))
		Shape.Cone:
			return params.get("radius", 2.0) * 2.0
		Shape.Hemisphere:
			return params.get("radius", 2.0) * 2.0

	return _o6a289613




func _oc6e8f812(tile_footprint: float) -> void :
	if Modules.GameSettings.reduced_effects:
		return

	var camera: Camera2D = get_viewport().get_camera_2d()




	if camera != null and tile_footprint >= _o67e5bdec:


		var t: float = clampf((tile_footprint - _o6a289613) / (_o9f48f24d - _o6a289613), 0.0, 1.0)
		var magnitude: float = lerpf(_o060b767e, _o24a56f34, t)
		HitEffects._od791a5f1(camera, magnitude, Vector2.ZERO)


	if tile_footprint >= _o5e60f7c7:
		apply_hitstop()




func apply_hitstop() -> void :

	if not is_equal_approx(Engine.time_scale, 1.0):
		return

	Engine.time_scale = _o49be9418



	var timer: SceneTreeTimer = get_tree().create_timer(_o1d556410, true, false, true)
	timer.timeout.connect( func(): Engine.time_scale = 1.0)
