class_name OverlayEffect

extends CanvasLayer

















@onready var _of3148bf5: ColorRect = $"Quad"





@onready var particles: CPUParticles2D = $"../Bubbles"







var _o5c1dfa74: String = ""


var active_sub_type: String = ""


var enabled: bool = true




var anchor: Character



var effect_time: float = 0.0



var strength_target: float = 0.0



var fade_tween: Tween












const _oe4c2b0e7: Dictionary = {
	"underwater": {
		shader = preload("res://shaders/overlay_underwater.gdshader"), 
		tint = Color(0.13, 0.42, 0.58), 
	}, 
	"lava": {
		shader = preload("res://shaders/overlay_lava.gdshader"), 
		tint = Color(0.85, 0.32, 0.09), 
	}, 
	"blizzard": {
		shader = preload("res://shaders/overlay_blizzard.gdshader"), 
		tint = Color(0.72, 0.82, 0.92), 
	}, 

	"snowfall": {
		shader = preload("res://shaders/overlay_snowfall.gdshader"), 
		tint = Color(0.9, 0.94, 1.0), 
	}, 
}




const _o48600583: Dictionary = {
	caustic_folds = 3, 
	snow_layers = 1, 
}










const _o71ae7ee8: Dictionary = {
	"burning": Modules.Effects.Burning, 
	"freezing": Modules.Effects.Freezing, 
}



const _oe1788b79: float = 0.45



const _o9181caff: float = 1.0



const _oe3ccf128: float = 0.9



const _o8e95bc0d: Array[String] = ["underwater"]



const _o1ed9bc52: String = "res://images/sprites/water_bubble.png"


const _o14d102b2: Vector2 = Vector2(0.0, -10.0)






func _ready() -> void :
	hide()




	RenderingServer.frame_pre_draw.connect(_o6298457d)

	enabled = Modules.GameSettings.environment_overlays

	_o8c212d81()







func apply(key: String, filter: String, sub_type: String, duration: float) -> void :
	if key.is_empty():
		return clear(duration)

	if not _oe4c2b0e7.has(key):
		Log.warning("Unknown overlay shader key: " + key, "OverlayEffect")
		return clear(duration)

	var entry: Dictionary = _oe4c2b0e7[key]
	var material: ShaderMaterial = _of3148bf5.material as ShaderMaterial

	active_sub_type = sub_type




	material.set_shader_parameter("tint", _obdb687b6(entry, filter))

	if key == _o5c1dfa74:
		return

	_o5c1dfa74 = key
	effect_time = 0.0

	material.shader = entry.shader




	material.set_shader_parameter("tint", _obdb687b6(entry, filter))

	if Platform._o8fc0f70e:
		for parameter in _o48600583:
			material.set_shader_parameter(parameter, _o48600583[parameter])

	_o8cef341b()



	if not enabled:
		return

	show()

	strength_target = _o4cd2d44e()

	_oa6743a0c(strength_target, duration)








func _obdb687b6(entry: Dictionary, filter: String) -> Color:
	if filter.is_empty():
		return entry.tint

	var tint: Color = Utils._o6ba3064c(filter)

	tint.a = 1.0

	return tint





func _oe1780662() -> bool:
	if anchor == null or not _o71ae7ee8.has(active_sub_type):
		return false



	if effect_time < _o9181caff:
		return false

	return not anchor.effects.has(_o71ae7ee8[active_sub_type])


func _o4cd2d44e() -> float:
	if not enabled or _o5c1dfa74.is_empty():
		return 0.0

	return _oe1788b79 if _oe1780662() else 1.0


func _o6f72f947() -> void :
	var desired: float = _o4cd2d44e()

	if is_equal_approx(desired, strength_target):
		return

	strength_target = desired

	_oa6743a0c(desired, _oe3ccf128)



func _o8c212d81() -> void :
	if not ResourceLoader.exists(_o1ed9bc52):
		Log.warning("Missing particle art, bubbles disabled: " + _o1ed9bc52, "OverlayEffect")
		return

	particles.texture = load(_o1ed9bc52)



func _o8cef341b() -> void :
	if particles == null:
		return

	particles.emitting = particles.texture != null and enabled\
	and Modules.GameSettings.particles and _o8e95bc0d.has(_o5c1dfa74)




func clear(duration: float) -> void :
	if _o5c1dfa74.is_empty():
		return

	_o5c1dfa74 = ""
	active_sub_type = ""
	strength_target = 0.0

	_o8cef341b()

	if not visible:
		return

	_oa6743a0c(0.0, duration, hide)


func set_enabled(state: bool) -> void :
	enabled = state

	_o8cef341b()


	if _o5c1dfa74.is_empty():
		return

	if not enabled:
		strength_target = 0.0

		return _o4b1cccfa()

	show()

	strength_target = _o4cd2d44e()

	_oa6743a0c(strength_target, Game._o40cfc67a)






func _oa6743a0c(target: float, duration: float, on_finished: Callable = Callable()) -> void :
	if fade_tween != null and fade_tween.is_valid():
		fade_tween.kill()

	fade_tween = create_tween()
	fade_tween.tween_method(set_strength, get_strength(), target, duration)

	if on_finished.is_valid():
		fade_tween.tween_callback(on_finished)


func _o4b1cccfa() -> void :
	if fade_tween != null and fade_tween.is_valid():
		fade_tween.kill()

	set_strength(0.0)
	hide()


func set_strength(value: float) -> void :
	(_of3148bf5.material as ShaderMaterial).set_shader_parameter("strength", value)


func get_strength() -> float:
	var value: Variant = (_of3148bf5.material as ShaderMaterial).get_shader_parameter("strength")

	return 0.0 if value == null else float(value)



func _o6298457d() -> void :
	if not is_inside_tree():
		return



	if particles != null and particles.emitting and anchor != null:
		particles.global_position = anchor.global_position + _o14d102b2

	if not visible:
		return

	var camera: Camera2D = get_viewport().get_camera_2d()

	if camera == null:
		return

	var material: ShaderMaterial = _of3148bf5.material as ShaderMaterial





	var extent: Vector2 = get_viewport().get_visible_rect().size / camera.zoom
	var centre: Vector2 = camera.get_screen_center_position()

	material.set_shader_parameter("world_origin", centre - extent * 0.5)
	material.set_shader_parameter("world_extent", extent)
	material.set_shader_parameter("effect_time", effect_time)


func _exit_tree() -> void :
	if RenderingServer.frame_pre_draw.is_connected(_o6298457d):
		RenderingServer.frame_pre_draw.disconnect(_o6298457d)


func _process(delta: float) -> void :
	if _o5c1dfa74.is_empty():
		return

	effect_time += delta

	_o6f72f947()
