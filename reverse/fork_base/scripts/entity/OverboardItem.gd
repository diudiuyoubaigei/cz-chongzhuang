class_name OverboardItem

extends Node2D
















@onready var item: Sprite2D = $"Item"






var origin: Vector2 = Vector2.ZERO


var spin: float = 0.0


var _o6931de57: float = 0.0




var _o9b053fc6: PackedScene = preload("res://scenes/fishing/ripples.tscn")


var _obb517e8c: ShaderMaterial = preload("res://shaders/hit_flash.tres")







const _o20e782df: float = 14.0


const _oa0043418: float = 20.0



const _od6805be7: float = 0.45
const _o9cfcd29d: float = 0.06
const _o04942c09: float = 0.7


const _o2e9777ca: float = TAU


const _o8ab10673: float = 0.5



const _o76adb377: int = 2


const _o0ce3700f: float = 0.5
const _ofbc6304b: float = 4.0


const _o4cdd6865: float = 0.3


const _o7344239a: float = 2.0 / 3.0


const _o268d4378: float = 0.08
const _o3a121e15: float = 1.25



const _o84cbb8dc: float = 0.15







signal splashed(point: Vector2)


signal shattered(point: Vector2)






func _ready() -> void :
	item.material = Utils._o53d41bf3(item.material as ShaderMaterial)










func _oa283e566(_0: String, _1: Node2D, _2: Vector2, _3: bool) -> void :
	var _4: Texture2D = Resources.get_item_icon(_0)

	global_position = _o7be8e1d8(_2)


	if _3:
		fly_to_burst(_4, _1)

		return


	if Modules.GameSettings.reduced_effects or _4 == null:
		splash()
		queue_free()

		return

	_o6931de57 = _4.get_height() / 2.0

	place_in_hand(_4, _1)

	var _5: Tween = create_tween()

	_5.tween_method(step_flight, 0.0, 1.0, _oddd6155f(origin.length() / MapParser.tile_size))
	_5.tween_callback(splash)


	_5.tween_method(step_sink, _o4cdd6865, 1.0, _o0ce3700f).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN)
	_5.tween_callback(queue_free)





func place_in_hand(_6: Texture2D, _7: Node2D) -> void :
	origin = _7.global_position - Vector2(0.0, _o20e782df) - global_position


	spin = _o2e9777ca if origin.x <= 0.0 else - _o2e9777ca

	item.texture = _6


	step_flight(0.0)




func step_flight(_8: float) -> void :
	item.position = _od5152404(origin, Vector2.ZERO, _8)
	item.rotation = spin * _8
	item.scale = Vector2.ONE * lerpf(_o8ab10673, 1.0, _8)



func splash() -> void :
	var _9: Ripples = _o9b053fc6.instantiate() as Ripples

	item.position = Vector2.ZERO
	item.rotation = 0.0
	item.scale = Vector2.ONE
	item.z_index = _o76adb377

	add_sibling(_9)

	_9.global_position = global_position
	_9._o51de6544()


	if Modules.GameSettings.particles and not Modules.GameSettings.reduced_effects:
		Utils._oba56cef8(get_parent(), {
			"position": position, "amount": 8, "lifetime": 0.45, "spread": 40.0, "gravity": Vector2(0, 200), 
			"velocity_min": 35.0, "velocity_max": 60.0, "scale_min": 1.0, "scale_max": 2.0, 
			"color": Color(0.6, 0.85, 1.0, 0.85), "z_index": 10
		})

	splashed.emit(global_position)




func step_sink(_10: float) -> void :
	var _11: ShaderMaterial = item.material as ShaderMaterial

	item.position.y = _ofbc6304b * _10

	_11.set_shader_parameter("waterline", _o3273118c(_o6931de57, _10))
	_11.set_shader_parameter("submerged", _10)






func fly_to_burst(_12: Texture2D, _13: Node2D) -> void :
	place_in_hand(_12, _13)

	var _14: float = _o4f0b1385(origin.length() / MapParser.tile_size)
	var _15: Tween = create_tween()

	_15.tween_method(step_flight, 0.0, _o7344239a, _14)


	if Modules.GameSettings.reduced_effects:
		_15.parallel().tween_property(item, "modulate:a", 0.0, _o84cbb8dc).set_delay(_14 - _o84cbb8dc)
	else:
		var _16: ShaderMaterial = Utils._o53d41bf3(_obb517e8c)


		_16.set_shader_parameter("flash_color", Color.WHITE)
		item.material = _16


		_15.tween_property(_16, "shader_parameter/flash_intensity", 1.0, _o268d4378)
		_15.parallel().tween_property(item, "scale", Vector2.ONE * _o3a121e15, _o268d4378)

	_15.tween_callback(burst)
	_15.tween_callback(queue_free)



func burst() -> void :
	var _17: Vector2 = _o8a75679a(origin, Vector2.ZERO)


	if Modules.GameSettings.particles and not Modules.GameSettings.reduced_effects:

		var _18: CPUParticles2D = Utils._oba56cef8(get_parent(), {
			"position": position + _17, "amount": 10, "lifetime": 0.45, "spread": 180.0, 
			"gravity": Vector2(0, -40), "velocity_min": 20.0, "velocity_max": 45.0, "scale_min": 1.0, 
			"scale_max": 2.0, "color": Color(0.8, 0.6, 1.0), "z_index": 10
		})


		_18.lifetime_randomness = 0.5

	shattered.emit(global_position + _17)






static func _o7be8e1d8(_19: Vector2) -> Vector2:
	return _19 * MapParser.tile_size








static func _od5152404(_20: Vector2, _21: Vector2, _22: float) -> Vector2:
	var _23: float = _oa0043418 * 4.0 * _22 * (1.0 - _22)

	return _20.lerp(_21, _22) - Vector2(0.0, _23)




static func _oddd6155f(_24: float) -> float:
	return minf(_od6805be7 + _24 * _o9cfcd29d, _o04942c09)






static func _o3273118c(_25: float, _26: float) -> float:
	return lerpf(_25, - _25 - 1.0, _26)






static func _o8a75679a(_27: Vector2, _28: Vector2) -> Vector2:
	return _od5152404(_27, _28, _o7344239a)




static func _o4f0b1385(_29: float) -> float:
	return _oddd6155f(_29) * _o7344239a
